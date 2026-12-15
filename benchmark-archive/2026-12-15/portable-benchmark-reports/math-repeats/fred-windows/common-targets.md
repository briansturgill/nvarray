# Fred Windows ARM64 common math target repeats

Each ratio uses the median time for each backend over two repeats with the unchanged build.

| Case | Layout | NumPy | nvarray | Speedup | Target | Pass |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9.275 µs | 9.700 µs | 0.956× | 1.20× | no |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9.125 µs | 9.225 µs | 0.989× | 1.20× | no |
| Output reuse: tan | 512 × 3, float64 | 4.580 µs | 4.475 µs | 1.023× | 1.20× | no |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10.000 µs | 9.575 µs | 1.044× | 1.20× | no |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9.625 µs | 9.150 µs | 1.052× | 1.20× | no |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.600 µs | 0.550 µs | 1.091× | 1.20× | no |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 0.550 µs | 0.500 µs | 1.100× | 1.20× | no |
| pow | 1,024 elements | 6.844 µs | 5.798 µs | 1.180× | 1.20× | no |
| power | 1,024 elements | 6.838 µs | 5.786 µs | 1.182× | 1.20× | no |
| Output reuse: cos | 512 × 3, float64 | 4.180 µs | 3.490 µs | 1.198× | 1.20× | no |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.600 µs | 0.500 µs | 1.200× | 1.20× | yes |
| exp | 1,024 elements | 2.296 µs | 1.885 µs | 1.218× | 1.20× | yes |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.500 µs | 0.400 µs | 1.250× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 0.500 µs | 0.400 µs | 1.250× | 1.20× | yes |
| Output reuse: sin | 512 × 3, float64 | 4.535 µs | 3.615 µs | 1.254× | 1.20× | yes |
| pow | 3 elements | 0.270 µs | 0.204 µs | 1.327× | 1.20× | yes |
| power | 3 elements | 0.270 µs | 0.203 µs | 1.334× | 1.20× | yes |
| Output reuse: log | 8 × 3, float64 | 0.310 µs | 0.230 µs | 1.348× | 1.20× | yes |
| log | 1,024 elements | 3.171 µs | 2.339 µs | 1.355× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 0.550 µs | 0.400 µs | 1.375× | 1.20× | yes |
| log2 | 1,024 elements | 3.128 µs | 2.270 µs | 1.378× | 1.20× | yes |
| Output reuse: log | 512 × 3, float64 | 4.527 µs | 3.250 µs | 1.393× | 1.20× | yes |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 0.525 µs | 0.375 µs | 1.400× | 1.20× | yes |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.700 µs | 0.500 µs | 1.400× | 1.20× | yes |
| Output reuse: arctan2 | 512 × 3, float64 | 11.348 µs | 7.995 µs | 1.419× | 1.20× | yes |
| Output reuse: exp | 512 × 3, float64 | 3.240 µs | 2.280 µs | 1.421× | 1.20× | yes |
| Output reuse: log2 | 512 × 3, float64 | 4.490 µs | 3.105 µs | 1.446× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6.450 µs | 4.450 µs | 1.449× | 1.20× | yes |
| Output reuse: log2 | 8 × 3, float64 | 0.310 µs | 0.212 µs | 1.459× | 1.20× | yes |
| Output reuse: expm1 | 512 × 3, float64 | 4.375 µs | 2.985 µs | 1.466× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 0.700 µs | 0.475 µs | 1.474× | 1.20× | yes |
| Output reuse: exp | 8 × 3, float64 | 0.295 µs | 0.200 µs | 1.475× | 1.20× | yes |
| Output reuse: power | 512 × 3, float64 | 10.140 µs | 6.857 µs | 1.479× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6.725 µs | 4.500 µs | 1.494× | 1.20× | yes |
| arctan | 1,024 elements | 3.590 µs | 2.401 µs | 1.495× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 0.675 µs | 0.450 µs | 1.500× | 1.20× | yes |
| in-place power | 3 elements | 0.300 µs | 0.200 µs | 1.500× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 0.675 µs | 0.450 µs | 1.500× | 1.20× | yes |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 0.500 µs | 0.325 µs | 1.538× | 1.20× | yes |
| Output reuse: log1p | 8 × 3, float64 | 0.360 µs | 0.233 µs | 1.548× | 1.20× | yes |
| Output reuse: arctan | 8 × 3, float64 | 0.330 µs | 0.210 µs | 1.571× | 1.20× | yes |
| Output reuse: expm1 | 8 × 3, float64 | 0.318 µs | 0.200 µs | 1.587× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.600 µs | 0.375 µs | 1.600× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, reversed | 0.800 µs | 0.500 µs | 1.600× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 0.800 µs | 0.500 µs | 1.600× | 1.20× | yes |
| Output reuse: arctan | 512 × 3, float64 | 5.190 µs | 3.240 µs | 1.602× | 1.20× | yes |
| expm1 | 1,024 elements | 3.006 µs | 1.875 µs | 1.603× | 1.20× | yes |
| Output reuse: log10 | 8 × 3, float64 | 0.355 µs | 0.220 µs | 1.614× | 1.20× | yes |
| Output reuse: arccos | 512 × 3, float64 | 5.500 µs | 3.402 µs | 1.616× | 1.20× | yes |
| Output reuse: arcsin | 512 × 3, float64 | 6.170 µs | 3.805 µs | 1.622× | 1.20× | yes |
| Output reuse: arcsin | 8 × 3, float64 | 0.350 µs | 0.212 µs | 1.647× | 1.20× | yes |
| Output reuse: cos | 8 × 3, float64 | 0.300 µs | 0.177 µs | 1.690× | 1.20× | yes |
| Output reuse: tan | 8 × 3, float64 | 0.335 µs | 0.198 µs | 1.696× | 1.20× | yes |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 0.850 µs | 0.500 µs | 1.700× | 1.20× | yes |
| Output reuse: sinh | 8 × 3, float64 | 0.360 µs | 0.210 µs | 1.714× | 1.20× | yes |
| arcsin | 1,024 elements | 4.218 µs | 2.442 µs | 1.727× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 0.700 µs | 0.400 µs | 1.750× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 0.875 µs | 0.500 µs | 1.750× | 1.20× | yes |
| 2D exp finite-domain | 8 × 12, float64, reversed | 0.700 µs | 0.400 µs | 1.750× | 1.20× | yes |
| log2 | 3 elements | 0.254 µs | 0.144 µs | 1.754× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8.350 µs | 4.700 µs | 1.777× | 1.20× | yes |
| expm1 | 3 elements | 0.260 µs | 0.146 µs | 1.777× | 1.20× | yes |
| exp | 3 elements | 0.254 µs | 0.142 µs | 1.779× | 1.20× | yes |
| log1p | 1,024 elements | 4.859 µs | 2.731 µs | 1.779× | 1.20× | yes |
| arcsin | 3 elements | 0.256 µs | 0.143 µs | 1.787× | 1.20× | yes |
| arctan | 3 elements | 0.261 µs | 0.145 µs | 1.800× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 0.900 µs | 0.500 µs | 1.800× | 1.20× | yes |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 0.900 µs | 0.500 µs | 1.800× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 0.900 µs | 0.500 µs | 1.800× | 1.20× | yes |
| log | 3 elements | 0.254 µs | 0.141 µs | 1.805× | 1.20× | yes |
| Output reuse: sin | 8 × 3, float64 | 0.325 µs | 0.180 µs | 1.806× | 1.20× | yes |
| sinh | 3 elements | 0.263 µs | 0.146 µs | 1.806× | 1.20× | yes |
| log1p | 3 elements | 0.270 µs | 0.148 µs | 1.818× | 1.20× | yes |
| log10 | 3 elements | 0.263 µs | 0.144 µs | 1.820× | 1.20× | yes |
| Output reuse: log1p | 512 × 3, float64 | 7.077 µs | 3.850 µs | 1.838× | 1.20× | yes |
| arcsinh | 3 elements | 0.269 µs | 0.145 µs | 1.845× | 1.20× | yes |
| log10 | 1,024 elements | 4.716 µs | 2.534 µs | 1.862× | 1.20× | yes |
| 2D log finite-domain | 8 × 12, float64, reversed | 0.750 µs | 0.400 µs | 1.875× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9.250 µs | 4.900 µs | 1.888× | 1.20× | yes |
| Output reuse: arcsinh | 8 × 3, float64 | 0.400 µs | 0.210 µs | 1.905× | 1.20× | yes |
| sin out | 512 elements | 2.735 µs | 1.417 µs | 1.929× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, reversed | 0.775 µs | 0.400 µs | 1.938× | 1.20× | yes |
| Output reuse: arctan2 | 8 × 3, float64 | 0.565 µs | 0.290 µs | 1.948× | 1.20× | yes |
| Output reuse: power | 8 × 3, float64 | 0.550 µs | 0.280 µs | 1.964× | 1.20× | yes |
| arctan2 | 1,024 elements | 8.669 µs | 4.393 µs | 1.973× | 1.20× | yes |
| Output reuse: arccos | 8 × 3, float64 | 0.340 µs | 0.170 µs | 2.000× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 0.600 µs | 0.300 µs | 2.000× | 1.20× | yes |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 0.900 µs | 0.450 µs | 2.000× | 1.20× | yes |
| sinh | 1,024 elements | 4.932 µs | 2.465 µs | 2.001× | 1.20× | yes |
| sin out | 8 elements | 0.285 µs | 0.140 µs | 2.036× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9.550 µs | 4.675 µs | 2.043× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11.300 µs | 5.500 µs | 2.055× | 1.20× | yes |
| Output reuse: log10 | 512 × 3, float64 | 6.830 µs | 3.275 µs | 2.085× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11.550 µs | 5.500 µs | 2.100× | 1.20× | yes |
| arccos | 3 elements | 0.236 µs | 0.111 µs | 2.120× | 1.20× | yes |
| cos | 3 elements | 0.234 µs | 0.110 µs | 2.127× | 1.20× | yes |
| arctan2 | 3 elements | 0.270 µs | 0.127 µs | 2.133× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10.100 µs | 4.700 µs | 2.149× | 1.20× | yes |
| tan | 3 elements | 0.236 µs | 0.110 µs | 2.151× | 1.20× | yes |
| cos | 1,024 elements | 2.851 µs | 1.297 µs | 2.198× | 1.20× | yes |
| sin | 3 elements | 0.243 µs | 0.110 µs | 2.204× | 1.20× | yes |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 0.775 µs | 0.350 µs | 2.214× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14.000 µs | 6.300 µs | 2.222× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 0.900 µs | 0.400 µs | 2.250× | 1.20× | yes |
| Output reuse: sinh | 512 × 3, float64 | 7.160 µs | 3.175 µs | 2.255× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8.800 µs | 3.900 µs | 2.256× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9.100 µs | 4.025 µs | 2.261× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14.200 µs | 6.250 µs | 2.272× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9.100 µs | 4.000 µs | 2.275× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8.200 µs | 3.600 µs | 2.278× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8.900 µs | 3.900 µs | 2.282× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 0.700 µs | 0.300 µs | 2.333× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, reversed | 9.150 µs | 3.900 µs | 2.346× | 1.20× | yes |
| arcsinh | 1,024 elements | 6.741 µs | 2.861 µs | 2.356× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8.500 µs | 3.600 µs | 2.361× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9.350 µs | 3.950 µs | 2.367× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1.000 µs | 0.400 µs | 2.500× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11.175 µs | 4.400 µs | 2.540× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.350 µs | 2.571× | 1.20× | yes |
| Output reuse: arcsinh | 512 × 3, float64 | 9.812 µs | 3.795 µs | 2.586× | 1.20× | yes |
| tan | 1,024 elements | 3.722 µs | 1.433 µs | 2.598× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11.475 µs | 4.400 µs | 2.608× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 0.850 µs | 0.325 µs | 2.615× | 1.20× | yes |
| in-place power | 1,024 elements | 0.800 µs | 0.300 µs | 2.667× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, reversed | 0.800 µs | 0.300 µs | 2.667× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12.100 µs | 4.400 µs | 2.750× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1.150 µs | 0.400 µs | 2.875× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12.350 µs | 4.200 µs | 2.940× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3.325 µs | 1.100 µs | 3.023× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3.500 µs | 1.100 µs | 3.182× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14.700 µs | 4.500 µs | 3.267× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15.000 µs | 4.550 µs | 3.297× | 1.20× | yes |
| arccos | 1,024 elements | 4.463 µs | 1.284 µs | 3.475× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13.500 µs | 3.850 µs | 3.506× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13.700 µs | 3.900 µs | 3.513× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20.225 µs | 4.400 µs | 4.597× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20.000 µs | 4.100 µs | 4.878× | 1.20× | yes |
| sin | 1,024 elements | 8.550 µs | 1.424 µs | 6.006× | 1.20× | yes |
