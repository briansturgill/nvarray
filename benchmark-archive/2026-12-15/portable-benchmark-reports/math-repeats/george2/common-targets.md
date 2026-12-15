# George2 common math target repeats

Each ratio uses the median time for each backend over two repeats with the unchanged build.

| Case | Layout | NumPy | nvarray | Speedup | Target | Pass |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| arcsin | 1,024 elements | 6.254 µs | 7.238 µs | 0.864× | 1.20× | no |
| Output reuse: arcsin | 512 × 3, float64 | 9.247 µs | 10.516 µs | 0.879× | 1.20× | no |
| Output reuse: arctan2 | 512 × 3, float64 | 22.658 µs | 25.680 µs | 0.882× | 1.20× | no |
| arctan | 1,024 elements | 6.256 µs | 6.933 µs | 0.902× | 1.20× | no |
| log | 1,024 elements | 6.511 µs | 6.517 µs | 0.999× | 1.20× | no |
| Output reuse: arctan | 512 × 3, float64 | 8.960 µs | 8.960 µs | 1.000× | 1.20× | no |
| Output reuse: arccos | 512 × 3, float64 | 9.571 µs | 9.552 µs | 1.002× | 1.20× | no |
| Output reuse: power | 512 × 3, float64 | 25.049 µs | 24.718 µs | 1.013× | 1.20× | no |
| Output reuse: log | 512 × 3, float64 | 8.811 µs | 8.470 µs | 1.040× | 1.20× | no |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.925 µs | 0.875 µs | 1.057× | 1.20× | no |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.936 µs | 0.880 µs | 1.064× | 1.20× | no |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.953 µs | 0.895 µs | 1.064× | 1.20× | no |
| Output reuse: log | 8 × 3, float64 | 0.503 µs | 0.470 µs | 1.071× | 1.20× | no |
| pow | 1,024 elements | 16.723 µs | 15.562 µs | 1.075× | 1.20× | no |
| power | 1,024 elements | 16.715 µs | 15.539 µs | 1.076× | 1.20× | no |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.127 µs | 1.043 µs | 1.081× | 1.20× | no |
| log1p | 1,024 elements | 8.387 µs | 7.657 µs | 1.095× | 1.20× | no |
| power | 3 elements | 0.414 µs | 0.377 µs | 1.099× | 1.20× | no |
| pow | 3 elements | 0.415 µs | 0.376 µs | 1.104× | 1.20× | no |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 0.933 µs | 0.840 µs | 1.111× | 1.20× | no |
| Output reuse: log1p | 8 × 3, float64 | 0.565 µs | 0.507 µs | 1.113× | 1.20× | no |
| exp | 1,024 elements | 6.028 µs | 5.395 µs | 1.117× | 1.20× | no |
| Output reuse: arctan | 8 × 3, float64 | 0.513 µs | 0.450 µs | 1.139× | 1.20× | no |
| Output reuse: exp | 8 × 3, float64 | 0.501 µs | 0.438 µs | 1.145× | 1.20× | no |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.986 µs | 0.853 µs | 1.156× | 1.20× | no |
| Output reuse: log1p | 512 × 3, float64 | 12.843 µs | 10.792 µs | 1.190× | 1.20× | no |
| Output reuse: arcsin | 8 × 3, float64 | 0.535 µs | 0.449 µs | 1.191× | 1.20× | no |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.033 µs | 0.866 µs | 1.192× | 1.20× | no |
| log2 | 1,024 elements | 7.474 µs | 6.260 µs | 1.194× | 1.20× | no |
| Output reuse: log2 | 8 × 3, float64 | 0.536 µs | 0.443 µs | 1.210× | 1.20× | yes |
| Output reuse: log10 | 8 × 3, float64 | 0.594 µs | 0.483 µs | 1.228× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.004 µs | 0.818 µs | 1.229× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.257 µs | 1.000 µs | 1.257× | 1.20× | yes |
| Output reuse: exp | 512 × 3, float64 | 8.654 µs | 6.850 µs | 1.263× | 1.20× | yes |
| Output reuse: log2 | 512 × 3, float64 | 10.811 µs | 8.454 µs | 1.279× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.073 µs | 0.834 µs | 1.287× | 1.20× | yes |
| Output reuse: expm1 | 8 × 3, float64 | 0.548 µs | 0.424 µs | 1.293× | 1.20× | yes |
| expm1 | 1,024 elements | 7.492 µs | 5.641 µs | 1.328× | 1.20× | yes |
| log10 | 1,024 elements | 9.385 µs | 6.979 µs | 1.345× | 1.20× | yes |
| Output reuse: power | 8 × 3, float64 | 1.016 µs | 0.729 µs | 1.394× | 1.20× | yes |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1.489 µs | 1.043 µs | 1.427× | 1.20× | yes |
| sin out | 512 elements | 4.055 µs | 2.827 µs | 1.434× | 1.20× | yes |
| 2D log finite-domain | 8 × 12, float64, reversed | 1.256 µs | 0.866 µs | 1.450× | 1.20× | yes |
| Output reuse: expm1 | 512 × 3, float64 | 11.576 µs | 7.895 µs | 1.466× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1.307 µs | 0.889 µs | 1.470× | 1.20× | yes |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1.326 µs | 0.899 µs | 1.474× | 1.20× | yes |
| Output reuse: arctan2 | 8 × 3, float64 | 0.959 µs | 0.642 µs | 1.495× | 1.20× | yes |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1.256 µs | 0.837 µs | 1.501× | 1.20× | yes |
| Output reuse: log10 | 512 × 3, float64 | 13.633 µs | 8.922 µs | 1.528× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19.004 µs | 12.407 µs | 1.532× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19.069 µs | 12.432 µs | 1.534× | 1.20× | yes |
| arctan2 | 1,024 elements | 16.696 µs | 10.837 µs | 1.541× | 1.20× | yes |
| Output reuse: sinh | 8 × 3, float64 | 0.702 µs | 0.447 µs | 1.571× | 1.20× | yes |
| Output reuse: sin | 512 × 3, float64 | 10.342 µs | 6.576 µs | 1.573× | 1.20× | yes |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1.367 µs | 0.855 µs | 1.598× | 1.20× | yes |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1.394 µs | 0.864 µs | 1.615× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1.364 µs | 0.837 µs | 1.631× | 1.20× | yes |
| Output reuse: cos | 512 × 3, float64 | 10.669 µs | 6.487 µs | 1.645× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1.603 µs | 0.970 µs | 1.653× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1.106 µs | 0.664 µs | 1.666× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25.829 µs | 15.500 µs | 1.666× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1.426 µs | 0.853 µs | 1.673× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.631 µs | 0.963 µs | 1.693× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1.109 µs | 0.655 µs | 1.694× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1.571 µs | 0.926 µs | 1.696× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1.572 µs | 0.921 µs | 1.706× | 1.20× | yes |
| in-place power | 1,024 elements | 0.799 µs | 0.468 µs | 1.708× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.032 µs | 0.602 µs | 1.714× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.021 µs | 0.591 µs | 1.727× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26.947 µs | 15.316 µs | 1.759× | 1.20× | yes |
| Output reuse: arcsinh | 8 × 3, float64 | 0.781 µs | 0.442 µs | 1.766× | 1.20× | yes |
| Output reuse: arccos | 8 × 3, float64 | 0.537 µs | 0.303 µs | 1.773× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16.939 µs | 9.503 µs | 1.782× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1.587 µs | 0.889 µs | 1.786× | 1.20× | yes |
| Output reuse: tan | 512 × 3, float64 | 11.126 µs | 6.164 µs | 1.805× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26.131 µs | 14.449 µs | 1.808× | 1.20× | yes |
| expm1 | 3 elements | 0.375 µs | 0.206 µs | 1.817× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17.400 µs | 9.555 µs | 1.821× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27.499 µs | 15.084 µs | 1.823× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1.651 µs | 0.886 µs | 1.863× | 1.20× | yes |
| Output reuse: cos | 8 × 3, float64 | 0.524 µs | 0.275 µs | 1.903× | 1.20× | yes |
| log2 | 3 elements | 0.390 µs | 0.204 µs | 1.911× | 1.20× | yes |
| arcsin | 3 elements | 0.374 µs | 0.196 µs | 1.912× | 1.20× | yes |
| log | 3 elements | 0.420 µs | 0.219 µs | 1.916× | 1.20× | yes |
| arctan | 3 elements | 0.374 µs | 0.195 µs | 1.917× | 1.20× | yes |
| log1p | 3 elements | 0.382 µs | 0.199 µs | 1.923× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21.469 µs | 10.958 µs | 1.959× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21.596 µs | 10.992 µs | 1.965× | 1.20× | yes |
| Output reuse: sin | 8 × 3, float64 | 0.544 µs | 0.272 µs | 1.999× | 1.20× | yes |
| sin out | 8 elements | 0.428 µs | 0.214 µs | 1.999× | 1.20× | yes |
| log10 | 3 elements | 0.388 µs | 0.194 µs | 2.002× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.859 µs | 0.920 µs | 2.020× | 1.20× | yes |
| sinh | 3 elements | 0.406 µs | 0.200 µs | 2.027× | 1.20× | yes |
| Output reuse: tan | 8 × 3, float64 | 0.549 µs | 0.269 µs | 2.042× | 1.20× | yes |
| exp | 3 elements | 0.405 µs | 0.194 µs | 2.091× | 1.20× | yes |
| arcsinh | 3 elements | 0.402 µs | 0.192 µs | 2.094× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2.035 µs | 0.961 µs | 2.119× | 1.20× | yes |
| arctan2 | 3 elements | 0.402 µs | 0.190 µs | 2.121× | 1.20× | yes |
| sinh | 1,024 elements | 13.917 µs | 6.528 µs | 2.132× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1.331 µs | 0.614 µs | 2.169× | 1.20× | yes |
| tan | 3 elements | 0.350 µs | 0.160 µs | 2.191× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1.389 µs | 0.631 µs | 2.200× | 1.20× | yes |
| cos | 3 elements | 0.347 µs | 0.156 µs | 2.222× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25.177 µs | 11.188 µs | 2.250× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25.310 µs | 11.152 µs | 2.269× | 1.20× | yes |
| sin | 3 elements | 0.355 µs | 0.156 µs | 2.280× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17.870 µs | 7.727 µs | 2.313× | 1.20× | yes |
| arccos | 3 elements | 0.344 µs | 0.149 µs | 2.313× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17.195 µs | 7.412 µs | 2.320× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, reversed | 17.694 µs | 7.434 µs | 2.380× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18.619 µs | 7.760 µs | 2.399× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2.228 µs | 0.926 µs | 2.406× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18.195 µs | 7.556 µs | 2.408× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18.781 µs | 7.780 µs | 2.414× | 1.20× | yes |
| Output reuse: sinh | 512 × 3, float64 | 21.050 µs | 8.718 µs | 2.414× | 1.20× | yes |
| arcsinh | 1,024 elements | 17.044 µs | 6.845 µs | 2.490× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21.911 µs | 8.728 µs | 2.510× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22.128 µs | 8.717 µs | 2.538× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19.744 µs | 7.202 µs | 2.742× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19.883 µs | 7.187 µs | 2.766× | 1.20× | yes |
| sin | 1,024 elements | 6.796 µs | 2.454 µs | 2.769× | 1.20× | yes |
| Output reuse: arcsinh | 512 × 3, float64 | 26.489 µs | 9.189 µs | 2.883× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21.128 µs | 7.196 µs | 2.936× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21.678 µs | 7.175 µs | 3.022× | 1.20× | yes |
| arccos | 1,024 elements | 6.605 µs | 2.059 µs | 3.208× | 1.20× | yes |
| tan | 1,024 elements | 8.100 µs | 2.484 µs | 3.261× | 1.20× | yes |
| in-place power | 3 elements | 0.514 µs | 0.149 µs | 3.440× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21.053 µs | 5.849 µs | 3.599× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21.477 µs | 5.865 µs | 3.662× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6.741 µs | 1.802 µs | 3.742× | 1.20× | yes |
| cos | 1,024 elements | 7.559 µs | 1.966 µs | 3.845× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27.668 µs | 7.064 µs | 3.917× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28.262 µs | 7.085 µs | 3.989× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40.798 µs | 9.382 µs | 4.349× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6.356 µs | 1.455 µs | 4.368× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 42.489 µs | 9.586 µs | 4.433× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50.059 µs | 8.590 µs | 5.828× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50.494 µs | 8.641 µs | 5.843× | 1.20× | yes |
