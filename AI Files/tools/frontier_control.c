/* Per-thread floating-point controls for isolated audit processes. */
#include <stdint.h>
#include <fenv.h>
#ifdef _MSC_VER
#include <intrin.h>
#define EXPORT __declspec(dllexport)
#else
#define EXPORT
#endif
#if defined(_M_ARM64)
static uint64_t control(void) { return (uint64_t)_ReadStatusReg(ARM64_FPCR); }
static void set_control(uint64_t x) { _WriteStatusReg(ARM64_FPCR, x); }
#define FLUSH (UINT64_C(1) << 24)
#elif defined(__aarch64__)
static uint64_t control(void) {
    uint64_t x;
    __asm__ volatile ("mrs %0, fpcr" : "=r"(x));
    return x;
}
static void set_control(uint64_t x) {
    __asm__ volatile ("msr fpcr, %0" : : "r"(x) : "memory");
}
#define FLUSH (UINT64_C(1) << 24)
#elif defined(__x86_64__) || defined(_M_X64)
#include <xmmintrin.h>
static uint64_t control(void) { return _mm_getcsr(); }
static void set_control(uint64_t x) { _mm_setcsr((unsigned)x); }
#define FLUSH (UINT64_C(1) << 15)
#else
#error Unsupported floating-point environment
#endif

/* Use only normal, finite operands for the division control. Save both
   registers explicitly since fenv_t need not include the flush mode. */
static fenv_t saved;
static uint64_t prior;
static int active;
EXPORT int enter_mode(int flush) {
    if (active || fegetenv(&saved)) return -1;
    prior = control();
    active = 1;
    if (feclearexcept(FE_ALL_EXCEPT)) return -2;
    const uint64_t next = (control() & ~FLUSH) | (flush ? FLUSH : 0);
    set_control(next);
    return control() == next ? flush : -3;
}
EXPORT int current_flush(void) { return !!(control() & FLUSH); }
EXPORT int invalid_raised(void) { return !!fetestexcept(FE_INVALID); }
EXPORT int leave_mode(void) {
    if (!active) return -1;
    int result = fesetenv(&saved);
    set_control(prior);
    active = 0;
    return result || control() != prior;
}
