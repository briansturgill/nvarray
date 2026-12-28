// Worker threads for long packed calculations.
//
// A few threads wait for work, and each does a part of the elements with the shared loop
// that the caller would have run. With none to spare the caller does it all, so this only
// decides who runs the loop and never what it calculates.
#include "threads.h"

#if NVARRAY_THREADS
#include <atomic>
#include <cerrno>
#include <chrono>
#include <condition_variable>
#include <cstdint>
#include <mutex>
#include <new>
#include <thread>
#if defined(_WIN32)
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#include <intrin.h>
#else
#include <pthread.h>
#include <unistd.h>
#if defined(__linux__)
#include <sched.h>
#endif
#endif

namespace {

// Off on ARM: between calls the threads fall asleep there, and waking them costs more
// than they save. Any processor count can be set to try them.
#ifndef NVARRAY_LEAST_PROCESSORS
#if NVARRAY_X64_SSE2
#define NVARRAY_LEAST_PROCESSORS 5
#else
#define NVARRAY_LEAST_PROCESSORS 1000000
#endif
#endif
constexpr int least_processors = NVARRAY_LEAST_PROCESSORS;

inline uint64_t float_control() noexcept {
#if NVARRAY_X64_SSE2
    return _mm_getcsr() & ~UINT32_C(0x3f);
#elif NVARRAY_MSVC_ARM64
    return static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
#else
    uint64_t value;
    __asm__ volatile ("mrs %0, fpcr" : "=r"(value) :: "memory");
    return value;
#endif
}

inline void set_float_control(uint64_t value) noexcept {
#if NVARRAY_X64_SSE2
    _mm_setcsr(static_cast<unsigned>(value) | (_mm_getcsr() & 0x3f));
#elif NVARRAY_MSVC_ARM64
    _WriteStatusReg(ARM64_FPCR, value);
#else
    __asm__ volatile ("msr fpcr, %0" :: "r"(value) : "memory");
#endif
}

inline uint64_t float_status() noexcept {
#if NVARRAY_X64_SSE2
    return _mm_getcsr() & 0x3f;
#elif NVARRAY_MSVC_ARM64
    return static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
#else
    uint64_t value;
    __asm__ volatile ("mrs %0, fpsr" : "=r"(value) :: "memory");
    return value;
#endif
}

inline void set_float_status(uint64_t value) noexcept {
#if NVARRAY_X64_SSE2
    _mm_setcsr((_mm_getcsr() & ~UINT32_C(0x3f)) | static_cast<unsigned>(value));
#elif NVARRAY_MSVC_ARM64
    _WriteStatusReg(ARM64_FPSR, value);
#else
    __asm__ volatile ("msr fpsr, %0" :: "r"(value) : "memory");
#endif
}

inline void spin_hint() noexcept {
#if NVARRAY_X64_SSE2
    _mm_pause();
#elif NVARRAY_MSVC_ARM64
    __yield();
#else
    __asm__ volatile ("yield");
#endif
}

struct Affinity {
#if defined(__linux__)
    cpu_set_t allowed;
#elif defined(_WIN32)
    DWORD_PTR allowed;
#else
    int allowed;
#endif

    bool read() noexcept {
#if defined(__linux__)
        return sched_getaffinity(0, sizeof(allowed), &allowed) == 0 && CPU_COUNT(&allowed) >= least_processors;
#elif defined(_WIN32)
        DWORD_PTR system;
        if (!GetProcessAffinityMask(GetCurrentProcess(), &allowed, &system)) return false;
        int count = 0;
        for (auto bits = allowed; bits; bits &= bits - 1) ++count;
        return count >= least_processors;
#else
        allowed = int(std::thread::hardware_concurrency());
        return allowed >= least_processors;
#endif
    }

