#pragma once
#include <stddef.h>
#ifdef __cplusplus
extern "C" {
#endif
double nvarray_reference_log(double x);
double nvarray_reference_log10(double x);
double nvarray_reference_log2(double x);
double nvarray_reference_log1p(double x);
double nvarray_reference_exp(double x);
double nvarray_reference_expm1(double x);
double nvarray_reference_asin(double x);
double nvarray_reference_asinh(double x);
double nvarray_reference_atan(double x);
double nvarray_reference_sinh(double x);
double nvarray_reference_acos(double x);
double nvarray_reference_atan2(double x, double y);
void nvarray_reference_atan2_apply(const double *x, const double *y, double *out,
                                  ptrdiff_t size, ptrdiff_t xstep, ptrdiff_t ystep);
double nvarray_reference_pow(double x, double y);
void nvarray_reference_pow_apply(const double *x, const double *y, double *out,
                                  ptrdiff_t size, ptrdiff_t xstep, ptrdiff_t ystep);
void nvarray_reference_unary_apply(const double *x, double *out, ptrdiff_t size,
                                  ptrdiff_t step, int op);
#ifdef __cplusplus
}
#endif
