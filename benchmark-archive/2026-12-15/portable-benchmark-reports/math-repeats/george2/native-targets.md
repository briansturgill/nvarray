# George2 native math target repeats

Each ratio uses the median time for each backend over two repeats with the unchanged build.

| Case | Layout | NumPy | nvarray | Speedup | Target | Pass |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| arcsin | 1,024 elements | 6.235 µs | 7.493 µs | 0.832× | 1.20× | no |
| Output reuse: arctan2 | 512 × 3, float64 | 22.659 µs | 25.790 µs | 0.879× | 1.20× | no |
| Output reuse: arcsin | 512 × 3, float64 | 9.234 µs | 10.436 µs | 0.885× | 1.20× | no |
| arctan | 1,024 elements | 6.278 µs | 6.481 µs | 0.969× | 1.20× | no |
| Output reuse: arccos | 512 × 3, float64 | 9.538 µs | 9.577 µs | 0.996× | 1.20× | no |
| Output reuse: power | 512 × 3, float64 | 25.085 µs | 24.840 µs | 1.010× | 1.20× | no |
| Output reuse: log | 512 × 3, float64 | 8.824 µs | 8.400 µs | 1.050× | 1.20× | no |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.930 µs | 0.882 µs | 1.054× | 1.20× | no |
| log | 1,024 elements | 6.488 µs | 6.043 µs | 1.073× | 1.20× | no |
| Output reuse: arctan | 512 × 3, float64 | 9.600 µs | 8.903 µs | 1.078× | 1.20× | no |
| pow | 1,024 elements | 16.691 µs | 15.428 µs | 1.082× | 1.20× | no |
| power | 1,024 elements | 16.722 µs | 15.446 µs | 1.083× | 1.20× | no |
| power | 3 elements | 0.412 µs | 0.379 µs | 1.087× | 1.20× | no |
| pow | 3 elements | 0.414 µs | 0.379 µs | 1.093× | 1.20× | no |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.897 µs | 0.821 µs | 1.094× | 1.20× | no |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.103 µs | 1.006 µs | 1.096× | 1.20× | no |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 0.892 µs | 0.800 µs | 1.114× | 1.20× | no |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.975 µs | 0.873 µs | 1.117× | 1.20× | no |
| log1p | 1,024 elements | 8.382 µs | 7.480 µs | 1.121× | 1.20× | no |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.960 µs | 0.855 µs | 1.123× | 1.20× | no |
| Output reuse: log | 8 × 3, float64 | 0.517 µs | 0.449 µs | 1.152× | 1.20× | no |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.023 µs | 0.885 µs | 1.156× | 1.20× | no |
| Output reuse: arctan | 8 × 3, float64 | 0.524 µs | 0.446 µs | 1.177× | 1.20× | no |
| Output reuse: log1p | 8 × 3, float64 | 0.567 µs | 0.479 µs | 1.182× | 1.20× | no |
| Output reuse: arcsin | 8 × 3, float64 | 0.526 µs | 0.444 µs | 1.185× | 1.20× | no |
| exp | 1,024 elements | 6.107 µs | 5.146 µs | 1.187× | 1.20× | no |
| Output reuse: log1p | 512 × 3, float64 | 12.836 µs | 10.696 µs | 1.200× | 1.20× | yes |
| Output reuse: exp | 8 × 3, float64 | 0.510 µs | 0.420 µs | 1.216× | 1.20× | yes |
| log2 | 1,024 elements | 7.464 µs | 6.015 µs | 1.241× | 1.20× | yes |
| Output reuse: log2 | 8 × 3, float64 | 0.547 µs | 0.441 µs | 1.241× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 0.995 µs | 0.796 µs | 1.249× | 1.20× | yes |
| Output reuse: exp | 512 × 3, float64 | 8.654 µs | 6.816 µs | 1.270× | 1.20× | yes |
| Output reuse: log10 | 8 × 3, float64 | 0.604 µs | 0.470 µs | 1.286× | 1.20× | yes |
| Output reuse: log2 | 512 × 3, float64 | 10.807 µs | 8.363 µs | 1.292× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.248 µs | 0.965 µs | 1.293× | 1.20× | yes |
| Output reuse: expm1 | 8 × 3, float64 | 0.553 µs | 0.419 µs | 1.320× | 1.20× | yes |
| expm1 | 1,024 elements | 7.490 µs | 5.345 µs | 1.401× | 1.20× | yes |
| log10 | 1,024 elements | 9.380 µs | 6.362 µs | 1.474× | 1.20× | yes |
| Output reuse: power | 8 × 3, float64 | 1.050 µs | 0.712 µs | 1.476× | 1.20× | yes |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1.498 µs | 1.008 µs | 1.486× | 1.20× | yes |
| Output reuse: expm1 | 512 × 3, float64 | 11.711 µs | 7.863 µs | 1.489× | 1.20× | yes |
| 2D log finite-domain | 8 × 12, float64, reversed | 1.274 µs | 0.851 µs | 1.496× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1.321 µs | 0.882 µs | 1.498× | 1.20× | yes |
| arctan2 | 1,024 elements | 16.709 µs | 10.902 µs | 1.533× | 1.20× | yes |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1.356 µs | 0.878 µs | 1.544× | 1.20× | yes |
| Output reuse: log10 | 512 × 3, float64 | 13.651 µs | 8.828 µs | 1.546× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19.103 µs | 12.335 µs | 1.549× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19.061 µs | 12.305 µs | 1.549× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25.979 µs | 16.674 µs | 1.558× | 1.20× | yes |
| Output reuse: arctan2 | 8 × 3, float64 | 0.991 µs | 0.634 µs | 1.565× | 1.20× | yes |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1.274 µs | 0.808 µs | 1.578× | 1.20× | yes |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1.379 µs | 0.869 µs | 1.588× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27.064 µs | 17.030 µs | 1.589× | 1.20× | yes |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1.413 µs | 0.871 µs | 1.623× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26.142 µs | 15.675 µs | 1.668× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27.473 µs | 16.358 µs | 1.679× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1.357 µs | 0.803 µs | 1.689× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1.605 µs | 0.947 µs | 1.695× | 1.20× | yes |
| Output reuse: sinh | 8 × 3, float64 | 0.763 µs | 0.443 µs | 1.721× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1.609 µs | 0.927 µs | 1.735× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1.605 µs | 0.924 µs | 1.737× | 1.20× | yes |
| Output reuse: arccos | 8 × 3, float64 | 0.531 µs | 0.300 µs | 1.768× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1.148 µs | 0.648 µs | 1.770× | 1.20× | yes |
| in-place power | 1,024 elements | 0.838 µs | 0.471 µs | 1.777× | 1.20× | yes |
| Output reuse: arcsinh | 8 × 3, float64 | 0.795 µs | 0.441 µs | 1.801× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16.940 µs | 9.373 µs | 1.807× | 1.20× | yes |
| expm1 | 3 elements | 0.376 µs | 0.207 µs | 1.812× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1.643 µs | 0.900 µs | 1.826× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21.953 µs | 11.981 µs | 1.832× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17.401 µs | 9.421 µs | 1.847× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1.687 µs | 0.906 µs | 1.861× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1.192 µs | 0.639 µs | 1.866× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.744 µs | 0.933 µs | 1.870× | 1.20× | yes |
| log | 3 elements | 0.410 µs | 0.218 µs | 1.884× | 1.20× | yes |
| log2 | 3 elements | 0.376 µs | 0.198 µs | 1.901× | 1.20× | yes |
| arctan | 3 elements | 0.375 µs | 0.197 µs | 1.904× | 1.20× | yes |
| arcsin | 3 elements | 0.374 µs | 0.196 µs | 1.905× | 1.20× | yes |
| log1p | 3 elements | 0.380 µs | 0.199 µs | 1.912× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.095 µs | 0.562 µs | 1.948× | 1.20× | yes |
| sinh | 3 elements | 0.396 µs | 0.202 µs | 1.962× | 1.20× | yes |
| exp | 3 elements | 0.378 µs | 0.192 µs | 1.963× | 1.20× | yes |
| log10 | 3 elements | 0.389 µs | 0.197 µs | 1.981× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21.613 µs | 10.844 µs | 1.993× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21.846 µs | 10.832 µs | 2.017× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.852 µs | 0.894 µs | 2.072× | 1.20× | yes |
| arcsinh | 3 elements | 0.403 µs | 0.194 µs | 2.076× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23.667 µs | 11.344 µs | 2.086× | 1.20× | yes |
| arctan2 | 3 elements | 0.407 µs | 0.194 µs | 2.098× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2.003 µs | 0.932 µs | 2.149× | 1.20× | yes |
| tan | 3 elements | 0.343 µs | 0.157 µs | 2.189× | 1.20× | yes |
| arccos | 3 elements | 0.338 µs | 0.152 µs | 2.222× | 1.20× | yes |
| cos | 3 elements | 0.343 µs | 0.154 µs | 2.222× | 1.20× | yes |
| sin out | 8 elements | 0.434 µs | 0.194 µs | 2.238× | 1.20× | yes |
| sin | 3 elements | 0.342 µs | 0.152 µs | 2.253× | 1.20× | yes |
| Output reuse: tan | 8 × 3, float64 | 0.567 µs | 0.251 µs | 2.257× | 1.20× | yes |
| sinh | 1,024 elements | 13.930 µs | 6.149 µs | 2.266× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24.974 µs | 11.010 µs | 2.268× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25.303 µs | 10.994 µs | 2.302× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1.424 µs | 0.611 µs | 2.330× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.039 µs | 0.442 µs | 2.351× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17.834 µs | 7.568 µs | 2.357× | 1.20× | yes |
| Output reuse: cos | 8 × 3, float64 | 0.544 µs | 0.230 µs | 2.359× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2.216 µs | 0.918 µs | 2.415× | 1.20× | yes |
| Output reuse: sin | 8 × 3, float64 | 0.559 µs | 0.229 µs | 2.437× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17.169 µs | 7.029 µs | 2.443× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.067 µs | 0.432 µs | 2.470× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, reversed | 17.676 µs | 7.037 µs | 2.512× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19.078 µs | 7.439 µs | 2.565× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18.544 µs | 7.221 µs | 2.568× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18.863 µs | 7.239 µs | 2.606× | 1.20× | yes |
| Output reuse: tan | 512 × 3, float64 | 12.155 µs | 4.626 µs | 2.627× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19.963 µs | 7.575 µs | 2.635× | 1.20× | yes |
| arcsinh | 1,024 elements | 17.028 µs | 6.378 µs | 2.670× | 1.20× | yes |
| Output reuse: sinh | 512 × 3, float64 | 23.291 µs | 8.677 µs | 2.684× | 1.20× | yes |
| tan | 1,024 elements | 8.197 µs | 2.973 µs | 2.757× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21.128 µs | 7.287 µs | 2.900× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1.353 µs | 0.466 µs | 2.903× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21.517 µs | 7.389 µs | 2.912× | 1.20× | yes |
| Output reuse: arcsinh | 512 × 3, float64 | 27.280 µs | 9.201 µs | 2.965× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21.687 µs | 7.256 µs | 2.989× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 21.384 µs | 7.075 µs | 3.022× | 1.20× | yes |
| sin out | 512 elements | 4.359 µs | 1.435 µs | 3.039× | 1.20× | yes |
| arccos | 1,024 elements | 6.607 µs | 2.165 µs | 3.052× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1.393 µs | 0.453 µs | 3.080× | 1.20× | yes |
| Output reuse: sin | 512 × 3, float64 | 11.367 µs | 3.638 µs | 3.125× | 1.20× | yes |
| Output reuse: cos | 512 × 3, float64 | 11.593 µs | 3.663 µs | 3.165× | 1.20× | yes |
| sin | 1,024 elements | 6.824 µs | 2.148 µs | 3.177× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 22.812 µs | 7.039 µs | 3.241× | 1.20× | yes |
| cos | 1,024 elements | 7.586 µs | 2.192 µs | 3.461× | 1.20× | yes |
| in-place power | 3 elements | 0.522 µs | 0.142 µs | 3.663× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6.712 µs | 1.828 µs | 3.672× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27.758 µs | 7.105 µs | 3.907× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28.302 µs | 7.109 µs | 3.981× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6.473 µs | 1.596 µs | 4.055× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41.211 µs | 9.284 µs | 4.439× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 45.032 µs | 9.297 µs | 4.844× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50.100 µs | 8.565 µs | 5.850× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51.316 µs | 8.592 µs | 5.972× | 1.20× | yes |
