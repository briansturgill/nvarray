# Linux ARM64 common math target repeats

Each ratio uses the median time for each backend over two repeats with the unchanged build.

| Case | Layout | NumPy | nvarray | Speedup | Target | Pass |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 0.850 µs | 0.700 µs | 1.214× | 1.20× | yes |
| Output reuse: arctan2 | 512 × 3, float64 | 11.615 µs | 9.555 µs | 1.216× | 1.20× | yes |
| exp | 1,024 elements | 3.220 µs | 2.618 µs | 1.230× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12.775 µs | 10.300 µs | 1.240× | 1.20× | yes |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.000 µs | 0.800 µs | 1.250× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12.650 µs | 10.100 µs | 1.252× | 1.20× | yes |
| power | 1,024 elements | 6.983 µs | 5.530 µs | 1.263× | 1.20× | yes |
| pow | 1,024 elements | 6.990 µs | 5.502 µs | 1.271× | 1.20× | yes |
| Output reuse: tan | 512 × 3, float64 | 6.027 µs | 4.740 µs | 1.272× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.700 µs | 1.286× | 1.20× | yes |
| arctan | 1,024 elements | 3.570 µs | 2.718 µs | 1.313× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1.000 µs | 0.750 µs | 1.333× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.800 µs | 0.600 µs | 1.333× | 1.20× | yes |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.675 µs | 1.333× | 1.20× | yes |
| in-place power | 1,024 elements | 1.000 µs | 0.750 µs | 1.333× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11.825 µs | 8.800 µs | 1.344× | 1.20× | yes |
| Output reuse: exp | 512 × 3, float64 | 4.855 µs | 3.570 µs | 1.360× | 1.20× | yes |
| log | 1,024 elements | 3.665 µs | 2.676 µs | 1.370× | 1.20× | yes |
| in-place power | 3 elements | 0.550 µs | 0.400 µs | 1.375× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12.350 µs | 8.950 µs | 1.380× | 1.20× | yes |
| Output reuse: cos | 512 × 3, float64 | 5.665 µs | 4.067 µs | 1.393× | 1.20× | yes |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.975 µs | 0.700 µs | 1.393× | 1.20× | yes |
| log2 | 1,024 elements | 3.648 µs | 2.591 µs | 1.408× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1.000 µs | 0.700 µs | 1.429× | 1.20× | yes |
| Output reuse: log | 512 × 3, float64 | 5.562 µs | 3.873 µs | 1.436× | 1.20× | yes |
| Output reuse: arctan | 512 × 3, float64 | 5.228 µs | 3.625 µs | 1.442× | 1.20× | yes |
| Output reuse: log2 | 512 × 3, float64 | 5.570 µs | 3.850 µs | 1.447× | 1.20× | yes |
| Output reuse: sin | 512 × 3, float64 | 6.157 µs | 4.215 µs | 1.461× | 1.20× | yes |
| Output reuse: arcsin | 512 × 3, float64 | 6.535 µs | 4.400 µs | 1.485× | 1.20× | yes |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.600 µs | 1.500× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1.200 µs | 0.800 µs | 1.500× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.600 µs | 1.500× | 1.20× | yes |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.600 µs | 1.500× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1.200 µs | 0.800 µs | 1.500× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.600 µs | 1.500× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.600 µs | 1.500× | 1.20× | yes |
| arcsin | 1,024 elements | 4.130 µs | 2.741 µs | 1.507× | 1.20× | yes |
| arctan2 | 1,024 elements | 8.688 µs | 5.715 µs | 1.520× | 1.20× | yes |
| sin out | 512 elements | 2.365 µs | 1.550 µs | 1.526× | 1.20× | yes |
| Output reuse: exp | 8 × 3, float64 | 0.375 µs | 0.245 µs | 1.531× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1.225 µs | 0.800 µs | 1.531× | 1.20× | yes |
| Output reuse: power | 512 × 3, float64 | 10.655 µs | 6.902 µs | 1.544× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.100 µs | 0.700 µs | 1.571× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1.100 µs | 0.700 µs | 1.571× | 1.20× | yes |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1.100 µs | 0.700 µs | 1.571× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1.000 µs | 0.625 µs | 1.600× | 1.20× | yes |
| Output reuse: log | 8 × 3, float64 | 0.398 µs | 0.247 µs | 1.606× | 1.20× | yes |
| Output reuse: log2 | 8 × 3, float64 | 0.395 µs | 0.245 µs | 1.612× | 1.20× | yes |
| Output reuse: arctan | 8 × 3, float64 | 0.380 µs | 0.235 µs | 1.617× | 1.20× | yes |
| pow | 3 elements | 0.257 µs | 0.159 µs | 1.619× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1.300 µs | 0.800 µs | 1.625× | 1.20× | yes |
| Output reuse: log1p | 8 × 3, float64 | 0.410 µs | 0.250 µs | 1.640× | 1.20× | yes |
| log1p | 1,024 elements | 4.988 µs | 2.997 µs | 1.665× | 1.20× | yes |
| power | 3 elements | 0.264 µs | 0.158 µs | 1.666× | 1.20× | yes |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1.250 µs | 0.750 µs | 1.667× | 1.20× | yes |
| Output reuse: tan | 8 × 3, float64 | 0.400 µs | 0.237 µs | 1.684× | 1.20× | yes |
| Output reuse: expm1 | 8 × 3, float64 | 0.398 µs | 0.235 µs | 1.691× | 1.20× | yes |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1.100 µs | 0.650 µs | 1.692× | 1.20× | yes |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1.100 µs | 0.650 µs | 1.692× | 1.20× | yes |
| 2D log finite-domain | 8 × 12, float64, reversed | 1.100 µs | 0.650 µs | 1.692× | 1.20× | yes |
| Output reuse: arccos | 512 × 3, float64 | 6.775 µs | 3.980 µs | 1.702× | 1.20× | yes |
| Output reuse: arcsin | 8 × 3, float64 | 0.405 µs | 0.237 µs | 1.705× | 1.20× | yes |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1.200 µs | 0.700 µs | 1.714× | 1.20× | yes |
| sin out | 8 elements | 0.330 µs | 0.190 µs | 1.737× | 1.20× | yes |
| Output reuse: cos | 8 × 3, float64 | 0.400 µs | 0.230 µs | 1.739× | 1.20× | yes |
| Output reuse: arctan2 | 8 × 3, float64 | 0.635 µs | 0.365 µs | 1.740× | 1.20× | yes |
| Output reuse: log1p | 512 × 3, float64 | 7.725 µs | 4.420 µs | 1.748× | 1.20× | yes |
| Output reuse: log10 | 8 × 3, float64 | 0.445 µs | 0.250 µs | 1.780× | 1.20× | yes |
| expm1 | 3 elements | 0.243 µs | 0.137 µs | 1.782× | 1.20× | yes |
| Output reuse: sin | 8 × 3, float64 | 0.410 µs | 0.228 µs | 1.802× | 1.20× | yes |
| exp | 3 elements | 0.240 µs | 0.133 µs | 1.805× | 1.20× | yes |
| log | 3 elements | 0.239 µs | 0.133 µs | 1.806× | 1.20× | yes |
| log2 | 3 elements | 0.238 µs | 0.131 µs | 1.813× | 1.20× | yes |
| Output reuse: expm1 | 512 × 3, float64 | 6.145 µs | 3.380 µs | 1.818× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1.100 µs | 0.600 µs | 1.833× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.100 µs | 0.600 µs | 1.833× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1.100 µs | 0.600 µs | 1.833× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1.300 µs | 0.700 µs | 1.857× | 1.20× | yes |
| arcsin | 3 elements | 0.241 µs | 0.129 µs | 1.872× | 1.20× | yes |
| arctan | 3 elements | 0.247 µs | 0.132 µs | 1.876× | 1.20× | yes |
| log10 | 3 elements | 0.247 µs | 0.132 µs | 1.880× | 1.20× | yes |
| log1p | 3 elements | 0.254 µs | 0.135 µs | 1.883× | 1.20× | yes |
| Output reuse: sinh | 8 × 3, float64 | 0.445 µs | 0.235 µs | 1.894× | 1.20× | yes |
| expm1 | 1,024 elements | 3.858 µs | 2.034 µs | 1.897× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1.150 µs | 0.600 µs | 1.917× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9.800 µs | 5.100 µs | 1.922× | 1.20× | yes |
| Output reuse: arccos | 8 × 3, float64 | 0.415 µs | 0.215 µs | 1.930× | 1.20× | yes |
| log10 | 1,024 elements | 5.291 µs | 2.736 µs | 1.934× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10.025 µs | 5.100 µs | 1.966× | 1.20× | yes |
| arctan2 | 3 elements | 0.256 µs | 0.130 µs | 1.968× | 1.20× | yes |
| Output reuse: arcsinh | 8 × 3, float64 | 0.475 µs | 0.240 µs | 1.979× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.200 µs | 0.600 µs | 2.000× | 1.20× | yes |
| sinh | 3 elements | 0.260 µs | 0.129 µs | 2.019× | 1.20× | yes |
| tan | 3 elements | 0.219 µs | 0.108 µs | 2.031× | 1.20× | yes |
| Output reuse: log10 | 512 × 3, float64 | 7.975 µs | 3.925 µs | 2.032× | 1.20× | yes |
| arcsinh | 3 elements | 0.270 µs | 0.132 µs | 2.045× | 1.20× | yes |
| Output reuse: power | 8 × 3, float64 | 0.620 µs | 0.300 µs | 2.067× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10.025 µs | 4.650 µs | 2.156× | 1.20× | yes |
| cos | 3 elements | 0.226 µs | 0.104 µs | 2.163× | 1.20× | yes |
| sin | 3 elements | 0.231 µs | 0.105 µs | 2.200× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10.200 µs | 4.600 µs | 2.217× | 1.20× | yes |
| arccos | 3 elements | 0.232 µs | 0.104 µs | 2.223× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12.125 µs | 5.250 µs | 2.310× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12.300 µs | 5.300 µs | 2.321× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1.400 µs | 0.600 µs | 2.333× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1.400 µs | 0.600 µs | 2.333× | 1.20× | yes |
| arcsinh | 1,024 elements | 7.090 µs | 2.892 µs | 2.452× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12.300 µs | 5.000 µs | 2.460× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14.100 µs | 5.650 µs | 2.496× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14.275 µs | 5.700 µs | 2.504× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12.750 µs | 5.075 µs | 2.512× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11.100 µs | 4.250 µs | 2.612× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11.075 µs | 4.200 µs | 2.637× | 1.20× | yes |
| Output reuse: arcsinh | 512 × 3, float64 | 11.092 µs | 4.175 µs | 2.657× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, reversed | 11.325 µs | 4.250 µs | 2.665× | 1.20× | yes |
| sinh | 1,024 elements | 6.466 µs | 2.402 µs | 2.692× | 1.20× | yes |
| sin | 1,024 elements | 3.933 µs | 1.457 µs | 2.699× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11.300 µs | 4.175 µs | 2.707× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12.450 µs | 4.500 µs | 2.767× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15.500 µs | 5.600 µs | 2.768× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12.250 µs | 4.400 µs | 2.784× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16.050 µs | 5.750 µs | 2.791× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11.700 µs | 4.000 µs | 2.925× | 1.20× | yes |
| Output reuse: sinh | 512 × 3, float64 | 10.262 µs | 3.470 µs | 2.957× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12.000 µs | 4.050 µs | 2.963× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12.800 µs | 4.300 µs | 2.977× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13.050 µs | 4.375 µs | 2.983× | 1.20× | yes |
| tan | 1,024 elements | 4.389 µs | 1.461 µs | 3.004× | 1.20× | yes |
| arccos | 1,024 elements | 4.314 µs | 1.342 µs | 3.214× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4.450 µs | 1.300 µs | 3.423× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4.450 µs | 1.300 µs | 3.423× | 1.20× | yes |
| cos | 1,024 elements | 4.292 µs | 1.231 µs | 3.486× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17.300 µs | 4.300 µs | 4.023× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17.050 µs | 4.200 µs | 4.060× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20.050 µs | 4.850 µs | 4.134× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20.350 µs | 4.800 µs | 4.240× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21.825 µs | 4.400 µs | 4.960× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22.200 µs | 4.400 µs | 5.045× | 1.20× | yes |
