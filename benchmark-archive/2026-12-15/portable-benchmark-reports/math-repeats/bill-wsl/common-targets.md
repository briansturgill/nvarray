# Bill-WSL common math target repeats

Each ratio uses the median time for each backend over two repeats with the unchanged build.

| Case | Layout | NumPy | nvarray | Speedup | Target | Pass |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| log | 1,024 elements | 5.395 µs | 6.669 µs | 0.809× | 1.20× | no |
| log2 | 1,024 elements | 5.571 µs | 6.869 µs | 0.811× | 1.20× | no |
| log1p | 1,024 elements | 7.062 µs | 7.975 µs | 0.886× | 1.20× | no |
| Output reuse: log2 | 512 × 3, float64 | 8.253 µs | 9.130 µs | 0.904× | 1.20× | no |
| expm1 | 1,024 elements | 5.641 µs | 6.230 µs | 0.905× | 1.20× | no |
| Output reuse: arctan2 | 512 × 3, float64 | 22.465 µs | 24.595 µs | 0.913× | 1.20× | no |
| Output reuse: power | 512 × 3, float64 | 23.150 µs | 25.175 µs | 0.920× | 1.20× | no |
| Output reuse: arcsin | 512 × 3, float64 | 9.800 µs | 10.448 µs | 0.938× | 1.20× | no |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.950 µs | 1.000 µs | 0.950× | 1.20× | no |
| Output reuse: log1p | 512 × 3, float64 | 10.955 µs | 11.530 µs | 0.950× | 1.20× | no |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.100 µs | 1.150 µs | 0.957× | 1.20× | no |
| arctan | 1,024 elements | 6.579 µs | 6.849 µs | 0.961× | 1.20× | no |
| arcsin | 1,024 elements | 6.784 µs | 7.038 µs | 0.964× | 1.20× | no |
| pow | 1,024 elements | 14.503 µs | 14.948 µs | 0.970× | 1.20× | no |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000 µs | 1.000 µs | 1.000× | 1.20× | no |
| Output reuse: expm1 | 512 × 3, float64 | 8.880 µs | 8.813 µs | 1.008× | 1.20× | no |
| exp | 1,024 elements | 5.680 µs | 5.636 µs | 1.008× | 1.20× | no |
| power | 1,024 elements | 15.605 µs | 15.340 µs | 1.017× | 1.20× | no |
| Output reuse: arctan | 512 × 3, float64 | 9.328 µs | 9.040 µs | 1.032× | 1.20× | no |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.000 µs | 0.950 µs | 1.053× | 1.20× | no |
| Output reuse: log | 512 × 3, float64 | 9.880 µs | 9.353 µs | 1.056× | 1.20× | no |
| Output reuse: arccos | 512 × 3, float64 | 10.118 µs | 9.385 µs | 1.078× | 1.20× | no |
| Output reuse: exp | 512 × 3, float64 | 8.008 µs | 7.428 µs | 1.078× | 1.20× | no |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.100 µs | 1.000 µs | 1.100× | 1.20× | no |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.100 µs | 1.000 µs | 1.100× | 1.20× | no |
| Output reuse: log | 8 × 3, float64 | 0.595 µs | 0.540 µs | 1.102× | 1.20× | no |
| Output reuse: log1p | 8 × 3, float64 | 0.635 µs | 0.575 µs | 1.104× | 1.20× | no |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.050 µs | 0.950 µs | 1.105× | 1.20× | no |
| pow | 3 elements | 0.441 µs | 0.398 µs | 1.108× | 1.20× | no |
| power | 3 elements | 0.443 µs | 0.392 µs | 1.131× | 1.20× | no |
| Output reuse: exp | 8 × 3, float64 | 0.600 µs | 0.515 µs | 1.165× | 1.20× | no |
| Output reuse: log2 | 8 × 3, float64 | 0.610 µs | 0.520 µs | 1.173× | 1.20× | no |
| Output reuse: cos | 512 × 3, float64 | 9.403 µs | 7.950 µs | 1.183× | 1.20× | no |
| Output reuse: arctan | 8 × 3, float64 | 0.625 µs | 0.527 µs | 1.185× | 1.20× | no |
| Output reuse: expm1 | 8 × 3, float64 | 0.613 µs | 0.510 µs | 1.201× | 1.20× | yes |
| Output reuse: arcsin | 8 × 3, float64 | 0.640 µs | 0.520 µs | 1.231× | 1.20× | yes |
| Output reuse: sin | 512 × 3, float64 | 9.890 µs | 8.015 µs | 1.234× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.300 µs | 1.050 µs | 1.238× | 1.20× | yes |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.125 µs | 0.900 µs | 1.250× | 1.20× | yes |
| Output reuse: log10 | 8 × 3, float64 | 0.690 µs | 0.550 µs | 1.254× | 1.20× | yes |
| sin out | 512 elements | 3.885 µs | 3.020 µs | 1.286× | 1.20× | yes |
| log10 | 1,024 elements | 8.959 µs | 6.960 µs | 1.287× | 1.20× | yes |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1.600 µs | 1.200 µs | 1.333× | 1.20× | yes |
| Output reuse: log10 | 512 × 3, float64 | 12.630 µs | 9.353 µs | 1.350× | 1.20× | yes |
| Output reuse: power | 8 × 3, float64 | 1.095 µs | 0.795 µs | 1.377× | 1.20× | yes |
| 2D log finite-domain | 8 × 12, float64, reversed | 1.400 µs | 1.000 µs | 1.400× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.050 µs | 0.750 µs | 1.400× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16.125 µs | 11.500 µs | 1.402× | 1.20× | yes |
| Output reuse: sinh | 8 × 3, float64 | 0.750 µs | 0.525 µs | 1.429× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.050 µs | 0.725 µs | 1.448× | 1.20× | yes |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1.450 µs | 1.000 µs | 1.450× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16.500 µs | 11.350 µs | 1.454× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21.150 µs | 14.400 µs | 1.469× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21.550 µs | 14.400 µs | 1.497× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.500 µs | 1.000 µs | 1.500× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19.775 µs | 13.150 µs | 1.504× | 1.20× | yes |
| Output reuse: tan | 512 × 3, float64 | 12.460 µs | 8.215 µs | 1.517× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20.101 µs | 13.225 µs | 1.520× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15.450 µs | 10.150 µs | 1.522× | 1.20× | yes |
| arctan2 | 1,024 elements | 15.361 µs | 10.059 µs | 1.527× | 1.20× | yes |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1.475 µs | 0.950 µs | 1.553× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1.400 µs | 0.900 µs | 1.556× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15.950 µs | 10.200 µs | 1.564× | 1.20× | yes |
| Output reuse: arctan2 | 8 × 3, float64 | 1.095 µs | 0.700 µs | 1.564× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23.876 µs | 15.150 µs | 1.576× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 23.400 µs | 14.650 µs | 1.597× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.600 µs | 1.000 µs | 1.600× | 1.20× | yes |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1.600 µs | 1.000 µs | 1.600× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1.400 µs | 0.850 µs | 1.647× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1.900 µs | 1.150 µs | 1.652× | 1.20× | yes |
| Output reuse: cos | 8 × 3, float64 | 0.605 µs | 0.365 µs | 1.658× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1.575 µs | 0.950 µs | 1.658× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1.350 µs | 0.800 µs | 1.688× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1.700 µs | 1.000 µs | 1.700× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 24.651 µs | 14.500 µs | 1.700× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1.750 µs | 1.025 µs | 1.707× | 1.20× | yes |
| sin out | 8 elements | 0.515 µs | 0.300 µs | 1.717× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24.950 µs | 14.501 µs | 1.721× | 1.20× | yes |
| Output reuse: sin | 8 × 3, float64 | 0.635 µs | 0.365 µs | 1.740× | 1.20× | yes |
| Output reuse: arccos | 8 × 3, float64 | 0.645 µs | 0.370 µs | 1.743× | 1.20× | yes |
| log10 | 3 elements | 0.421 µs | 0.242 µs | 1.744× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1.850 µs | 1.050 µs | 1.762× | 1.20× | yes |
| log2 | 3 elements | 0.423 µs | 0.237 µs | 1.780× | 1.20× | yes |
| Output reuse: arcsinh | 8 × 3, float64 | 0.920 µs | 0.515 µs | 1.786× | 1.20× | yes |
| log1p | 3 elements | 0.448 µs | 0.250 µs | 1.788× | 1.20× | yes |
| Output reuse: tan | 8 × 3, float64 | 0.657 µs | 0.367 µs | 1.789× | 1.20× | yes |
| log | 3 elements | 0.434 µs | 0.240 µs | 1.804× | 1.20× | yes |
| sinh | 1,024 elements | 11.885 µs | 6.518 µs | 1.824× | 1.20× | yes |
| in-place power | 1,024 elements | 1.100 µs | 0.600 µs | 1.833× | 1.20× | yes |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1.650 µs | 0.900 µs | 1.834× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2.025 µs | 1.100 µs | 1.841× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2.000 µs | 1.075 µs | 1.860× | 1.20× | yes |
| arcsin | 3 elements | 0.456 µs | 0.244 µs | 1.869× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1.500 µs | 0.800 µs | 1.875× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15.101 µs | 8.000 µs | 1.888× | 1.20× | yes |
| arctan | 3 elements | 0.439 µs | 0.228 µs | 1.925× | 1.20× | yes |
| exp | 3 elements | 0.462 µs | 0.237 µs | 1.943× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15.900 µs | 8.150 µs | 1.951× | 1.20× | yes |
| sinh | 3 elements | 0.448 µs | 0.228 µs | 1.963× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, reversed | 15.700 µs | 7.950 µs | 1.975× | 1.20× | yes |
| arctan2 | 3 elements | 0.438 µs | 0.220 µs | 1.990× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2.000 µs | 1.000 µs | 2.000× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1.500 µs | 0.750 µs | 2.000× | 1.20× | yes |
| arccos | 3 elements | 0.388 µs | 0.192 µs | 2.024× | 1.20× | yes |
| tan | 3 elements | 0.382 µs | 0.188 µs | 2.035× | 1.20× | yes |
| expm1 | 3 elements | 0.528 µs | 0.259 µs | 2.036× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16.500 µs | 8.100 µs | 2.037× | 1.20× | yes |
| arcsinh | 3 elements | 0.478 µs | 0.234 µs | 2.048× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2.050 µs | 1.000 µs | 2.050× | 1.20× | yes |
| cos | 3 elements | 0.379 µs | 0.185 µs | 2.051× | 1.20× | yes |
| sin | 3 elements | 0.380 µs | 0.184 µs | 2.066× | 1.20× | yes |
| Output reuse: sinh | 512 × 3, float64 | 18.228 µs | 8.583 µs | 2.124× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19.100 µs | 8.850 µs | 2.158× | 1.20× | yes |
| in-place power | 3 elements | 0.650 µs | 0.300 µs | 2.167× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19.451 µs | 8.825 µs | 2.204× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18.175 µs | 8.050 µs | 2.258× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18.750 µs | 8.000 µs | 2.344× | 1.20× | yes |
| sin | 1,024 elements | 6.571 µs | 2.673 µs | 2.458× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19.325 µs | 7.850 µs | 2.462× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23.901 µs | 9.675 µs | 2.470× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19.651 µs | 7.950 µs | 2.472× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2.500 µs | 1.000 µs | 2.500× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18.400 µs | 7.200 µs | 2.556× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, reversed | 18.901 µs | 7.200 µs | 2.625× | 1.20× | yes |
| arcsinh | 1,024 elements | 18.367 µs | 6.762 µs | 2.716× | 1.20× | yes |
| cos | 1,024 elements | 6.796 µs | 2.223 µs | 3.056× | 1.20× | yes |
| arccos | 1,024 elements | 6.813 µs | 2.196 µs | 3.103× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6.100 µs | 1.950 µs | 3.128× | 1.20× | yes |
| Output reuse: arcsinh | 512 × 3, float64 | 30.413 µs | 9.440 µs | 3.222× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25.426 µs | 7.850 µs | 3.239× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 25.901 µs | 7.750 µs | 3.342× | 1.20× | yes |
| tan | 1,024 elements | 8.485 µs | 2.497 µs | 3.398× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 33.675 µs | 9.825 µs | 3.428× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35.150 µs | 9.225 µs | 3.810× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35.751 µs | 9.200 µs | 3.886× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6.050 µs | 1.450 µs | 4.172× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52.850 µs | 8.750 µs | 6.040× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52.626 µs | 8.650 µs | 6.084× | 1.20× | yes |
