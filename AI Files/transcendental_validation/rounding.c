#include <fenv.h>

#ifdef _WIN32
#define EXPORT __declspec(dllexport)
#else
#define EXPORT
#endif

EXPORT int nvarray_rounding_mode(int index) {
    const int modes[] = {FE_TONEAREST, FE_TOWARDZERO, FE_UPWARD, FE_DOWNWARD};
    return index >= 0 && index < 4 ? modes[index] : -1;
}

EXPORT int nvarray_get_rounding(void) {
    return fegetround();
}

EXPORT int nvarray_set_rounding(int mode) {
    return fesetround(mode);
}
