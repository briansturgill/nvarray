# Bill Windows x86-64 common math target repeats

Each ratio uses the median time for each backend over two repeats with the unchanged build.

| Case | Layout | NumPy | nvarray | Speedup | Target | Pass |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| Output reuse: cos | 512 × 3, float64 | 4.702 µs | 6.772 µs | 0.694× | 1.20× | no |
| Output reuse: sin | 512 × 3, float64 | 4.970 µs | 6.645 µs | 0.748× | 1.20× | no |
| log | 1,024 elements | 5.800 µs | 6.718 µs | 0.863× | 1.20× | no |
| log10 | 1,024 elements | 6.310 µs | 6.869 µs | 0.919× | 1.20× | no |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 0.850 µs | 0.900 µs | 0.944× | 1.20× | no |
| Output reuse: tan | 512 × 3, float64 | 6.707 µs | 7.062 µs | 0.950× | 1.20× | no |
| Output reuse: log10 | 512 × 3, float64 | 8.307 µs | 8.672 µs | 0.958× | 1.20× | no |
| Output reuse: arctan2 | 512 × 3, float64 | 19.777 µs | 20.430 µs | 0.968× | 1.20× | no |
| Output reuse: log | 512 × 3, float64 | 8.303 µs | 8.520 µs | 0.974× | 1.20× | no |
| arctan | 1,024 elements | 5.959 µs | 6.066 µs | 0.982× | 1.20× | no |
| Output reuse: arctan | 512 × 3, float64 | 8.238 µs | 8.090 µs | 1.018× | 1.20× | no |
| arcsin | 1,024 elements | 6.693 µs | 6.424 µs | 1.042× | 1.20× | no |
| Output reuse: arcsin | 512 × 3, float64 | 9.690 µs | 9.293 µs | 1.043× | 1.20× | no |
| log1p | 1,024 elements | 7.654 µs | 7.292 µs | 1.050× | 1.20× | no |
| Output reuse: log1p | 512 × 3, float64 | 10.710 µs | 10.190 µs | 1.051× | 1.20× | no |
| Output reuse: arccos | 512 × 3, float64 | 9.060 µs | 8.572 µs | 1.057× | 1.20× | no |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.850 µs | 1.059× | 1.20× | no |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.800 µs | 1.125× | 1.20× | no |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.075 µs | 0.950 µs | 1.132× | 1.20× | no |
| exp | 1,024 elements | 5.802 µs | 5.077 µs | 1.143× | 1.20× | no |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 0.800 µs | 0.700 µs | 1.143× | 1.20× | no |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 0.800 µs | 0.700 µs | 1.143× | 1.20× | no |
| sin out | 512 elements | 3.000 µs | 2.533 µs | 1.185× | 1.20× | no |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.950 µs | 0.800 µs | 1.188× | 1.20× | no |
| Output reuse: exp | 512 × 3, float64 | 7.890 µs | 6.610 µs | 1.194× | 1.20× | no |
| Output reuse: power | 512 × 3, float64 | 26.812 µs | 22.250 µs | 1.205× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 0.850 µs | 0.700 µs | 1.214× | 1.20× | yes |
| Output reuse: expm1 | 512 × 3, float64 | 9.217 µs | 7.548 µs | 1.221× | 1.20× | yes |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.050 µs | 0.850 µs | 1.235× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10.500 µs | 8.375 µs | 1.254× | 1.20× | yes |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 0.850 µs | 0.675 µs | 1.259× | 1.20× | yes |
| expm1 | 1,024 elements | 6.447 µs | 5.043 µs | 1.278× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.050 µs | 0.800 µs | 1.312× | 1.20× | yes |
| pow | 1,024 elements | 18.349 µs | 13.865 µs | 1.323× | 1.20× | yes |
| power | 1,024 elements | 18.394 µs | 13.871 µs | 1.326× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20.975 µs | 15.700 µs | 1.336× | 1.20× | yes |
| Output reuse: log10 | 8 × 3, float64 | 0.515 µs | 0.380 µs | 1.355× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13.450 µs | 9.750 µs | 1.379× | 1.20× | yes |
| Output reuse: log | 8 × 3, float64 | 0.515 µs | 0.370 µs | 1.392× | 1.20× | yes |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11.550 µs | 8.175 µs | 1.413× | 1.20× | yes |
| power | 3 elements | 0.481 µs | 0.340 µs | 1.413× | 1.20× | yes |
| pow | 3 elements | 0.480 µs | 0.337 µs | 1.423× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9.950 µs | 6.950 µs | 1.432× | 1.20× | yes |
| Output reuse: log1p | 8 × 3, float64 | 0.570 µs | 0.395 µs | 1.443× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21.700 µs | 15.000 µs | 1.447× | 1.20× | yes |
| arctan2 | 1,024 elements | 14.381 µs | 9.870 µs | 1.457× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21.700 µs | 14.875 µs | 1.459× | 1.20× | yes |
| Output reuse: arctan | 8 × 3, float64 | 0.520 µs | 0.355 µs | 1.465× | 1.20× | yes |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10.700 µs | 7.200 µs | 1.486× | 1.20× | yes |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13.875 µs | 9.300 µs | 1.492× | 1.20× | yes |
| Output reuse: exp | 8 × 3, float64 | 0.502 µs | 0.335 µs | 1.500× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.200 µs | 0.800 µs | 1.500× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18.350 µs | 12.200 µs | 1.504× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14.050 µs | 9.225 µs | 1.523× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15.600 µs | 10.225 µs | 1.526× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22.275 µs | 14.500 µs | 1.536× | 1.20× | yes |
| Output reuse: arcsin | 8 × 3, float64 | 0.540 µs | 0.350 µs | 1.543× | 1.20× | yes |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16.150 µs | 10.400 µs | 1.553× | 1.20× | yes |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18.900 µs | 12.125 µs | 1.559× | 1.20× | yes |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.250 µs | 0.800 µs | 1.562× | 1.20× | yes |
| log2 | 1,024 elements | 9.428 µs | 6.029 µs | 1.564× | 1.20× | yes |
| Output reuse: expm1 | 8 × 3, float64 | 0.532 µs | 0.340 µs | 1.566× | 1.20× | yes |
| Output reuse: sin | 8 × 3, float64 | 0.470 µs | 0.300 µs | 1.567× | 1.20× | yes |
| Output reuse: log2 | 512 × 3, float64 | 13.160 µs | 8.373 µs | 1.572× | 1.20× | yes |
| Output reuse: sinh | 512 × 3, float64 | 12.340 µs | 7.840 µs | 1.574× | 1.20× | yes |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1.425 µs | 0.900 µs | 1.583× | 1.20× | yes |
| sinh | 1,024 elements | 8.420 µs | 5.280 µs | 1.595× | 1.20× | yes |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14.300 µs | 8.800 µs | 1.625× | 1.20× | yes |
| Output reuse: cos | 8 × 3, float64 | 0.480 µs | 0.295 µs | 1.627× | 1.20× | yes |
| Output reuse: arctan2 | 8 × 3, float64 | 0.930 µs | 0.562 µs | 1.653× | 1.20× | yes |
| Output reuse: sinh | 8 × 3, float64 | 0.580 µs | 0.350 µs | 1.657× | 1.20× | yes |
| Output reuse: log2 | 8 × 3, float64 | 0.590 µs | 0.355 µs | 1.662× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1.300 µs | 0.775 µs | 1.677× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20.575 µs | 12.250 µs | 1.680× | 1.20× | yes |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21.050 µs | 12.500 µs | 1.684× | 1.20× | yes |
| Output reuse: tan | 8 × 3, float64 | 0.502 µs | 0.295 µs | 1.703× | 1.20× | yes |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1.450 µs | 0.850 µs | 1.706× | 1.20× | yes |
| Output reuse: arccos | 8 × 3, float64 | 0.525 µs | 0.305 µs | 1.721× | 1.20× | yes |
| sin | 1,024 elements | 4.450 µs | 2.572 µs | 1.730× | 1.20× | yes |
| 2D log finite-domain | 8 × 12, float64, reversed | 1.400 µs | 0.800 µs | 1.750× | 1.20× | yes |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1.575 µs | 0.900 µs | 1.750× | 1.20× | yes |
| Output reuse: power | 8 × 3, float64 | 1.055 µs | 0.600 µs | 1.758× | 1.20× | yes |
| sin out | 8 elements | 0.445 µs | 0.245 µs | 1.816× | 1.20× | yes |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1.550 µs | 0.850 µs | 1.824× | 1.20× | yes |
| cos | 1,024 elements | 4.235 µs | 2.319 µs | 1.826× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1.750 µs | 0.950 µs | 1.842× | 1.20× | yes |
| expm1 | 3 elements | 0.415 µs | 0.225 µs | 1.845× | 1.20× | yes |
| in-place power | 1,024 elements | 1.200 µs | 0.650 µs | 1.846× | 1.20× | yes |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1.300 µs | 0.700 µs | 1.857× | 1.20× | yes |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1.500 µs | 0.800 µs | 1.875× | 1.20× | yes |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1.350 µs | 0.700 µs | 1.929× | 1.20× | yes |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1.350 µs | 0.700 µs | 1.929× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1.950 µs | 1.000 µs | 1.950× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15.750 µs | 8.000 µs | 1.969× | 1.20× | yes |
| log1p | 3 elements | 0.427 µs | 0.215 µs | 1.986× | 1.20× | yes |
| sinh | 3 elements | 0.436 µs | 0.219 µs | 1.990× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1.800 µs | 0.900 µs | 2.000× | 1.20× | yes |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1.400 µs | 0.700 µs | 2.000× | 1.20× | yes |
| log | 3 elements | 0.453 µs | 0.222 µs | 2.046× | 1.20× | yes |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16.075 µs | 7.850 µs | 2.048× | 1.20× | yes |
| log2 | 3 elements | 0.455 µs | 0.222 µs | 2.051× | 1.20× | yes |
| exp | 3 elements | 0.408 µs | 0.198 µs | 2.062× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1.500 µs | 0.725 µs | 2.069× | 1.20× | yes |
| arcsin | 3 elements | 0.420 µs | 0.203 µs | 2.073× | 1.20× | yes |
| arctan | 3 elements | 0.422 µs | 0.202 µs | 2.087× | 1.20× | yes |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1.675 µs | 0.800 µs | 2.094× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, reversed | 15.350 µs | 7.300 µs | 2.103× | 1.20× | yes |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2.000 µs | 0.950 µs | 2.105× | 1.20× | yes |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1.750 µs | 0.825 µs | 2.121× | 1.20× | yes |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1.600 µs | 0.750 µs | 2.133× | 1.20× | yes |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15.375 µs | 7.150 µs | 2.150× | 1.20× | yes |
| arcsinh | 3 elements | 0.446 µs | 0.199 µs | 2.244× | 1.20× | yes |
| arctan2 | 3 elements | 0.481 µs | 0.212 µs | 2.265× | 1.20× | yes |
| Output reuse: arcsinh | 8 × 3, float64 | 0.810 µs | 0.350 µs | 2.314× | 1.20× | yes |
| tan | 3 elements | 0.424 µs | 0.183 µs | 2.320× | 1.20× | yes |
| sin | 3 elements | 0.412 µs | 0.171 µs | 2.410× | 1.20× | yes |
| cos | 3 elements | 0.392 µs | 0.162 µs | 2.428× | 1.20× | yes |
| log10 | 3 elements | 0.544 µs | 0.223 µs | 2.441× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18.325 µs | 7.350 µs | 2.493× | 1.20× | yes |
| arccos | 3 elements | 0.403 µs | 0.161 µs | 2.508× | 1.20× | yes |
| tan | 1,024 elements | 6.618 µs | 2.627 µs | 2.520× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2.050 µs | 0.775 µs | 2.645× | 1.20× | yes |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19.300 µs | 7.250 µs | 2.662× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18.375 µs | 6.900 µs | 2.663× | 1.20× | yes |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19.450 µs | 7.150 µs | 2.720× | 1.20× | yes |
| in-place power | 3 elements | 0.550 µs | 0.200 µs | 2.750× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24.400 µs | 8.600 µs | 2.837× | 1.20× | yes |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24.300 µs | 8.550 µs | 2.842× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5.850 µs | 2.000 µs | 2.925× | 1.20× | yes |
| arcsinh | 1,024 elements | 18.817 µs | 5.886 µs | 3.197× | 1.20× | yes |
| arccos | 1,024 elements | 6.575 µs | 2.015 µs | 3.263× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25.200 µs | 7.475 µs | 3.371× | 1.20× | yes |
| Output reuse: arcsinh | 512 × 3, float64 | 27.517 µs | 8.113 µs | 3.392× | 1.20× | yes |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2.600 µs | 0.750 µs | 3.467× | 1.20× | yes |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26.225 µs | 7.400 µs | 3.544× | 1.20× | yes |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6.225 µs | 1.750 µs | 3.557× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52.525 µs | 7.950 µs | 6.607× | 1.20× | yes |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 53.825 µs | 7.850 µs | 6.857× | 1.20× | yes |
