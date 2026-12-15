# Fred Windows ARM64 native math target repeats

Each ratio uses the median time for each backend over two repeats with the unchanged build.

| Case | Layout | NumPy | nvarray | Speedup | Target | Pass |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| exp | 1,024 elements | 2.300 µs | 2.045 µs | 1.125× | 1.20× | no |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.600 µs | 0.525 µs | 1.143× | 1.20× | no |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 0.500 µs | 0.425 µs | 1.176× | 1.20× | no |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.600 µs | 0.500 µs | 1.200× | 1.20× | yes |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.500 µs | 0.400 µs | 1.250× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9.500 µs | 7.550 µs | 1.258× | 1.20× | yes |
| pow | 3 elements | 0.270 µs | 0.208 µs | 1.298× | 1.20× | yes |
| power | 3 elements | 0.270 µs | 0.208 µs | 1.300× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9.350 µs | 7.150 µs | 1.308× | 1.20× | yes |
| Output reuse: power | 512 × 3, float64 | 10.130 µs | 7.685 µs | 1.318× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 0.500 µs | 0.375 µs | 1.333× | 1.20× | yes |
| Output reuse: exp | 512 × 3, float64 | 3.240 µs | 2.410 µs | 1.344× | 1.20× | yes |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 0.475 µs | 0.350 µs | 1.357× | 1.20× | yes |
| log | 1,024 elements | 3.159 µs | 2.325 µs | 1.359× | 1.20× | yes |
| log2 | 1,024 elements | 3.118 µs | 2.262 µs | 1.379× | 1.20× | yes |
| Output reuse: log | 512 × 3, float64 | 4.532 µs | 3.245 µs | 1.397× | 1.20× | yes |
| Output reuse: cos | 512 × 3, float64 | 4.185 µs | 2.975 µs | 1.407× | 1.20× | yes |
| Output reuse: log | 8 × 3, float64 | 0.310 µs | 0.220 µs | 1.409× | 1.20× | yes |
| Output reuse: exp | 8 × 3, float64 | 0.290 µs | 0.205 µs | 1.415× | 1.20× | yes |
| Output reuse: arccos | 512 × 3, float64 | 5.497 µs | 3.885 µs | 1.415× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8.450 µs | 5.900 µs | 1.432× | 1.20× | yes |
| Output reuse: log2 | 8 × 3, float64 | 0.310 µs | 0.215 µs | 1.442× | 1.20× | yes |
| Output reuse: log2 | 512 × 3, float64 | 4.492 µs | 3.112 µs | 1.443× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6.500 µs | 4.475 µs | 1.453× | 1.20× | yes |
| arctan | 1,024 elements | 3.584 µs | 2.433 µs | 1.473× | 1.20× | yes |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.700 µs | 0.475 µs | 1.474× | 1.20× | yes |
| Output reuse: arcsin | 512 × 3, float64 | 6.170 µs | 4.185 µs | 1.474× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8.200 µs | 5.550 µs | 1.477× | 1.20× | yes |
| Output reuse: tan | 512 × 3, float64 | 4.580 µs | 3.085 µs | 1.485× | 1.20× | yes |
| Output reuse: sin | 512 × 3, float64 | 4.532 µs | 3.050 µs | 1.486× | 1.20× | yes |
| Output reuse: expm1 | 512 × 3, float64 | 4.370 µs | 2.935 µs | 1.489× | 1.20× | yes |
| power | 1,024 elements | 6.842 µs | 4.583 µs | 1.493× | 1.20× | yes |
| pow | 1,024 elements | 6.846 µs | 4.567 µs | 1.499× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6.700 µs | 4.450 µs | 1.506× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9.325 µs | 6.000 µs | 1.554× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 0.700 µs | 0.450 µs | 1.556× | 1.20× | yes |
| arcsin | 1,024 elements | 4.221 µs | 2.697 µs | 1.565× | 1.20× | yes |
| Output reuse: arctan | 8 × 3, float64 | 0.330 µs | 0.210 µs | 1.571× | 1.20× | yes |
| expm1 | 1,024 elements | 2.964 µs | 1.875 µs | 1.581× | 1.20× | yes |
| Output reuse: arctan | 512 × 3, float64 | 5.200 µs | 3.280 µs | 1.585× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9.100 µs | 5.700 µs | 1.596× | 1.20× | yes |
| Output reuse: expm1 | 8 × 3, float64 | 0.320 µs | 0.200 µs | 1.600× | 1.20× | yes |
| Output reuse: log1p | 8 × 3, float64 | 0.360 µs | 0.225 µs | 1.600× | 1.20× | yes |
| Output reuse: arcsin | 8 × 3, float64 | 0.355 µs | 0.220 µs | 1.614× | 1.20× | yes |
| Output reuse: log10 | 8 × 3, float64 | 0.355 µs | 0.220 µs | 1.614× | 1.20× | yes |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 0.825 µs | 0.500 µs | 1.650× | 1.20× | yes |
| Output reuse: cos | 8 × 3, float64 | 0.300 µs | 0.180 µs | 1.667× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 0.500 µs | 0.300 µs | 1.667× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 0.500 µs | 0.300 µs | 1.667× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 0.850 µs | 0.500 µs | 1.700× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 0.850 µs | 0.500 µs | 1.700× | 1.20× | yes |
| Output reuse: sinh | 8 × 3, float64 | 0.360 µs | 0.210 µs | 1.714× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.600 µs | 0.350 µs | 1.714× | 1.20× | yes |
| exp | 3 elements | 0.251 µs | 0.146 µs | 1.718× | 1.20× | yes |
| arctan | 3 elements | 0.258 µs | 0.148 µs | 1.742× | 1.20× | yes |
| expm1 | 3 elements | 0.262 µs | 0.150 µs | 1.743× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 0.700 µs | 0.400 µs | 1.750× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 0.700 µs | 0.400 µs | 1.750× | 1.20× | yes |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 0.875 µs | 0.500 µs | 1.750× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 0.525 µs | 0.300 µs | 1.750× | 1.20× | yes |
| arcsin | 3 elements | 0.259 µs | 0.148 µs | 1.751× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 0.750 µs | 0.425 µs | 1.765× | 1.20× | yes |
| sinh | 3 elements | 0.264 µs | 0.149 µs | 1.768× | 1.20× | yes |
| log1p | 1,024 elements | 4.860 µs | 2.745 µs | 1.770× | 1.20× | yes |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 0.800 µs | 0.450 µs | 1.778× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8.450 µs | 4.750 µs | 1.779× | 1.20× | yes |
| log2 | 3 elements | 0.260 µs | 0.146 µs | 1.784× | 1.20× | yes |
| log1p | 3 elements | 0.266 µs | 0.149 µs | 1.787× | 1.20× | yes |
| Output reuse: power | 8 × 3, float64 | 0.547 µs | 0.305 µs | 1.795× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 0.900 µs | 0.500 µs | 1.800× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 0.900 µs | 0.500 µs | 1.800× | 1.20× | yes |
| log10 | 3 elements | 0.264 µs | 0.145 µs | 1.814× | 1.20× | yes |
| log | 3 elements | 0.264 µs | 0.144 µs | 1.835× | 1.20× | yes |
| arcsinh | 3 elements | 0.269 µs | 0.146 µs | 1.836× | 1.20× | yes |
| Output reuse: log1p | 512 × 3, float64 | 7.070 µs | 3.842 µs | 1.840× | 1.20× | yes |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 0.950 µs | 0.500 µs | 1.900× | 1.20× | yes |
| sin out | 8 elements | 0.285 µs | 0.150 µs | 1.900× | 1.20× | yes |
| Output reuse: sin | 8 × 3, float64 | 0.325 µs | 0.170 µs | 1.912× | 1.20× | yes |
| log10 | 1,024 elements | 4.712 µs | 2.461 µs | 1.915× | 1.20× | yes |
| 2D log finite-domain | 8 × 12, float64, reversed | 0.775 µs | 0.400 µs | 1.938× | 1.20× | yes |
| Output reuse: arcsinh | 8 × 3, float64 | 0.407 µs | 0.210 µs | 1.940× | 1.20× | yes |
| Output reuse: tan | 8 × 3, float64 | 0.330 µs | 0.170 µs | 1.941× | 1.20× | yes |
| Output reuse: arccos | 8 × 3, float64 | 0.340 µs | 0.175 µs | 1.943× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11.300 µs | 5.700 µs | 1.982× | 1.20× | yes |
| sinh | 1,024 elements | 4.932 µs | 2.487 µs | 1.983× | 1.20× | yes |
| Output reuse: arctan2 | 512 × 3, float64 | 11.350 µs | 5.695 µs | 1.993× | 1.20× | yes |
| in-place power | 3 elements | 0.300 µs | 0.150 µs | 2.000× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, reversed | 0.800 µs | 0.400 µs | 2.000× | 1.20× | yes |
| 2D exp finite-domain | 8 × 12, float64, reversed | 0.700 µs | 0.350 µs | 2.000× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11.500 µs | 5.725 µs | 2.009× | 1.20× | yes |
| sin out | 512 elements | 2.735 µs | 1.340 µs | 2.041× | 1.20× | yes |
| arccos | 3 elements | 0.238 µs | 0.112 µs | 2.121× | 1.20× | yes |
| sin | 3 elements | 0.238 µs | 0.111 µs | 2.136× | 1.20× | yes |
| Output reuse: log10 | 512 × 3, float64 | 6.838 µs | 3.200 µs | 2.137× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10.050 µs | 4.700 µs | 2.138× | 1.20× | yes |
| arctan2 | 3 elements | 0.281 µs | 0.128 µs | 2.193× | 1.20× | yes |
| cos | 3 elements | 0.248 µs | 0.111 µs | 2.246× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8.875 µs | 3.950 µs | 2.247× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 0.900 µs | 0.400 µs | 2.250× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.400 µs | 2.250× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, reversed | 9.200 µs | 4.075 µs | 2.258× | 1.20× | yes |
| tan | 3 elements | 0.247 µs | 0.109 µs | 2.263× | 1.20× | yes |
| sin | 1,024 elements | 4.114 µs | 1.813 µs | 2.270× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14.125 µs | 6.200 µs | 2.278× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8.950 µs | 3.925 µs | 2.280× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14.250 µs | 6.200 µs | 2.298× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9.100 µs | 3.950 µs | 2.304× | 1.20× | yes |
| Output reuse: sinh | 512 × 3, float64 | 7.165 µs | 3.100 µs | 2.311× | 1.20× | yes |
| Output reuse: arctan2 | 8 × 3, float64 | 0.560 µs | 0.240 µs | 2.333× | 1.20× | yes |
| arcsinh | 1,024 elements | 6.720 µs | 2.859 µs | 2.350× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 0.950 µs | 0.400 µs | 2.375× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 0.975 µs | 0.400 µs | 2.438× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, reversed | 0.800 µs | 0.325 µs | 2.462× | 1.20× | yes |
| Output reuse: arcsinh | 512 × 3, float64 | 9.818 µs | 3.792 µs | 2.589× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11.100 µs | 4.200 µs | 2.643× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, reversed | 0.800 µs | 0.300 µs | 2.667× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 0.800 µs | 0.300 µs | 2.667× | 1.20× | yes |
| in-place power | 1,024 elements | 0.800 µs | 0.300 µs | 2.667× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11.500 µs | 4.225 µs | 2.722× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1.150 µs | 0.400 µs | 2.875× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12.175 µs | 4.200 µs | 2.899× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12.300 µs | 4.200 µs | 2.929× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3.300 µs | 1.100 µs | 3.000× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3.475 µs | 1.100 µs | 3.159× | 1.20× | yes |
| arctan2 | 1,024 elements | 14.040 µs | 4.381 µs | 3.205× | 1.20× | yes |
| arccos | 1,024 elements | 4.293 µs | 1.319 µs | 3.254× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14.750 µs | 4.500 µs | 3.278× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15.000 µs | 4.500 µs | 3.333× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13.500 µs | 3.900 µs | 3.462× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9.150 µs | 2.600 µs | 3.519× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13.750 µs | 3.900 µs | 3.526× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9.300 µs | 2.600 µs | 3.577× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9.700 µs | 2.600 µs | 3.731× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9.950 µs | 2.600 µs | 3.827× | 1.20× | yes |
| tan | 1,024 elements | 9.541 µs | 2.150 µs | 4.438× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20.225 µs | 4.400 µs | 4.597× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20.000 µs | 4.100 µs | 4.878× | 1.20× | yes |
| cos | 1,024 elements | 9.086 µs | 1.780 µs | 5.104× | 1.20× | yes |
