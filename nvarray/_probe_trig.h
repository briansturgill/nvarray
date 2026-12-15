#pragma once
#include <stddef.h>
#ifdef __cplusplus
extern "C" {
#endif
int nvarray_probe_trig_common_kernels(void);
int nvarray_probe_trig_nearest(void);
double nvarray_probe_trig_value(double x, int op, int nearest);
void nvarray_probe_trig_apply(const double *source, double *target,
                            ptrdiff_t size, ptrdiff_t step, int op);
#ifdef __cplusplus
}
#endif
