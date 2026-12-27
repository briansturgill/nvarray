// The floor division, remainder and power loops again, for x86-64 machines with AVX2. GCC and Clang build
// both forms from one file. MSVC can't, so setup.py gives this one /arch:AVX2.
#include "platform.h"
#if NVARRAY_MSVC_X64 && !defined(__clang__)
#define PAIRS_WIDE_FILE 1
#include "divmod.cpp"
#endif