    bool matches(const Affinity &other) const noexcept {
#if defined(__linux__)
        return CPU_EQUAL(&allowed, &other.allowed);
#else
        return allowed == other.allowed;
#endif
    }
};

struct Job {
    nvarray_loop loop;
    const char *a, *b;
    char *out;
    // Steps for the loop, and the bytes from one element to the next.
    Py_ssize_t step_a, step_b, stride_a, stride_b, width_out, size, chunk;
    uint64_t control;
};

struct alignas(64) Completion {
    std::atomic<unsigned> epoch{0};
    uint64_t flags = 0;
};

class Team {
#if NVARRAY_MSVC_ARM64
    static constexpr unsigned workers = 3;
#else
    static constexpr unsigned workers = 4;
#endif
    // Spin briefly between consecutive calls, then sleep when idle.
    static constexpr int spins = 16384;
    alignas(64) std::atomic<unsigned> generation{0};
    alignas(64) std::atomic<unsigned> retired{0};
    alignas(64) Completion completed[workers];
    alignas(64) std::atomic<unsigned> sleeping{0};
    std::atomic<bool> closing{false};
    alignas(64) std::atomic_flag busy = ATOMIC_FLAG_INIT;
    std::atomic<unsigned> warmed{0};
    bool warming = false;
    std::mutex wait_mutex;
    std::condition_variable wake;
    std::thread threads[workers];
    Job job;
#if defined(_WIN32) || defined(__APPLE__)
    // Desktop scheduling can preempt a spinning participant for far
    // longer than the kernel itself. Pause dispatch after such a call.
    std::chrono::steady_clock::time_point retry_after{};
#endif

    void run_part(unsigned part) noexcept {
        const Py_ssize_t from = part * job.chunk, count = part == workers ? job.size - from : job.chunk;
        job.loop(job.a + from * job.stride_a, job.step_a, job.b + from * job.stride_b, job.step_b,
                 job.out + from * job.width_out, count);
    }

    void worker(unsigned i) noexcept {
        unsigned seen = 0;
        uint64_t control = float_control();
        while (true) {
            unsigned next = generation.load(std::memory_order_acquire);
            for (int j = 0; next == seen && j < spins; ++j) {
                spin_hint();
                next = generation.load(std::memory_order_acquire);
            }
            if (next == seen) {
                std::unique_lock<std::mutex> guard(wait_mutex);
                ++sleeping;
                wake.wait(guard, [&] { return generation.load() != seen; });
                next = generation.load(std::memory_order_acquire);
                --sleeping;
            }
            if (closing.load(std::memory_order_relaxed)) return;
            if (!job.loop) {
                if (++warmed == workers) retired.store(next, std::memory_order_release);
            } else {
                if (control != job.control) {
                    control = job.control;
                    set_float_control(control);
                }
                set_float_status(0);
                run_part(i + 1);
                completed[i].flags = float_status();
            }
            completed[i].epoch.store(next, std::memory_order_release);
            // Start the idle timeout after the caller and all workers finish.
            while (retired.load(std::memory_order_acquire) != next
                   && generation.load(std::memory_order_acquire) == next)
                spin_hint();
            seen = next;
        }
    }

public:
    const Affinity affinity;

    explicit Team(const Affinity &allowed) : affinity(allowed) {}

    bool start() noexcept {
        try {
            for (unsigned i = 0; i < workers; ++i)
                threads[i] = std::thread([this, i] { worker(i); });
            return true;
        } catch (...) {
            return false;
        }
    }

    ~Team() {
        closing.store(true, std::memory_order_relaxed);
        {
            std::lock_guard<std::mutex> guard(wait_mutex);
            ++generation;
        }
        wake.notify_all();
        for (auto &thread : threads)
            if (thread.joinable()) thread.join();
    }

    bool execute(const Job &assigned) noexcept {
        if (busy.test_and_set(std::memory_order_acquire)) return false;
#if defined(_WIN32) || defined(__APPLE__)
        using Clock = std::chrono::steady_clock;
        if (retry_after != Clock::time_point{} && Clock::now() < retry_after) {
            busy.clear(std::memory_order_release);
            return false;
        }
#endif
        if (warming) {
            for (auto &completion : completed) {
                if (completion.epoch.load(std::memory_order_acquire) != generation.load()) {
                    busy.clear(std::memory_order_release);
                    return false;
                }
            }
            warming = false;
        }
        if (sleeping.load()) {
            // A cold call runs serially while the workers wake for the next call.
            warming = true;
            warmed.store(0, std::memory_order_relaxed);
            job.loop = nullptr;
            ++generation;
            {
                std::lock_guard<std::mutex> guard(wait_mutex);
                wake.notify_all();
            }
            busy.clear(std::memory_order_release);
            return false;
        }
        job = assigned;
        job.chunk = (job.size / (workers + 1)) & ~Py_ssize_t(63);
#if defined(_WIN32) || defined(__APPLE__)
        const auto started = Clock::now();
#endif
        const unsigned current = ++generation;
        if (sleeping.load()) {
            std::lock_guard<std::mutex> guard(wait_mutex);
            wake.notify_all();
        }
        run_part(0);
        // What the caller has set stays set, and the workers' errors are added to it.
        uint64_t raised = float_status();
        for (auto &completion : completed) {
            while (completion.epoch.load(std::memory_order_acquire) != current)
                spin_hint();
            raised |= completion.flags;
        }
        set_float_status(raised);
        retired.store(current, std::memory_order_release);
#if defined(_WIN32) || defined(__APPLE__)
        const auto finished = Clock::now();
        const auto limit = std::chrono::microseconds(50) +
            std::chrono::nanoseconds(job.size * 2);
        // Normal large packed calls take a few microseconds. Allow
        // extra time proportional to bigger jobs before cooling down.
        if (finished - started > limit)
            retry_after = finished + std::chrono::milliseconds(10);
        else
            retry_after = Clock::time_point{};
#endif
        busy.clear(std::memory_order_release);
        return true;
    }
};

struct Cache {
    std::atomic<Team *> team{nullptr};
    std::atomic<unsigned> requests{0};

    ~Cache() {
#if !defined(_WIN32)
        delete team.load(std::memory_order_relaxed);
#endif
    }
};

Cache cache;

#if defined(_WIN32)
void shutdown_at_exit() noexcept {
    delete cache.team.exchange(nullptr, std::memory_order_relaxed);
}
#else
void clear_after_fork() noexcept {
    // The parent owns the inherited team and its threads.
    cache.team.store(nullptr, std::memory_order_relaxed);
    cache.requests.store(0, std::memory_order_relaxed);
}
#endif

bool execute(Job &job) noexcept {
    Team *team = cache.team.load(std::memory_order_acquire);
    if (!team && cache.requests.load(std::memory_order_relaxed) < 8
        && cache.requests.fetch_add(1, std::memory_order_relaxed) < 8)
        return false;
    const int saved_errno = errno;
#if defined(_WIN32)
    static const bool cleanup_registered = Py_AtExit(shutdown_at_exit) == 0;
#else
    static const bool cleanup_registered = pthread_atfork(nullptr, nullptr, clear_after_fork) == 0;
#endif
    Affinity affinity;
    if (!cleanup_registered || !affinity.read()) {
        errno = saved_errno;
        return false;
    }
    if (!team) {
        Team *candidate = nullptr;
        try {
            candidate = new Team(affinity);
        } catch (...) {
            errno = saved_errno;
            return false;
        }
        if (!candidate->start()) {
            delete candidate;
            errno = saved_errno;
            return false;
        }
        if (cache.team.compare_exchange_strong(team, candidate)) team = candidate;
        else delete candidate;
    }
    const bool success = affinity.matches(team->affinity) && team->execute(job);
    errno = saved_errno;
    return success;
}

}  // namespace

bool nvarray_share(nvarray_loop loop, const void *a, Py_ssize_t step_a, int width_a, const void *b,
                   Py_ssize_t step_b, int width_b, void *out, int width_out, Py_ssize_t size) noexcept {
    // Not if the program wants to be stopped at an error, for the workers can't do that.
    const uint64_t control = float_control();
#if NVARRAY_X64_SSE2
    if ((control & _MM_MASK_MASK) != _MM_MASK_MASK) return false;
#else
    if (control & 0x9f00) return false;
#endif
    Job job{loop, static_cast<const char *>(a), static_cast<const char *>(b), static_cast<char *>(out),
            step_a, step_b, step_a * width_a, step_b * width_b, width_out, size, 0, control};
    return execute(job);
}
#endif
