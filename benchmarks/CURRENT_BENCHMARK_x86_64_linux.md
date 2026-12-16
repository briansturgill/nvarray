# nvarray full benchmark (x86_64, linux)

**2026-12-16 07:33 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.16× faster** · Average nvarray vs NumPy: **5.14× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 81.4 | 86.8 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.1 | 86.9 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 87.6 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.0 | 86.8 | 1.03× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,019.4 | 1,038.7 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.8 | 47.4 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 47.1 | 46.9 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,024.4 | 24,775.6 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,099.8 | 60,516.8 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,661.3 | 21,328.7 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,390.0 | 64,730.8 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 215.1 | 196.9 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,806.4 | 12,580.2 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,728.8 | 2,483.7 | 1.10× faster |
| divmod | 1,024 elements | 10,205.7 | 9,267.7 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.1 | 123.4 | 1.10× faster |
| Array method: tolist | 3 elements | 124.5 | 112.4 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.3 | 122.1 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.9 | 125.5 | 1.12× faster |
| Array method: transpose | 3 elements | 232.9 | 206.8 | 1.13× faster |
| Array method: transpose | 1,024 elements | 239.5 | 211.2 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 139.3 | 122.3 | 1.14× faster |
| floor divide | 1,024 elements | 9,008.9 | 7,897.2 | 1.14× faster |
| integer minimum | 1,024 elements, int64 | 645.3 | 565.3 | 1.14× faster |
| integer maximum | 1,024 elements, int64 | 648.1 | 566.1 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.3 | 122.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 287.1 | 247.9 | 1.16× faster |
| Array method: reshape | 1,024 elements | 206.9 | 177.1 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.5 | 152.1 | 1.17× faster |
| trunc | 3 elements | 377.7 | 312.1 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.0 | 88.3 | 1.21× faster |
| in-place power | 1,024 elements | 797.5 | 648.5 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,590.6 | 1,273.0 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,238.6 | 51,744.1 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,140.1 | 2,484.4 | 1.26× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 922.0 | 725.0 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,330.4 | 45,364.2 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,676.6 | 9,789.7 | 1.29× faster |
| square | 3 elements | 376.5 | 290.6 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 408.0 | 314.7 | 1.30× faster |
| floor divide | 3 elements | 406.6 | 309.1 | 1.32× faster |
| Array method: reshape | 3 elements | 206.4 | 156.1 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,682.0 | 9,551.5 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 908.5 | 678.5 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.7 | 116.7 | 1.34× faster |
| Output reuse: divide | 512 × 3, float64 | 1,415.7 | 1,052.8 | 1.34× faster |
| isfinite | 1,024 elements | 600.5 | 445.9 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.7 | 116.1 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 393.8 | 291.3 | 1.35× faster |
| sqrt | 1,024 elements | 1,166.8 | 857.3 | 1.36× faster |
| Array method: all | 1,024 elements | 1,268.8 | 925.8 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 774.9 | 563.3 | 1.38× faster |
| Output reuse: add | 512 × 3, float64 | 932.5 | 677.2 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 771.7 | 559.4 | 1.38× faster |
| Output reuse: invert | 512 × 3, int64 | 723.9 | 523.0 | 1.38× faster |
| integer negative | 1,024 elements, int64 | 517.6 | 372.8 | 1.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,533.4 | 9,018.1 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 399.9 | 285.7 | 1.40× faster |
| Array method: ravel | 3 elements | 138.4 | 98.4 | 1.41× faster |
| Array method: ravel | 1,024 elements | 139.1 | 98.2 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 713.8 | 503.7 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 972.0 | 681.5 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,235.0 | 862.0 | 1.43× faster |
| Output reuse: power | 8 × 3, float64 | 985.8 | 684.2 | 1.44× faster |
| ceil | 1,024 elements | 615.0 | 425.4 | 1.45× faster |
| hypot | 1,024 elements | 9,485.5 | 6,556.2 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 535.4 | 369.2 | 1.45× faster |
| subtract | 1,024 elements | 797.3 | 549.8 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,113.0 | 766.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,645.0 | 1,131.0 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 799.6 | 549.6 | 1.45× faster |
| float64 | scalar 3 | 131.9 | 90.5 | 1.46× faster |
| float64 | scalar 1,024 | 131.8 | 90.2 | 1.46× faster |
| floor | 1,024 elements | 616.2 | 420.1 | 1.47× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,745.3 | 2,536.7 | 1.48× faster |
| Output reuse: cos | 8 × 3, float64 | 531.4 | 359.8 | 1.48× faster |
| Output reuse: abs | 512 × 3, float64 | 780.4 | 527.3 | 1.48× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,410.0 | 952.0 | 1.48× faster |
| negative | 1,024 elements | 569.2 | 383.2 | 1.49× faster |
| iterable | 1,024 elements | 123.5 | 83.0 | 1.49× faster |
| sqrt out | 512 elements | 784.1 | 524.2 | 1.50× faster |
| integer true divide | 1,024 elements, int64 | 2,365.3 | 1,562.8 | 1.51× faster |
| integer divide | 1,024 elements, int64 | 2,380.4 | 1,564.8 | 1.52× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,333.9 | 875.5 | 1.52× faster |
| Output reuse: tan | 8 × 3, float64 | 553.7 | 362.4 | 1.53× faster |
| in-place floor divide | 1,024 elements | 1,921.5 | 1,256.5 | 1.53× faster |
| divide | 1,024 elements | 952.0 | 621.1 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 699.1 | 455.0 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,223.7 | 3,377.4 | 1.55× faster |
| integer operator.negative | 1,024 elements, int64 | 561.2 | 361.1 | 1.55× faster |
| iterable | 3 elements | 129.2 | 83.1 | 1.55× faster |
| true divide | 1,024 elements | 961.7 | 617.4 | 1.56× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,399.7 | 1,538.2 | 1.56× faster |
| Output reuse: isinf | 512 × 3, float64 | 675.1 | 432.6 | 1.56× faster |
| normalize | 1,024 elements | 2,656.9 | 1,700.1 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,309.4 | 2,116.8 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 549.1 | 350.5 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,834.0 | 1,170.5 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 865.8 | 550.5 | 1.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 778.5 | 493.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 385.4 | 243.2 | 1.58× faster |
| indices | 32 × 32 | 3,207.4 | 2,018.5 | 1.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,170.0 | 736.1 | 1.59× faster |
| less equal | 1,024 elements | 547.3 | 343.6 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,499.5 | 940.5 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,508.5 | 944.5 | 1.60× faster |
| Output reuse: isfinite | 512 × 3, float64 | 689.2 | 430.2 | 1.60× faster |
| log1p | 1,024 elements | 8,367.4 | 5,195.8 | 1.61× faster |
| integer operator.subtract | 1,024 elements, int64 | 725.7 | 449.5 | 1.61× faster |
| zeros | 3 elements | 169.6 | 104.9 | 1.62× faster |
| random.rand | 1,024 elements | 6,214.9 | 3,823.4 | 1.63× faster |
| empty | 3 elements | 167.7 | 103.1 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,337.5 | 822.0 | 1.63× faster |
| Output reuse: clip | 512 × 3, float64 | 2,436.9 | 1,497.3 | 1.63× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,064.5 | 652.8 | 1.63× faster |
| abs | 1,024 elements | 626.5 | 383.2 | 1.63× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,256.7 | 767.3 | 1.64× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 897.5 | 545.0 | 1.65× faster |
| nvarray | 3 elements | 169.8 | 103.0 | 1.65× faster |
| log | 1,024 elements | 6,083.5 | 3,669.6 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 687.2 | 414.0 | 1.66× faster |
| Output reuse: trunc | 512 × 3, float64 | 786.7 | 472.1 | 1.67× faster |
| Output reuse: log | 8 × 3, float64 | 514.2 | 308.1 | 1.67× faster |
| trunc | 1,024 elements | 651.6 | 390.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,584.5 | 946.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,370.0 | 816.0 | 1.68× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 943.0 | 561.0 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,827.3 | 5,249.9 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,112.1 | 1,255.8 | 1.68× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 905.0 | 538.0 | 1.68× faster |
| Output reuse: multiply | 512 × 3, float64 | 937.1 | 554.8 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,125.5 | 10,129.5 | 1.69× faster |
| Output reuse: exp | 8 × 3, float64 | 509.3 | 300.6 | 1.69× faster |
| absolute | 1,024 elements | 650.1 | 383.3 | 1.70× faster |
| add | 3 elements | 381.2 | 223.6 | 1.70× faster |
| ndim | 3 elements | 179.6 | 105.3 | 1.71× faster |
| ndim | 1,024 elements | 180.0 | 105.3 | 1.71× faster |
| Output reuse: subtract | 512 × 3, float64 | 948.7 | 554.4 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,334.5 | 779.5 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,321.0 | 771.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,341.0 | 782.0 | 1.71× faster |
| equal | 1,024 elements | 587.9 | 342.8 | 1.71× faster |
| array | 3 elements | 319.4 | 185.9 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,351.5 | 783.5 | 1.72× faster |
| greater equal | 1,024 elements | 546.3 | 316.3 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,618.5 | 936.0 | 1.73× faster |
| zeros | 1,024 elements | 319.5 | 184.2 | 1.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,314.5 | 1,908.0 | 1.74× faster |
| greater | 1,024 elements | 550.6 | 316.1 | 1.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,402.5 | 805.0 | 1.74× faster |
| exp | 1,024 elements | 5,988.0 | 3,419.9 | 1.75× faster |
| nvarray | 1,024 elements | 291.3 | 165.9 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,488.0 | 847.0 | 1.76× faster |
| Array method: astype | 1,024 elements | 815.4 | 463.6 | 1.76× faster |
| less | 1,024 elements | 557.0 | 316.6 | 1.76× faster |
| not equal | 1,024 elements | 555.6 | 315.4 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,640.7 | 4,887.7 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 819.5 | 1.77× faster |
| empty like | 3 elements | 280.1 | 158.3 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,373.0 | 774.5 | 1.77× faster |
| integer operator.add | 1,024 elements, int64 | 697.8 | 393.4 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,932.5 | 9,540.5 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,955.5 | 2,228.0 | 1.78× faster |
| Array method: min | 1,024 elements | 735.0 | 413.4 | 1.78× faster |
| Arguments: bincount weights | 8 elements | 508.7 | 286.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,785.5 | 2,117.0 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 438.4 | 244.2 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 2,765.8 | 1,536.5 | 1.80× faster |
| size | 3 elements | 218.3 | 121.1 | 1.80× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,263.0 | 699.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,051.0 | 5,008.0 | 1.81× faster |
| bincount | 3 elements | 349.6 | 193.4 | 1.81× faster |
| empty | 1,024 elements | 215.7 | 119.2 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,134.0 | 5,043.0 | 1.81× faster |
| isinf | 1,024 elements | 588.9 | 325.1 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,416.5 | 781.5 | 1.81× faster |
| multiply | 3 elements | 382.2 | 210.4 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,212.5 | 1,216.5 | 1.82× faster |
| size | 1,024 elements | 218.4 | 119.9 | 1.82× faster |
| Output reuse: arctan | 8 × 3, float64 | 521.1 | 284.6 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 608.0 | 331.5 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,110.0 | 604.9 | 1.84× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,001.0 | 544.5 | 1.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,236.5 | 672.5 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,217.0 | 1,204.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,821.5 | 2,615.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,936.0 | 2,677.0 | 1.84× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,082.5 | 587.0 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,538.8 | 2,457.9 | 1.85× faster |
| where | 1,024 elements | 1,700.3 | 920.7 | 1.85× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,316.5 | 710.5 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,217.5 | 1,196.0 | 1.85× faster |
| Array method: max | 1,024 elements | 751.0 | 404.9 | 1.85× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,122.0 | 604.5 | 1.86× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,305.5 | 702.5 | 1.86× faster |
| fabs | 3 elements | 371.3 | 199.5 | 1.86× faster |
| integer add | 1,024 elements, int64 | 738.4 | 396.7 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,422.0 | 9,344.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,445.5 | 775.0 | 1.87× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 954.5 | 511.5 | 1.87× faster |
| signbit | 1,024 elements | 535.9 | 287.1 | 1.87× faster |
| sinh | 3 elements | 398.9 | 213.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,115.5 | 2,201.0 | 1.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 386.1 | 206.2 | 1.87× faster |
| Array method: copy | 3 elements | 242.5 | 129.3 | 1.88× faster |
| arcsinh | 3 elements | 402.7 | 214.7 | 1.88× faster |
| concatenate | 1,024 elements | 1,080.5 | 574.7 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,433.6 | 762.2 | 1.88× faster |
| Output reuse: arcsin | 8 × 3, float64 | 533.8 | 283.8 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,184.5 | 629.0 | 1.88× faster |
| rint | 1,024 elements | 623.6 | 331.1 | 1.88× faster |
| subtract | 3 elements | 379.6 | 201.3 | 1.89× faster |
| Array method: flatten | 3 elements | 248.1 | 131.4 | 1.89× faster |
| column stack | 1,024 elements | 2,738.6 | 1,444.9 | 1.90× faster |
| fromiter | 3 elements | 547.6 | 288.7 | 1.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,822.5 | 2,013.5 | 1.90× faster |
| Output reuse: log2 | 8 × 3, float64 | 542.3 | 285.1 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 241.4 | 126.9 | 1.90× faster |
| Arguments: fromiter count | 8 Python integers | 689.9 | 362.6 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,097.0 | 575.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,980.5 | 4,704.0 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,122.5 | 587.5 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,350.0 | 705.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 962.3 | 501.8 | 1.92× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,090.5 | 568.5 | 1.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,059.0 | 551.5 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,558.5 | 811.5 | 1.92× faster |
| integer less | 1,024 elements, int64 | 660.5 | 343.7 | 1.92× faster |
| Output reuse: log1p | 8 × 3, float64 | 573.6 | 298.1 | 1.92× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,594.0 | 827.5 | 1.93× faster |
| log10 | 3 elements | 382.9 | 198.6 | 1.93× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,477.0 | 765.5 | 1.93× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 792.4 | 410.3 | 1.93× faster |
| 2D vector addition | pre-existing rows | 404.0 | 209.1 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,881.5 | 2,008.0 | 1.93× faster |
| 3D vector addition | pre-existing rows | 407.6 | 210.7 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,765.5 | 1,946.0 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 285.5 | 147.5 | 1.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,001.8 | 13,398.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,949.0 | 4,607.0 | 1.94× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,032.5 | 531.5 | 1.94× faster |
| Arguments: tobytes order | 512 × 3, float64 | 917.0 | 471.8 | 1.94× faster |
| Output reuse: divide | 8 × 3, float64 | 595.0 | 305.6 | 1.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,996.6 | 13,345.0 | 1.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,305.9 | 1,183.4 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,357.6 | 694.3 | 1.96× faster |
| empty like | 1,024 elements | 312.9 | 159.8 | 1.96× faster |
| fmin | 1,024 elements | 742.7 | 379.0 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,423.5 | 2,256.5 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,570.0 | 799.5 | 1.96× faster |
| rint | 3 elements | 365.0 | 185.8 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,053.5 | 2,061.0 | 1.97× faster |
| frombuffer.writable | 3 elements | 249.3 | 126.6 | 1.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,612.1 | 13,510.1 | 1.97× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.5 | 563.0 | 1.97× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,129.5 | 573.0 | 1.97× faster |
| log1p | 3 elements | 381.2 | 193.2 | 1.97× faster |
| interp.periodic | 1,024 elements | 37,823.0 | 19,102.6 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,450.2 | 731.5 | 1.98× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,968.0 | 1,496.5 | 1.98× faster |
| Output reuse: expm1 | 8 × 3, float64 | 556.7 | 280.6 | 1.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,010.0 | 1,517.0 | 1.98× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,105.5 | 557.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,932.5 | 1,476.5 | 1.99× faster |
| exp | 3 elements | 982.2 | 494.3 | 1.99× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,560.3 | 5,816.6 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,117.5 | 562.0 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,989.0 | 1,503.0 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,116.0 | 560.5 | 1.99× faster |
| expm1 | 3 elements | 378.0 | 189.8 | 1.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,076.0 | 2,045.0 | 1.99× faster |
| integer divmod | 3 elements, int64 | 902.7 | 452.7 | 1.99× faster |
| log | 3 elements | 372.9 | 187.0 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,790.0 | 897.5 | 1.99× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,151.0 | 576.5 | 2.00× faster |
| random.uniform | 1,024 elements | 7,832.4 | 3,921.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,367.5 | 684.5 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 511.6 | 255.6 | 2.00× faster |
| integer less equal | 1,024 elements, int64 | 665.1 | 331.7 | 2.01× faster |
| logical xor | 3 elements | 385.5 | 192.2 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,217.0 | 1,603.0 | 2.01× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 535.5 | 266.6 | 2.01× faster |
| Output reuse: rint | 512 × 3, float64 | 763.3 | 379.8 | 2.01× faster |
| sin out | 8 elements | 435.1 | 215.8 | 2.02× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,304.6 | 6,099.6 | 2.02× faster |
| bitwise invert | 1,024 elements | 589.5 | 292.2 | 2.02× faster |
| operator.divmod | 3 elements | 955.5 | 473.3 | 2.02× faster |
| Output reuse: add | 8 × 3, float64 | 608.4 | 301.2 | 2.02× faster |
| Output reuse: greater equal | 512 × 3, float64 | 813.7 | 402.8 | 2.02× faster |
| Output reuse: greater | 512 × 3, float64 | 810.6 | 401.0 | 2.02× faster |
| integer add | 3 elements, int64 | 375.4 | 185.7 | 2.02× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.5 | 544.0 | 2.02× faster |
| arctan | 3 elements | 374.5 | 184.9 | 2.03× faster |
| integer greater | 1,024 elements, int64 | 668.5 | 330.0 | 2.03× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,025.0 | 999.0 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 671.5 | 330.7 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 810.1 | 398.9 | 2.03× faster |
| arcsin | 3 elements | 374.6 | 184.2 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,322.0 | 650.0 | 2.03× faster |
| log2 | 3 elements | 382.7 | 188.1 | 2.03× faster |
| bitwise not | 1,024 elements | 594.9 | 292.1 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,380.5 | 2,634.0 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 409.3 | 200.3 | 2.04× faster |
| arctan2 | 3 elements | 415.1 | 203.0 | 2.04× faster |
| cumprod | 1,024 elements | 5,197.4 | 2,537.2 | 2.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 412.9 | 201.5 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,072.0 | 1,498.5 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.5 | 578.5 | 2.05× faster |
| fmax | 1,024 elements | 722.3 | 351.7 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 439.4 | 213.9 | 2.05× faster |
| logical or | 3 elements | 388.2 | 188.9 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,193.0 | 1,553.5 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,205.0 | 586.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,099.0 | 1,503.5 | 2.06× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.5 | 574.0 | 2.06× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 999.5 | 484.5 | 2.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,360.4 | 658.7 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,575.5 | 1,719.0 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 658.5 | 316.5 | 2.08× faster |
| fmin.different | 1,024 elements | 685.4 | 329.1 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,046.5 | 2,420.0 | 2.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.5 | 574.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,203.0 | 1,534.5 | 2.09× faster |
| Output reuse: multiply | 8 × 3, float64 | 604.3 | 289.3 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,970.5 | 1,422.0 | 2.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 600.9 | 287.6 | 2.09× faster |
| 3D vector subtraction | pre-existing rows | 406.7 | 194.5 | 2.09× faster |
| Output reuse: radians | 8 × 3, float64 | 408.3 | 195.2 | 2.09× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 443.5 | 211.8 | 2.09× faster |
| Output reuse: subtract | 8 × 3, float64 | 607.7 | 289.8 | 2.10× faster |
| integer multiply | 3 elements, int64 | 374.1 | 178.4 | 2.10× faster |
| 2D vector subtraction | pre-existing rows | 404.8 | 193.0 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,267.0 | 1,557.0 | 2.10× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 413.5 | 197.0 | 2.10× faster |
| concatenate | 3 elements | 581.1 | 276.8 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,202.5 | 572.5 | 2.10× faster |
| integer operator.invert | 1,024 elements, int64 | 593.6 | 282.4 | 2.10× faster |
| integer operator.less equal | 1,024 elements, int64 | 691.0 | 328.2 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 785.7 | 373.1 | 2.11× faster |
| square | 1,024 elements | 628.7 | 298.5 | 2.11× faster |
| invert | 1,024 elements | 614.6 | 291.4 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,603.5 | 2,654.0 | 2.11× faster |
| frombuffer | 1,024 elements | 251.2 | 118.9 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,311.5 | 1,566.5 | 2.11× faster |
| radians | 3 elements | 340.1 | 160.6 | 2.12× faster |
| take | 1,024 elements | 2,262.1 | 1,068.1 | 2.12× faster |
| integer remainder | 3 elements, int64 | 395.6 | 186.7 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,732.0 | 2,232.5 | 2.12× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 424.0 | 200.0 | 2.12× faster |
| deg2rad | 3 elements | 341.4 | 160.7 | 2.12× faster |
| integer operator.less | 1,024 elements, int64 | 694.1 | 326.7 | 2.12× faster |
| integer operator.greater | 1,024 elements, int64 | 693.3 | 326.2 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,238.0 | 1,522.5 | 2.13× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,215.5 | 1,510.0 | 2.13× faster |
| integer mod | 3 elements, int64 | 396.8 | 186.3 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,675.5 | 1,723.5 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,235.0 | 579.0 | 2.13× faster |
| frombuffer | 3 elements | 252.4 | 118.2 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 637.0 | 297.5 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.0 | 217.5 | 2.14× faster |
| Array method: flatten | 1,024 elements | 420.2 | 196.1 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.2 | 217.1 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,773.5 | 2,227.5 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 697.5 | 325.4 | 2.14× faster |
| copy | 3 elements | 432.7 | 201.8 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,153.0 | 536.5 | 2.15× faster |
| Array method: astype | 3 elements | 313.6 | 145.8 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,323.5 | 1,545.0 | 2.15× faster |
| squared distance | 1,024 elements | 1,533.0 | 712.2 | 2.15× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,204.5 | 559.5 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 875.0 | 406.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.5 | 562.0 | 2.16× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,278.7 | 1,054.8 | 2.16× faster |
| argmax | 1,024 elements | 1,115.6 | 515.9 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,023.0 | 1,395.5 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 484.5 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,337.0 | 615.5 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,224.0 | 563.0 | 2.17× faster |
| Output reuse: square | 512 × 3, float64 | 785.1 | 361.1 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,318.0 | 1,526.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,370.0 | 1,549.5 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,968.0 | 1,364.0 | 2.18× faster |
| pow | 1,024 elements | 16,902.1 | 7,767.5 | 2.18× faster |
| power | 1,024 elements | 16,887.9 | 7,760.8 | 2.18× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.0 | 494.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,758.0 | 1,719.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,797.0 | 1,735.0 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,762.5 | 1,262.0 | 2.19× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,052.4 | 480.7 | 2.19× faster |
| degrees | 3 elements | 336.6 | 153.4 | 2.19× faster |
| right shift | 3 elements | 374.2 | 170.5 | 2.19× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,213.5 | 552.5 | 2.20× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,979.7 | 900.1 | 2.20× faster |
| rad2deg | 3 elements | 336.5 | 152.9 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 549.5 | 2.21× faster |
| arcsinh | 1,024 elements | 17,030.0 | 7,715.5 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 871.0 | 394.0 | 2.21× faster |
| Arguments: take clip | 512 × 3, float64 | 2,457.9 | 1,111.1 | 2.21× faster |
| integer power | 3 elements, int64 | 376.6 | 170.2 | 2.21× faster |
| Array protocol: pickle | 3 int64 elements | 4,053.9 | 1,826.7 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,342.5 | 2,407.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 545.5 | 2.22× faster |
| integer pow | 3 elements, int64 | 377.9 | 170.2 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 397.0 | 178.7 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,138.0 | 22,559.5 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,269.5 | 1,916.5 | 2.23× faster |
| integer subtract | 3 elements, int64 | 380.0 | 170.5 | 2.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,121.8 | 1,399.8 | 2.23× faster |
| Array method: copy | 1,024 elements | 436.0 | 195.4 | 2.23× faster |
| Output reuse: less | 512 × 3, float64 | 802.5 | 359.6 | 2.23× faster |
| Arguments: interp period | 512 elements | 16,577.0 | 7,425.7 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 866.7 | 388.1 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 549.5 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,807.5 | 1,256.0 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 866.5 | 387.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,094.0 | 7,625.5 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,224.0 | 546.0 | 2.24× faster |
| searchsorted | 1,024 elements | 13,754.8 | 6,133.5 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,390.5 | 619.0 | 2.25× faster |
| where(condition): 1d | 8 elements | 383.4 | 170.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,352.0 | 2,377.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 838.5 | 372.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,201.0 | 532.5 | 2.26× faster |
| signbit | 3 elements | 364.8 | 161.6 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 659.5 | 292.0 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 551.4 | 244.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 827.5 | 366.0 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,888.5 | 834.5 | 2.26× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 449.5 | 198.5 | 2.26× faster |
| Output reuse: equal | 512 × 3, float64 | 813.8 | 359.3 | 2.26× faster |
| integer operator.multiply | 1,024 elements, int64 | 821.4 | 362.6 | 2.27× faster |
| left shift | 3 elements | 380.8 | 167.9 | 2.27× faster |
| integer equal | 1,024 elements, int64 | 617.6 | 272.2 | 2.27× faster |
| Output reuse: not equal | 512 × 3, float64 | 806.7 | 355.1 | 2.27× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 420.5 | 185.0 | 2.27× faster |
| integer not equal | 1,024 elements, int64 | 622.8 | 273.7 | 2.28× faster |
| Output reuse: less equal | 512 × 3, float64 | 812.6 | 357.1 | 2.28× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,241.5 | 22,514.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,063.5 | 1,783.0 | 2.28× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 863.4 | 378.2 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 421.5 | 184.5 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 838.0 | 366.5 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,797.0 | 8,216.5 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,551.5 | 1,989.5 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,772.0 | 1,211.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,304.0 | 1,440.0 | 2.29× faster |
| hypot | 3 elements | 388.7 | 169.3 | 2.30× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,110.4 | 482.7 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 843.5 | 366.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,838.0 | 8,171.5 | 2.31× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,367.1 | 1,025.9 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,088.5 | 7,832.5 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,071.0 | 1,762.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,296.5 | 1,859.0 | 2.31× faster |
| copysign | 3 elements | 397.1 | 171.8 | 2.31× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,624.0 | 702.5 | 2.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,576.0 | 5,439.5 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,358.5 | 587.0 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,805.5 | 1,212.0 | 2.31× faster |
| bitwise or | 3 elements | 373.9 | 161.5 | 2.32× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,024.5 | 442.5 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,930.5 | 7,743.5 | 2.32× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,683.3 | 2,453.3 | 2.32× faster |
| ceil | 3 elements | 349.8 | 150.9 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,116.5 | 1,775.5 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,612.0 | 1,989.0 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,013.5 | 437.0 | 2.32× faster |
| tan | 3 elements | 352.3 | 151.6 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 610.5 | 262.7 | 2.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 378.0 | 162.6 | 2.32× faster |
| copysign | 1,024 elements | 1,243.5 | 534.9 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,829.5 | 1,217.0 | 2.32× faster |
| all | 1,024 elements | 2,036.8 | 874.6 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 611.6 | 262.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 843.5 | 362.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,236.0 | 1,388.5 | 2.33× faster |
| floor | 3 elements | 350.5 | 150.3 | 2.33× faster |
| bitwise and | 3 elements | 375.1 | 160.8 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,320.0 | 564.0 | 2.34× faster |
| reshape | 1,024 elements | 642.8 | 274.4 | 2.34× faster |
| bitwise xor | 3 elements | 376.8 | 160.8 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,499.9 | 11,307.5 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,460.0 | 1,900.0 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,878.0 | 1,225.5 | 2.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,414.4 | 602.1 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,801.0 | 1,191.5 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,293.0 | 550.0 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,237.0 | 526.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,257.0 | 534.0 | 2.35× faster |
| right shift | 1,024 elements | 772.0 | 327.6 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,421.0 | 7,387.5 | 2.36× faster |
| transpose | 16 × 64 | 366.8 | 155.4 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,211.0 | 512.5 | 2.36× faster |
| atleast 1d | 1,024 elements | 242.8 | 102.7 | 2.36× faster |
| integer operator.multiply | 3 elements, int64 | 404.3 | 171.0 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,154.5 | 487.0 | 2.37× faster |
| integer operator.remainder | 3 elements, int64 | 421.5 | 177.8 | 2.37× faster |
| integer operator.add | 3 elements, int64 | 405.4 | 170.8 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,296.5 | 546.0 | 2.37× faster |
| isnan | 1,024 elements | 566.1 | 238.4 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,846.0 | 1,198.5 | 2.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 642.6 | 270.6 | 2.37× faster |
| atleast 1d | 3 elements | 243.1 | 102.3 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,833.5 | 1,191.0 | 2.38× faster |
| bitwise xor | 1,024 elements | 693.7 | 291.4 | 2.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.3 | 172.3 | 2.38× faster |
| divmod | 3 elements | 917.0 | 385.0 | 2.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 430.0 | 180.5 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,707.5 | 7,001.0 | 2.39× faster |
| bitwise and | 1,024 elements | 696.5 | 291.8 | 2.39× faster |
| sqrt out | 8 elements | 379.8 | 158.7 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 902.5 | 377.0 | 2.39× faster |
| unique: return counts | 512 elements | 12,279.8 | 5,127.6 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,905.0 | 1,213.0 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,238.3 | 934.3 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,373.5 | 7,667.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,284.5 | 3,455.5 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,847.0 | 2,021.0 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,363.5 | 1,819.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,199.5 | 10,503.5 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,577.0 | 7,731.5 | 2.40× faster |
| isinf | 3 elements | 379.6 | 157.9 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,346.5 | 560.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,165.5 | 7,970.5 | 2.40× faster |
| isnan | 3 elements | 379.3 | 157.7 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,303.0 | 1,788.0 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,101.9 | 873.1 | 2.41× faster |
| copy | 1,024 elements | 667.4 | 277.2 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,427.5 | 8,069.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,171.5 | 7,546.5 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,782.0 | 7,384.5 | 2.41× faster |
| cos | 3 elements | 354.2 | 147.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,254.5 | 7,990.0 | 2.41× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,038.0 | 430.5 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,122.5 | 3,366.5 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,868.5 | 2,017.5 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,285.0 | 532.5 | 2.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 646.5 | 267.6 | 2.42× faster |
| integer operator.equal | 1,024 elements, int64 | 649.4 | 268.8 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,027.5 | 425.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,170.5 | 7,917.0 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,396.0 | 576.5 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,265.5 | 522.5 | 2.42× faster |
| where(condition): 2d | 8 × 2 | 640.4 | 264.2 | 2.42× faster |
| bitwise or | 1,024 elements | 716.2 | 295.4 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 858.5 | 353.5 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,722.5 | 1,532.0 | 2.43× faster |
| atleast 2d | 1,024 elements | 468.0 | 192.6 | 2.43× faster |
| atleast 2d | 3 elements | 468.9 | 192.9 | 2.43× faster |
| sin | 3 elements | 353.1 | 145.2 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,388.0 | 10,840.5 | 2.43× faster |
| nonzero | 3 elements | 520.2 | 213.4 | 2.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,048.5 | 430.0 | 2.44× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,344.5 | 550.5 | 2.44× faster |
| 3D vector component-wise division | pre-existing rows | 397.0 | 162.5 | 2.44× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,036.5 | 424.0 | 2.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,930.5 | 1,606.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,506.5 | 10,421.0 | 2.45× faster |
| operator.xor | 1,024 elements | 700.7 | 286.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,092.0 | 445.5 | 2.45× faster |
| shape | 3 elements | 203.0 | 82.8 | 2.45× faster |
| operator.floordiv | 3 elements | 424.4 | 173.1 | 2.45× faster |
| transpose | 1 × 3 | 366.9 | 149.5 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,211.5 | 493.0 | 2.46× faster |
| shape | 1,024 elements | 203.6 | 82.8 | 2.46× faster |
| arccos | 3 elements | 348.7 | 141.8 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,721.0 | 1,512.5 | 2.46× faster |
| isfinite | 3 elements | 380.6 | 154.7 | 2.46× faster |
| logical and | 3 elements | 389.3 | 157.8 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 394.4 | 159.8 | 2.47× faster |
| in-place right shift | 1,024 elements | 1,320.5 | 535.0 | 2.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.5 | 431.5 | 2.47× faster |
| fmin | 3 elements | 430.2 | 174.2 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,035.0 | 419.0 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 629.7 | 254.7 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,933.5 | 1,591.0 | 2.47× faster |
| add | 1,024 elements | 782.8 | 316.3 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 378.2 | 152.8 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,938.5 | 1,590.5 | 2.48× faster |
| operator.right shift | 3 elements | 403.6 | 162.9 | 2.48× faster |
| random.randint | 1,024 elements | 11,292.0 | 4,557.4 | 2.48× faster |
| isscalar | 3 elements | 682.9 | 275.4 | 2.48× faster |
| isscalar | 1,024 elements | 681.7 | 274.8 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,251.0 | 504.0 | 2.48× faster |
| vstack | 1,024 elements | 2,385.0 | 960.4 | 2.48× faster |
| diagonal | 1 × 3 | 602.1 | 242.4 | 2.48× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.5 | 428.0 | 2.48× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 820.0 | 329.7 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,120.5 | 1,254.5 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,318.0 | 529.5 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,890.0 | 10,398.5 | 2.49× faster |
| Output reuse: sign | 8 × 3, float64 | 413.9 | 166.1 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,009.5 | 405.0 | 2.49× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,007.0 | 805.0 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,273.5 | 510.5 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,032.5 | 413.5 | 2.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,758.5 | 703.5 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,636.5 | 7,450.5 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,826.0 | 10,717.5 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,042.5 | 416.0 | 2.51× faster |
| diagonal | 32 × 32 | 608.8 | 242.9 | 2.51× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,279.0 | 2,106.0 | 2.51× faster |
| integer operator.subtract | 3 elements, int64 | 407.6 | 162.6 | 2.51× faster |
| unravel index | 3 elements | 794.3 | 316.7 | 2.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,012.5 | 1,995.5 | 2.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,878.0 | 1,543.5 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,183.5 | 471.0 | 2.51× faster |
| arctan | 1,024 elements | 6,211.2 | 2,470.7 | 2.51× faster |
| fmax | 3 elements | 429.9 | 171.0 | 2.51× faster |
| pow | 3 elements | 421.7 | 167.7 | 2.51× faster |
| power | 3 elements | 421.2 | 167.5 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,159.5 | 461.0 | 2.52× faster |
| integer less equal | 3 elements, int64 | 381.6 | 151.6 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,561.0 | 2,205.0 | 2.52× faster |
| integer less | 3 elements, int64 | 377.6 | 149.7 | 2.52× faster |
| Output reuse: rint | 8 × 3, float64 | 383.8 | 152.1 | 2.52× faster |
| logical and | 1,024 elements | 1,611.8 | 638.3 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,227.5 | 486.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,153.0 | 1,248.0 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,061.5 | 2,002.5 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,467.5 | 2,163.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,334.0 | 2,110.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,889.5 | 10,234.0 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.5 | 413.5 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,306.5 | 515.0 | 2.54× faster |
| interp.unordered | 3 elements | 785.2 | 309.3 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,650.0 | 2,225.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,202.0 | 1,260.0 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,282.5 | 1,291.5 | 2.54× faster |
| result type | 3 elements | 183.6 | 72.2 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,957.5 | 769.5 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,004.0 | 1,967.0 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 396.1 | 155.7 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,054.5 | 414.5 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,355.0 | 1,709.5 | 2.55× faster |
| arcsin | 1,024 elements | 6,201.7 | 2,432.5 | 2.55× faster |
| integer equal | 3 elements, int64 | 382.5 | 150.0 | 2.55× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 705.5 | 276.4 | 2.55× faster |
| result type | 1,024 elements | 184.1 | 72.1 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,965.5 | 769.5 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,762.5 | 9,693.5 | 2.55× faster |
| Output reuse: ceil | 8 × 3, float64 | 396.1 | 155.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,215.0 | 7,120.0 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 386.3 | 150.9 | 2.56× faster |
| operator.right shift | 1,024 elements | 774.4 | 302.2 | 2.56× faster |
| integer positive | 3 elements, int64 | 338.8 | 132.1 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,188.0 | 1,242.0 | 2.57× faster |
| integer not equal | 3 elements, int64 | 382.8 | 149.1 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,259.0 | 9,436.0 | 2.57× faster |
| integer negative | 3 elements, int64 | 345.4 | 134.3 | 2.57× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,782.5 | 1,469.5 | 2.57× faster |
| integer maximum | 3 elements, int64 | 383.1 | 148.7 | 2.58× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 645.5 | 250.5 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,283.5 | 498.0 | 2.58× faster |
| logical xor | 1,024 elements | 1,609.4 | 624.4 | 2.58× faster |
| round.decimals | 3 elements | 2,284.3 | 886.1 | 2.58× faster |
| integer minimum | 3 elements, int64 | 385.4 | 149.5 | 2.58× faster |
| greater equal | 3 elements | 388.6 | 150.7 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,380.0 | 535.0 | 2.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,897.0 | 3,448.8 | 2.58× faster |
| integer greater | 3 elements, int64 | 384.4 | 149.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,463.5 | 2,117.5 | 2.58× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,316.0 | 510.0 | 2.58× faster |
| Output reuse: floor | 8 × 3, float64 | 400.7 | 155.2 | 2.58× faster |
| less equal | 3 elements | 393.6 | 152.4 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 877.0 | 339.5 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,113.0 | 9,721.5 | 2.58× faster |
| integer greater equal | 3 elements, int64 | 385.8 | 149.3 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,075.0 | 416.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,724.0 | 1,436.5 | 2.59× faster |
| multiply | 1,024 elements | 792.7 | 305.6 | 2.59× faster |
| around.decimals | 3 elements | 2,280.7 | 879.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,159.5 | 8,920.0 | 2.60× faster |
| diff | 1,024 elements | 2,204.1 | 848.4 | 2.60× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 700.0 | 269.4 | 2.60× faster |
| positive | 3 elements | 343.9 | 132.1 | 2.60× faster |
| not equal | 3 elements | 394.5 | 151.5 | 2.60× faster |
| frombuffer.offset | 3 elements | 476.6 | 183.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,278.0 | 1,258.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,954.5 | 1,902.0 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,989.0 | 1,914.0 | 2.61× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,254.5 | 481.0 | 2.61× faster |
| flip | 1,024 elements | 412.2 | 158.0 | 2.61× faster |
| operator.xor | 3 elements | 405.1 | 155.2 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,065.0 | 408.0 | 2.61× faster |
| column stack | 3 elements | 1,633.3 | 625.7 | 2.61× faster |
| sign | 3 elements | 351.3 | 134.4 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 693.0 | 265.0 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,058.0 | 404.5 | 2.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,088.0 | 6,912.0 | 2.62× faster |
| equal | 3 elements | 395.3 | 151.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,333.0 | 1,273.0 | 2.62× faster |
| greater | 3 elements | 395.1 | 150.9 | 2.62× faster |
| integer operator.bitwise or | 3 elements, int64 | 403.8 | 154.2 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,229.5 | 469.5 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,051.5 | 401.5 | 2.62× faster |
| squeeze | 1 × 3 | 279.4 | 106.6 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,245.0 | 475.0 | 2.62× faster |
| integer abs | 3 elements, int64 | 339.3 | 129.4 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,958.5 | 1,890.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,218.5 | 1,227.0 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,197.5 | 456.5 | 2.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,968.9 | 749.5 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,915.0 | 6,431.5 | 2.63× faster |
| reshape | 3 elements | 664.9 | 252.5 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,406.5 | 9,268.0 | 2.63× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,379.0 | 523.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,239.0 | 8,813.0 | 2.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,998.0 | 6,436.5 | 2.64× faster |
| Output reuse: abs | 8 × 3, float64 | 398.0 | 150.7 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 885.0 | 335.0 | 2.64× faster |
| less | 3 elements | 395.3 | 149.6 | 2.64× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 654.0 | 247.5 | 2.64× faster |
| frombuffer.offset | 1,024 elements | 483.6 | 182.8 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,190.5 | 450.0 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,404.0 | 2,041.0 | 2.65× faster |
| integer absolute | 3 elements, int64 | 342.9 | 129.5 | 2.65× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,224.5 | 8,010.5 | 2.65× faster |
| integer operator.bitwise and | 3 elements, int64 | 405.8 | 153.1 | 2.65× faster |
| matmul | 1,024 elements | 874.6 | 329.9 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,364.0 | 514.5 | 2.65× faster |
| minimum | 3 elements | 392.6 | 148.0 | 2.65× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,394.0 | 525.0 | 2.66× faster |
| interp | 3 elements | 800.5 | 301.4 | 2.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,067.5 | 1,531.0 | 2.66× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.0 | 150.9 | 2.66× faster |
| log2 | 1,024 elements | 7,460.8 | 2,804.3 | 2.66× faster |
| flip | 3 elements | 414.8 | 155.8 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,335.5 | 9,516.0 | 2.66× faster |
| operator.left shift | 3 elements | 427.5 | 160.5 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,323.0 | 496.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,837.5 | 8,936.5 | 2.67× faster |
| minimum | 1,024 elements | 708.1 | 265.4 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,241.0 | 465.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,415.0 | 2,028.0 | 2.67× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.8 | 146.2 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,878.5 | 2,944.0 | 2.68× faster |
| maximum | 3 elements | 392.3 | 146.5 | 2.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,058.0 | 6,367.0 | 2.68× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,186.5 | 442.5 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,046.5 | 1,508.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,380.0 | 2,377.5 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,708.0 | 6,970.0 | 2.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,575.0 | 2,076.5 | 2.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,956.0 | 6,315.5 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.5 | 448.0 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,222.4 | 3,426.0 | 2.69× faster |
| Output reuse: hypot | 8 × 3, float64 | 799.5 | 296.9 | 2.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,917.0 | 9,246.5 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,283.5 | 3,073.0 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 702.5 | 260.5 | 2.70× faster |
| maximum | 1,024 elements | 701.0 | 259.8 | 2.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,015.5 | 4,822.5 | 2.70× faster |
| integer divide | 3 elements, int64 | 815.4 | 301.5 | 2.70× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,018.5 | 7,017.5 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,775.5 | 1,393.0 | 2.71× faster |
| Output reuse: isfinite | 8 × 3, float64 | 402.8 | 148.6 | 2.71× faster |
| vstack | 3 elements | 1,759.9 | 649.2 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,179.0 | 434.5 | 2.71× faster |
| Output reuse: negative | 8 × 3, float64 | 399.6 | 147.2 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,595.0 | 6,849.0 | 2.71× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,034.9 | 381.1 | 2.72× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 684.5 | 251.5 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.0 | 429.5 | 2.72× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.5 | 147.1 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,190.0 | 437.0 | 2.72× faster |
| where(condition): 2d | 512 × 2 | 5,462.7 | 2,004.7 | 2.72× faster |
| bitwise not | 3 elements | 368.0 | 135.0 | 2.73× faster |
| invert | 3 elements | 367.9 | 134.9 | 2.73× faster |
| Output reuse: invert | 8 × 3, int64 | 404.4 | 148.2 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,680.0 | 1,715.0 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,511.0 | 2,019.5 | 2.73× faster |
| arange | 3 elements | 354.5 | 129.9 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,414.0 | 1,250.5 | 2.73× faster |
| integer true divide | 3 elements, int64 | 823.4 | 301.5 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,565.5 | 1,671.5 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,305.0 | 477.5 | 2.73× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,825.1 | 3,959.7 | 2.73× faster |
| Output reuse: positive | 8 × 3, float64 | 399.2 | 146.0 | 2.73× faster |
| left shift | 1,024 elements | 673.3 | 246.2 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,228.0 | 449.0 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,235.0 | 451.5 | 2.74× faster |
| bitwise invert | 3 elements | 369.7 | 135.1 | 2.74× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.0 | 429.5 | 2.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,554.0 | 1,662.0 | 2.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,819.5 | 4,676.9 | 2.74× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,510.4 | 550.7 | 2.74× faster |
| Output reuse: fabs | 8 × 3, float64 | 407.1 | 148.4 | 2.74× faster |
| array equal | 1,024 elements | 1,578.1 | 574.6 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,780.5 | 1,375.5 | 2.75× faster |
| fliplr | 1,024 elements | 343.6 | 124.9 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,306.5 | 474.5 | 2.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,531.0 | 3,461.3 | 2.75× faster |
| fliplr | 3 elements | 344.3 | 125.0 | 2.75× faster |
| mod | 3 elements | 399.4 | 145.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,976.0 | 1,443.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,388.0 | 2,317.5 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,512.5 | 1,999.5 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,216.0 | 441.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,734.0 | 8,606.5 | 2.76× faster |
| arccos | 1,024 elements | 6,346.3 | 2,299.6 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,334.5 | 483.5 | 2.76× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,508.5 | 546.2 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,350.5 | 488.5 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,252.0 | 452.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,347.5 | 2,294.0 | 2.77× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,516.1 | 547.8 | 2.77× faster |
| remainder | 3 elements | 400.7 | 144.7 | 2.77× faster |
| argwhere | 1,024 elements | 5,231.9 | 1,887.6 | 2.77× faster |
| count nonzero | 3 elements | 272.2 | 98.2 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 718.0 | 259.0 | 2.77× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,051.7 | 738.9 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,565.5 | 2,362.0 | 2.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,859.5 | 1,387.5 | 2.78× faster |
| integer operator.less equal | 3 elements, int64 | 401.9 | 144.4 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,576.0 | 1,643.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,104.0 | 8,294.5 | 2.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,980.5 | 711.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,481.0 | 2,326.5 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,308.5 | 1,546.5 | 2.79× faster |
| vecdot | 1,024 elements | 792.2 | 284.3 | 2.79× faster |
| Output reuse: isinf | 8 × 3, float64 | 403.7 | 144.8 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,344.5 | 1,557.5 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,536.0 | 1,625.0 | 2.79× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,108.5 | 1,112.5 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,361.0 | 487.0 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 732.5 | 262.0 | 2.80× faster |
| sqrt | 3 elements | 338.4 | 121.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.0 | 450.5 | 2.80× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 787.5 | 281.5 | 2.80× faster |
| ones | 1,024 elements | 1,066.0 | 380.6 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,988.5 | 6,779.5 | 2.80× faster |
| divide | 3 elements | 369.4 | 131.8 | 2.80× faster |
| arange | 1,024 elements | 660.9 | 235.8 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,259.0 | 1,519.5 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 432.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.0 | 449.5 | 2.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,169.6 | 416.7 | 2.81× faster |
| true divide | 3 elements | 369.7 | 131.6 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,365.5 | 1,553.0 | 2.81× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,102.8 | 747.8 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.5 | 249.0 | 2.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,460.0 | 1,229.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,910.0 | 8,125.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,362.5 | 1,547.0 | 2.82× faster |
| Output reuse: clip | 8 × 3, float64 | 1,800.1 | 638.1 | 2.82× faster |
| dot | 1,024 elements | 651.2 | 230.7 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.5 | 430.0 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,241.0 | 439.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,106.0 | 1,098.5 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,344.0 | 475.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,276.0 | 1,156.0 | 2.83× faster |
| distance | 1,024 elements | 2,156.7 | 760.3 | 2.84× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 712.0 | 251.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.0 | 444.0 | 2.84× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,174.4 | 765.7 | 2.84× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,420.8 | 499.9 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,377.0 | 1,540.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,594.0 | 1,615.5 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,498.5 | 2,285.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,263.0 | 444.0 | 2.84× faster |
| Arguments: index range | 512 × 3, float64 | 26,906.5 | 9,447.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 1,547.0 | 2.86× faster |
| integer operator.greater equal | 3 elements, int64 | 410.1 | 143.5 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 358.6 | 125.4 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 363.8 | 127.2 | 2.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,917.9 | 670.5 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,424.5 | 1,196.5 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 409.8 | 143.1 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 747.5 | 261.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 572.5 | 199.8 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,453.5 | 1,553.0 | 2.87× faster |
| integer operator.greater | 3 elements, int64 | 410.3 | 142.9 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 409.9 | 142.7 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,320.5 | 1,504.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,782.5 | 1,314.5 | 2.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 687.0 | 238.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,043.5 | 1,052.5 | 2.89× faster |
| array equiv | 1,024 elements | 1,954.2 | 675.1 | 2.89× faster |
| around.decimals | 1,024 elements | 3,598.9 | 1,243.1 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,535.0 | 1,911.0 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 362.5 | 125.0 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,967.0 | 4,471.0 | 2.90× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.5 | 241.5 | 2.90× faster |
| in-place floor divide | 3 elements | 914.0 | 315.0 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,670.0 | 1,264.5 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,565.0 | 1,572.0 | 2.90× faster |
| integer positive | 1,024 elements, int64 | 584.6 | 201.3 | 2.90× faster |
| sort | 3 elements, non-monotonic | 816.8 | 281.2 | 2.90× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,459.5 | 1,535.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,769.5 | 1,296.0 | 2.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,873.0 | 6,142.5 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,209.5 | 1,446.5 | 2.91× faster |
| inner | 1,024 elements | 823.6 | 282.9 | 2.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,865.5 | 1,327.5 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 364.9 | 125.3 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,344.0 | 461.5 | 2.91× faster |
| negative | 3 elements | 354.0 | 121.5 | 2.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,011.0 | 346.6 | 2.92× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 621.2 | 212.9 | 2.92× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,409.1 | 482.5 | 2.92× faster |
| Output reuse: fmin | 8 × 3, float64 | 618.7 | 211.7 | 2.92× faster |
| argmin | 1,024 elements | 1,117.7 | 382.3 | 2.92× faster |
| operator.matmul | 1,024 elements | 856.4 | 292.8 | 2.92× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 622.5 | 212.8 | 2.93× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,048.5 | 1,382.6 | 2.93× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,170.9 | 1,765.8 | 2.93× faster |
| ptp | 1,024 elements | 2,348.1 | 801.2 | 2.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,665.5 | 1,591.5 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,380.5 | 1,835.0 | 2.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,646.5 | 1,243.0 | 2.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,847.0 | 6,082.0 | 2.93× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,337.5 | 455.5 | 2.94× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,174.1 | 740.4 | 2.94× faster |
| integer operator.absolute | 3 elements, int64 | 360.6 | 122.5 | 2.94× faster |
| diag | 3 elements | 1,032.4 | 350.5 | 2.95× faster |
| integer operator.equal | 3 elements, int64 | 426.2 | 144.6 | 2.95× faster |
| Arguments: take clip | 8 × 3, float64 | 1,005.5 | 341.1 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,294.5 | 439.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,685.0 | 1,249.5 | 2.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,843.9 | 625.1 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,236.0 | 418.5 | 2.95× faster |
| broadcast arrays | 1,024 elements | 1,043.6 | 353.3 | 2.95× faster |
| broadcast arrays | 3 elements | 1,044.8 | 353.1 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 1,250.5 | 2.97× faster |
| logical not | 3 elements | 350.2 | 118.0 | 2.97× faster |
| log10 | 1,024 elements | 9,395.1 | 3,165.1 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,670.5 | 1,236.5 | 2.97× faster |
| sign | 1,024 elements | 1,201.9 | 404.0 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,717.5 | 1,249.5 | 2.98× faster |
| diag | 32 elements | 1,333.1 | 448.0 | 2.98× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.5 | 1,275.0 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,311.0 | 1,110.0 | 2.98× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,509.6 | 839.8 | 2.99× faster |
| Array protocol: contains | 1,024 int64 elements | 1,701.1 | 569.2 | 2.99× faster |
| round.decimals | 1,024 elements | 3,696.8 | 1,236.5 | 2.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,992.0 | 1,332.5 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,642.0 | 1,547.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 624.3 | 208.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,941.5 | 1,312.5 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,357.0 | 451.5 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 465.0 | 3.01× faster |
| integer operator.invert | 3 elements, int64 | 381.3 | 126.5 | 3.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,728.0 | 572.5 | 3.02× faster |
| bool | scalar 3 | 255.5 | 84.6 | 3.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,415.0 | 468.5 | 3.02× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,543.0 | 1,500.0 | 3.03× faster |
| flatnonzero | 3 elements | 918.4 | 302.3 | 3.04× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,614.5 | 1,186.0 | 3.05× faster |
| random.rand | 3 elements | 548.0 | 179.6 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,752.0 | 3.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,262.0 | 413.0 | 3.06× faster |
| Output reuse: sign | 512 × 3, float64 | 1,730.0 | 566.1 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,467.5 | 1,788.5 | 3.06× faster |
| 2D vector absolute value | pre-existing rows | 377.2 | 123.3 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,844.0 | 1,256.5 | 3.06× faster |
| eye | 2 × 2 | 1,022.9 | 333.9 | 3.06× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,481.6 | 809.5 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,583.5 | 1,494.5 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,443.0 | 470.5 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,849.5 | 1,253.5 | 3.07× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,277.3 | 415.7 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,631.9 | 4,433.5 | 3.07× faster |
| expm1 | 1,024 elements | 7,470.3 | 2,429.2 | 3.08× faster |
| Arguments: searchsorted right | 512 elements | 942.0 | 306.2 | 3.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,948.5 | 1,281.5 | 3.08× faster |
| integer operator.true divide | 3 elements, int64 | 846.8 | 274.7 | 3.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,019.7 | 4,871.9 | 3.08× faster |
| Output reuse: radians | 512 × 3, float64 | 2,407.8 | 781.0 | 3.08× faster |
| stack | 1,024 elements | 2,628.5 | 852.0 | 3.09× faster |
| logical not | 1,024 elements | 1,082.9 | 350.7 | 3.09× faster |
| isneginf | 1,024 elements | 1,724.2 | 558.0 | 3.09× faster |
| fmin.different | 3 elements | 390.2 | 126.0 | 3.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,346.0 | 434.5 | 3.10× faster |
| Arguments: unique equal nan | 512 elements | 10,743.9 | 3,466.6 | 3.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,544.0 | 1,465.0 | 3.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,138.5 | 367.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,584.5 | 1,155.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,881.5 | 1,569.5 | 3.11× faster |
| bool | scalar 1,024 | 255.7 | 82.2 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,717.5 | 1,516.5 | 3.11× faster |
| array equiv | 3 elements | 1,466.2 | 470.6 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,972.5 | 1,274.5 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,459.5 | 1,429.0 | 3.12× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,150.5 | 368.5 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,780.5 | 1,210.5 | 3.12× faster |
| ix  | 1,024 elements | 1,885.4 | 603.6 | 3.12× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,199.5 | 384.0 | 3.12× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,737.0 | 5,037.0 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,683.5 | 6,928.0 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,932.5 | 1,575.0 | 3.13× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,354.4 | 2,979.9 | 3.14× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,060.0 | 4,796.5 | 3.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,904.1 | 924.3 | 3.14× faster |
| 3D vector absolute value | pre-existing rows | 386.8 | 122.7 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,965.0 | 1,574.5 | 3.15× faster |
| Array method: prod | 3 elements | 626.1 | 198.3 | 3.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,036.5 | 1,278.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,357.5 | 429.5 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,342.0 | 424.5 | 3.16× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,510.5 | 1,426.5 | 3.16× faster |
| Output reuse: sum | 512 × 3, float64 | 8,838.8 | 2,790.4 | 3.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,465.5 | 6,776.5 | 3.17× faster |
| squared length | 1,024 elements | 720.5 | 227.4 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,112.0 | 1,613.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,356.0 | 427.5 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,300.5 | 5,756.0 | 3.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,265.0 | 5,735.0 | 3.18× faster |
| moveaxis | 1 × 3 | 2,068.4 | 646.6 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,331.0 | 416.0 | 3.20× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 798.5 | 249.5 | 3.20× faster |
| in-place power | 3 elements | 453.0 | 141.5 | 3.20× faster |
| array equal | 3 elements | 1,216.2 | 379.8 | 3.20× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,663.5 | 1,143.5 | 3.20× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,363.0 | 425.3 | 3.20× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,243.7 | 2,255.4 | 3.21× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,368.2 | 425.9 | 3.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,353.0 | 421.0 | 3.21× faster |
| full | 1,024 elements | 973.8 | 302.6 | 3.22× faster |
| ix  | 3 elements | 1,885.2 | 585.7 | 3.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 603.9 | 187.4 | 3.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,432.5 | 444.5 | 3.22× faster |
| abs | 3 elements | 392.7 | 121.7 | 3.23× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,233.0 | 382.0 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,373.5 | 425.5 | 3.23× faster |
| linspace: dtype=bool | 512 samples | 6,178.4 | 1,913.3 | 3.23× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,368.3 | 423.6 | 3.23× faster |
| absolute | 3 elements | 393.2 | 121.6 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,014.0 | 1,240.5 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,961.5 | 1,223.0 | 3.24× faster |
| deg2rad | 1,024 elements | 1,742.8 | 537.7 | 3.24× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,375.7 | 424.4 | 3.24× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 370.5 | 114.2 | 3.24× faster |
| full like | 1,024 elements | 1,126.0 | 346.9 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,875.5 | 1,193.5 | 3.25× faster |
| rad2deg | 1,024 elements | 1,749.0 | 538.5 | 3.25× faster |
| degrees | 1,024 elements | 1,739.7 | 535.6 | 3.25× faster |
| radians | 1,024 elements | 1,751.5 | 538.8 | 3.25× faster |
| ones like | 1,024 elements | 1,362.5 | 418.7 | 3.25× faster |
| 3D vector negation | pre-existing rows | 374.0 | 114.9 | 3.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,874.5 | 882.3 | 3.26× faster |
| integer operator.positive | 1,024 elements, int64 | 606.4 | 186.1 | 3.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,263.5 | 999.5 | 3.27× faster |
| in-place left shift | 1,024 elements | 1,159.5 | 355.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,743.5 | 1,144.5 | 3.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,998.0 | 1,221.5 | 3.27× faster |
| trace | 32 × 32 | 1,016.0 | 310.2 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 5,589.3 | 1,705.8 | 3.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 686.1 | 209.1 | 3.28× faster |
| 2D vector negation | pre-existing rows | 374.9 | 114.2 | 3.28× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,105.0 | 336.4 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,569.0 | 1,390.5 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,892.0 | 880.0 | 3.29× faster |
| Output reuse: stack | 8 × 3, float64 | 2,218.8 | 674.1 | 3.29× faster |
| moveaxis | 16 × 64 | 2,082.2 | 630.9 | 3.30× faster |
| diff | 3 elements | 1,700.7 | 514.7 | 3.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,520.5 | 1,368.0 | 3.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,811.0 | 1,454.5 | 3.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,784.3 | 538.8 | 3.31× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,886.5 | 4,495.0 | 3.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,785.5 | 1,444.0 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,621.5 | 1,392.5 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,910.1 | 575.1 | 3.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 619.5 | 186.4 | 3.32× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,829.5 | 4,758.5 | 3.33× faster |
| nanmax | 1,024 elements, finite/NaN | 2,965.5 | 891.3 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,474.5 | 1,341.0 | 3.34× faster |
| Array method: prod | 1,024 elements | 1,712.5 | 513.1 | 3.34× faster |
| Output reuse: argmax | 8 × 3, float64 | 904.5 | 270.8 | 3.34× faster |
| linspace: dtype=int64 | 512 samples | 6,936.7 | 2,076.7 | 3.34× faster |
| Output reuse: maximum | 8 × 3, float64 | 624.1 | 186.8 | 3.34× faster |
| eye | 32 × 32 | 1,425.3 | 426.3 | 3.34× faster |
| take | 3 elements | 856.8 | 256.2 | 3.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,334.4 | 7,874.1 | 3.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,434.5 | 428.5 | 3.35× faster |
| cumsum | 1,024 elements | 3,929.4 | 1,171.4 | 3.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,522.5 | 1,346.5 | 3.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,063.0 | 315.5 | 3.37× faster |
| operator.left shift | 1,024 elements | 723.5 | 214.7 | 3.37× faster |
| Arguments: index range | 8 × 3, float64 | 2,155.9 | 639.5 | 3.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,319.5 | 983.0 | 3.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,367.0 | 403.5 | 3.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 901.3 | 265.7 | 3.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,399.5 | 1,001.5 | 3.39× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,458.5 | 5,436.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,454.0 | 1,016.0 | 3.40× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,565.9 | 3,399.4 | 3.40× faster |
| Array method: sum | 1,024 elements | 781.2 | 229.3 | 3.41× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,089.5 | 319.6 | 3.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,834.0 | 1,417.5 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,605.5 | 1,345.5 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,228.5 | 1,817.5 | 3.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,621.7 | 3,967.2 | 3.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,515.0 | 1,314.5 | 3.43× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,440.1 | 710.1 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,802.0 | 1,396.0 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,335.5 | 388.0 | 3.44× faster |
| Array method: min | 3 elements | 546.5 | 158.7 | 3.44× faster |
| Array method: any | 3 elements | 1,108.2 | 321.3 | 3.45× faster |
| trace | 1 × 3 | 1,000.7 | 290.0 | 3.45× faster |
| nanmin | 1,024 elements, finite/NaN | 2,911.1 | 842.7 | 3.45× faster |
| isposinf | 1,024 elements | 2,147.0 | 621.5 | 3.45× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,152.5 | 623.0 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,127.5 | 1,773.0 | 3.46× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,090.8 | 315.6 | 3.46× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,147.5 | 332.0 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,825.0 | 1,392.0 | 3.47× faster |
| hstack | 1,024 elements | 1,905.8 | 549.6 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,516.0 | 1,302.0 | 3.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,660.5 | 1,343.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,147.0 | 1,770.0 | 3.47× faster |
| Array method: max | 3 elements | 569.7 | 164.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,492.5 | 3,593.5 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,592.0 | 1,893.5 | 3.48× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,218.1 | 923.7 | 3.48× faster |
| rollaxis | 1 × 3 | 609.6 | 174.8 | 3.49× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,365.0 | 391.0 | 3.49× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,570.5 | 1,309.0 | 3.49× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,445.0 | 413.0 | 3.50× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,231.1 | 917.8 | 3.52× faster |
| rollaxis | 16 × 64 | 612.9 | 174.0 | 3.52× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,455.5 | 413.0 | 3.52× faster |
| logical or | 1,024 elements | 1,627.7 | 461.1 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,672.0 | 5,571.0 | 3.53× faster |
| intp | scalar 1,024 | 289.2 | 81.8 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,748.0 | 3,604.0 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,062.5 | 5,954.5 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,708.5 | 1,328.5 | 3.54× faster |
| Output reuse: round | 512 × 3, float64 | 1,388.8 | 391.8 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,457.0 | 3,228.0 | 3.55× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,080.0 | 304.0 | 3.55× faster |
| int64 | scalar 1,024 | 289.2 | 81.4 | 3.55× faster |
| outer | 1,024 elements | 12,394.3 | 3,487.9 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,967.5 | 1,115.5 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,641.5 | 1,023.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,558.5 | 3,526.0 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,905.5 | 1,096.5 | 3.56× faster |
| intp | scalar 3 | 289.3 | 81.2 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,716.0 | 3,288.0 | 3.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,198.2 | 616.6 | 3.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,951.0 | 5,594.5 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,973.0 | 3,344.0 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,574.0 | 1,277.0 | 3.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,854.2 | 517.6 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,064.5 | 3,365.5 | 3.58× faster |
| sin out | 512 elements | 4,036.3 | 1,124.7 | 3.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,614.0 | 1,285.5 | 3.59× faster |
| Output reuse: less | 8 × 3, float64 | 615.0 | 171.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,811.5 | 3,279.0 | 3.60× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,513.0 | 5,970.5 | 3.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,548.0 | 1,260.0 | 3.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,801.0 | 1,330.0 | 3.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,889.0 | 523.0 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,935.0 | 3,579.5 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.0 | 360.5 | 3.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,947.5 | 538.1 | 3.62× faster |
| Output reuse: less equal | 8 × 3, float64 | 615.4 | 169.9 | 3.62× faster |
| sin | 1,024 elements | 6,808.0 | 1,879.3 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,441.5 | 3,158.0 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,574.5 | 1,262.5 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,536.5 | 1,251.5 | 3.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,502.5 | 1,241.5 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,186.5 | 5,281.0 | 3.63× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,979.0 | 6,041.5 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,647.5 | 1,550.5 | 3.64× faster |
| stack | 3 elements | 1,819.4 | 498.9 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,908.5 | 1,071.0 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,244.2 | 888.3 | 3.65× faster |
| Output reuse: cos | 512 × 3, float64 | 10,693.3 | 2,927.9 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,666.5 | 1,551.5 | 3.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,669.0 | 1,552.0 | 3.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 621.8 | 170.1 | 3.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.0 | 1,251.0 | 3.66× faster |
| Output reuse: equal | 8 × 3, float64 | 620.6 | 169.1 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,597.5 | 1,252.0 | 3.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,757.0 | 7,557.5 | 3.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,387.0 | 377.5 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,970.0 | 3,255.5 | 3.68× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,502.0 | 408.5 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,622.0 | 1,529.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,036.5 | 3,001.5 | 3.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,273.0 | 618.0 | 3.68× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,645.9 | 447.4 | 3.68× faster |
| linspace: endpoint=False | 512 samples | 4,634.5 | 1,259.6 | 3.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.5 | 363.5 | 3.68× faster |
| Output reuse: greater | 8 × 3, float64 | 619.4 | 168.2 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,914.0 | 1,062.5 | 3.68× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,193.4 | 323.5 | 3.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,612.5 | 1,249.5 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,097.0 | 1,379.5 | 3.69× faster |
| cross | 1,024 × 3 | 23,736.6 | 6,417.4 | 3.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,994.0 | 1,349.5 | 3.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,742.9 | 1,011.4 | 3.70× faster |
| Output reuse: greater equal | 8 × 3, float64 | 617.7 | 166.8 | 3.70× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,709.4 | 730.8 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,660.5 | 1,256.5 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,205.7 | 325.0 | 3.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,757.9 | 1,012.2 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,204.0 | 593.5 | 3.71× faster |
| Arguments: fromiter count | 512 Python integers | 10,322.1 | 2,775.4 | 3.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,994.0 | 1,341.0 | 3.72× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,211.5 | 593.5 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,114.5 | 2,978.0 | 3.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,362.5 | 365.0 | 3.73× faster |
| linalg.norm | 1,024 elements | 1,191.4 | 319.1 | 3.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,883.2 | 1,038.5 | 3.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,580.5 | 1,491.0 | 3.74× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,675.9 | 447.7 | 3.74× faster |
| Arguments: searchsorted right | 8 elements | 921.6 | 246.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,566.0 | 1,217.5 | 3.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,679.5 | 3.75× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,467.4 | 1,988.9 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,251.0 | 599.0 | 3.76× faster |
| cos | 1,024 elements | 7,583.5 | 2,017.0 | 3.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,687.0 | 1,507.0 | 3.77× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,566.5 | 679.5 | 3.78× faster |
| Output reuse: positive | 512 × 3, float64 | 1,015.4 | 268.8 | 3.78× faster |
| int64 | scalar 3 | 310.7 | 82.2 | 3.78× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,830.5 | 5,772.0 | 3.78× faster |
| ravel multi index | 3 elements | 991.0 | 261.6 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,085.0 | 1,342.0 | 3.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,478.5 | 1,707.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,758.0 | 1,517.0 | 3.80× faster |
| Array protocol: iter | 1,024 int64 elements | 29,285.2 | 7,691.3 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,266.0 | 3,218.0 | 3.81× faster |
| fromiter | 1,024 elements | 19,666.4 | 5,158.2 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,818.5 | 5,191.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,054.0 | 1,323.5 | 3.82× faster |
| Output reuse: sin | 512 × 3, float64 | 10,321.3 | 2,700.1 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,253.0 | 2,939.5 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,951.0 | 3,121.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,639.5 | 1,471.5 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,130.5 | 3,161.0 | 3.84× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 887.0 | 231.0 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,537.5 | 3,523.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,058.5 | 2,875.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,807.0 | 3,586.0 | 3.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,875.0 | 1,525.5 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,671.5 | 3,549.5 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,127.0 | 1,846.5 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,697.5 | 3,542.5 | 3.87× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,543.5 | 399.0 | 3.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,815.1 | 983.6 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,858.0 | 2,798.5 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,883.0 | 1,258.0 | 3.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,301.5 | 335.0 | 3.89× faster |
| fabs | 1,024 elements | 1,788.0 | 459.4 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,764.0 | 960.5 | 3.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,343.0 | 597.5 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 834.4 | 212.4 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,221.0 | 565.0 | 3.93× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.0 | 349.5 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,305.0 | 585.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,127.5 | 1,047.0 | 3.94× faster |
| Output reuse: tan | 512 × 3, float64 | 11,070.1 | 2,807.8 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,925.5 | 1,247.5 | 3.95× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,246.5 | 821.5 | 3.95× faster |
| linspace: retstep=True | 512 samples | 5,303.8 | 1,340.0 | 3.96× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,172.5 | 548.5 | 3.96× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.5 | 336.0 | 3.97× faster |
| Output reuse: mean | 512 × 3, float64 | 11,603.3 | 2,923.5 | 3.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,079.0 | 1,279.0 | 3.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,228.0 | 1,316.5 | 3.97× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,449.5 | 1,372.0 | 3.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,546.5 | 1,396.0 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 861.7 | 216.5 | 3.98× faster |
| bincount | 1,024 elements | 1,280.9 | 321.7 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 852.7 | 213.7 | 3.99× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,302.0 | 576.5 | 3.99× faster |
| 2D vector addition | indexed row, tuple as right operand | 870.1 | 217.9 | 3.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 907.0 | 227.0 | 4.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,169.9 | 292.3 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 863.9 | 215.8 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,954.5 | 3,235.5 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,313.5 | 327.5 | 4.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,565.0 | 1,883.0 | 4.02× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,421.0 | 602.5 | 4.02× faster |
| clip | 1,024 elements | 2,254.0 | 560.6 | 4.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,124.5 | 1,271.5 | 4.03× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,178.7 | 292.3 | 4.03× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,174.8 | 291.2 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,951.0 | 3,205.5 | 4.04× faster |
| full like | 3 elements | 861.8 | 213.2 | 4.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,748.5 | 4,883.0 | 4.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 876.8 | 216.7 | 4.05× faster |
| amin | 1,024 elements | 1,471.2 | 363.6 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,981.0 | 3,205.5 | 4.05× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 920.0 | 227.0 | 4.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,949.5 | 5,168.5 | 4.05× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,407.0 | 347.0 | 4.05× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,322.5 | 325.5 | 4.06× faster |
| identity | 2 × 2 | 1,451.4 | 357.1 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,904.5 | 2,682.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,215.0 | 1,281.5 | 4.07× faster |
| Output reuse: right shift | 8 × 3, int64 | 700.7 | 172.1 | 4.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,507.8 | 369.7 | 4.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,124.0 | 1,010.5 | 4.08× faster |
| Array protocol: iter | 3 int64 elements | 572.4 | 140.2 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 871.5 | 213.4 | 4.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,033.5 | 987.5 | 4.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,893.7 | 707.8 | 4.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,030.5 | 252.0 | 4.09× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,452.0 | 599.5 | 4.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,009.0 | 1,222.5 | 4.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,387.0 | 582.5 | 4.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,078.0 | 1,239.0 | 4.10× faster |
| expand dims | 3 elements | 1,325.4 | 323.0 | 4.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,569.5 | 1,357.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,070.5 | 3,182.0 | 4.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,256.5 | 549.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,540.5 | 618.0 | 4.11× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 886.3 | 215.6 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 860.9 | 209.2 | 4.12× faster |
| broadcast shapes | 1,024 elements | 1,127.2 | 273.8 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,450.0 | 595.0 | 4.12× faster |
| broadcast shapes | 3 elements | 1,125.0 | 272.8 | 4.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 905.2 | 219.5 | 4.12× faster |
| determinant | 32 × 32 | 9,654.0 | 2,340.7 | 4.12× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,273.0 | 550.5 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,349.5 | 569.0 | 4.13× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,359.0 | 329.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,437.5 | 590.0 | 4.13× faster |
| expand dims | 1,024 elements | 1,334.0 | 322.8 | 4.13× faster |
| full | 3 elements | 692.6 | 167.5 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,437.0 | 589.0 | 4.14× faster |
| 3D vector addition | indexed row, tuple as right operand | 908.3 | 219.5 | 4.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,030.5 | 249.0 | 4.14× faster |
| in-place bitwise and | 1,024 elements | 1,145.5 | 276.5 | 4.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 899.1 | 216.9 | 4.15× faster |
| linalg.det | 32 × 32 | 9,614.9 | 2,319.0 | 4.15× faster |
| tan | 1,024 elements | 8,094.5 | 1,951.1 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,063.5 | 1,220.5 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,363.0 | 569.5 | 4.15× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,360.0 | 568.5 | 4.15× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,581.0 | 2,066.9 | 4.15× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 858.1 | 206.6 | 4.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,670.0 | 642.5 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,786.0 | 910.0 | 4.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,394.5 | 575.0 | 4.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.0 | 253.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,785.0 | 1,627.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,302.0 | 552.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,451.0 | 587.5 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,359.0 | 325.5 | 4.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,177.0 | 521.0 | 4.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,413.5 | 5,359.0 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,365.5 | 565.5 | 4.18× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 935.0 | 223.5 | 4.18× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,502.0 | 598.0 | 4.18× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,318.0 | 315.0 | 4.18× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,480.5 | 592.0 | 4.19× faster |
| positive | 1,024 elements | 821.9 | 196.1 | 4.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,848.5 | 4,973.0 | 4.19× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,597.5 | 619.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,498.0 | 595.0 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,102.0 | 977.0 | 4.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,545.5 | 5,126.0 | 4.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,613.5 | 621.5 | 4.21× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,111.0 | 264.0 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 904.4 | 214.5 | 4.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,396.0 | 567.5 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 894.2 | 211.4 | 4.23× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,470.5 | 584.0 | 4.23× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,378.5 | 561.5 | 4.24× faster |
| amax | 1,024 elements | 1,472.5 | 347.4 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,375.5 | 560.0 | 4.24× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 700.6 | 165.0 | 4.25× faster |
| identity | 32 × 32 | 1,918.6 | 451.8 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,568.0 | 604.5 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,539.0 | 597.5 | 4.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,515.5 | 5,296.0 | 4.25× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,389.0 | 1,971.3 | 4.26× faster |
| 3D vector addition | existing row, tuple as left operand | 718.1 | 168.7 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,540.0 | 596.5 | 4.26× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 698.6 | 163.9 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,547.0 | 597.5 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,404.0 | 563.5 | 4.27× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 886.3 | 207.7 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,369.0 | 555.0 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,340.5 | 314.0 | 4.27× faster |
| meshgrid | two 32-element vectors | 11,492.5 | 2,690.0 | 4.27× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,585.0 | 604.5 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,734.5 | 405.5 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,224.5 | 520.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,489.0 | 1,283.0 | 4.28× faster |
| around | 1,024 elements | 1,375.3 | 321.4 | 4.28× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,469.5 | 577.0 | 4.28× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,335.5 | 311.5 | 4.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.5 | 250.0 | 4.29× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 701.9 | 163.3 | 4.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,484.0 | 577.5 | 4.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,263.0 | 989.0 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,276.0 | 528.0 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,261.0 | 524.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,453.5 | 569.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,420.0 | 561.0 | 4.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 705.0 | 163.4 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,437.0 | 564.5 | 4.32× faster |
| repeat | 3 elements | 843.4 | 195.3 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.5 | 254.5 | 4.32× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,387.4 | 2,172.8 | 4.32× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,432.3 | 2,182.3 | 4.32× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,467.0 | 570.0 | 4.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,609.0 | 4,992.5 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,368.0 | 316.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,526.5 | 583.5 | 4.33× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,726.4 | 398.2 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,257.0 | 520.5 | 4.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,582.5 | 595.5 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,255.0 | 5,131.5 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,057.0 | 243.5 | 4.34× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,406.0 | 554.0 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,523.5 | 5,175.5 | 4.35× faster |
| Array method: any | 1,024 elements | 1,395.3 | 320.3 | 4.36× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,553.5 | 586.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,522.5 | 578.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,403.5 | 1,238.0 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,688.0 | 1,073.5 | 4.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,743.0 | 855.5 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,422.0 | 553.0 | 4.38× faster |
| in-place bitwise or | 1,024 elements | 1,176.5 | 268.5 | 4.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,772.0 | 632.4 | 4.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,198.0 | 500.5 | 4.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 889.8 | 202.6 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,488.5 | 566.0 | 4.40× faster |
| in-place bitwise xor | 1,024 elements | 1,203.0 | 273.5 | 4.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,812.6 | 639.3 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,345.0 | 533.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,519.5 | 1,254.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,274.0 | 1,198.5 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,595.5 | 1,269.5 | 4.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,498.0 | 1,247.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,295.5 | 520.5 | 4.41× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,453.2 | 556.1 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,393.0 | 1,221.0 | 4.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,569.0 | 581.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,540.5 | 1,251.5 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,471.5 | 557.5 | 4.43× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,858.2 | 418.5 | 4.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,158.0 | 935.5 | 4.44× faster |
| integer pow | 1,024 elements, int64 | 2,378.0 | 534.8 | 4.45× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,850.5 | 415.9 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,493.5 | 560.0 | 4.45× faster |
| array split | 1,024 elements | 5,633.8 | 1,263.6 | 4.46× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,019.0 | 228.5 | 4.46× faster |
| Output reuse: std | 512 × 3, float64 | 29,939.0 | 6,691.4 | 4.47× faster |
| interp | 1,024 elements | 7,267.0 | 1,623.0 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,236.0 | 276.0 | 4.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,719.0 | 1,273.5 | 4.49× faster |
| integer power | 1,024 elements, int64 | 2,379.5 | 529.4 | 4.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,710.5 | 1,048.0 | 4.49× faster |
| round | 1,024 elements | 1,259.5 | 279.7 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,556.0 | 567.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,415.5 | 1,202.0 | 4.51× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,346.0 | 520.0 | 4.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,090.0 | 2,679.6 | 4.51× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,627.0 | 1,024.0 | 4.52× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,427.0 | 537.0 | 4.52× faster |
| broadcast to | 3 elements | 2,074.0 | 457.5 | 4.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,826.5 | 844.0 | 4.53× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,448.5 | 539.5 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,252.0 | 496.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,340.0 | 515.0 | 4.54× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,818.4 | 838.8 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,589.5 | 567.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,473.0 | 541.0 | 4.57× faster |
| integer operator.power | 1,024 elements, int64 | 2,404.9 | 525.1 | 4.58× faster |
| broadcast to | 1,024 elements | 2,096.8 | 457.8 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,385.0 | 1,394.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,472.0 | 539.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,435.0 | 1,185.5 | 4.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,882.0 | 846.5 | 4.59× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,616.5 | 570.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,535.5 | 1,206.5 | 4.59× faster |
| ravel multi index | 1,024 elements | 5,826.9 | 1,268.6 | 4.59× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,033.5 | 225.0 | 4.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,446.7 | 749.8 | 4.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,898.0 | 1,282.0 | 4.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,424.7 | 526.9 | 4.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,263.5 | 274.5 | 4.60× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,733.8 | 6,459.6 | 4.60× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,005.1 | 869.8 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,559.0 | 555.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,341.5 | 507.5 | 4.61× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,460.0 | 532.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,424.5 | 524.5 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,121.0 | 242.5 | 4.62× faster |
| split | 1,024 elements | 6,157.2 | 1,331.2 | 4.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,565.7 | 770.9 | 4.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,721.7 | 588.2 | 4.63× faster |
| nonzero | 1,024 elements | 2,915.3 | 629.3 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,918.5 | 1,277.5 | 4.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,933.5 | 849.0 | 4.63× faster |
| Arguments: std correction | 512 × 3, float64 | 29,854.8 | 6,437.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,518.5 | 543.0 | 4.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,166.5 | 4,346.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,629.0 | 566.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,642.0 | 569.0 | 4.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,383.7 | 728.1 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,101.5 | 237.0 | 4.65× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,443.5 | 525.5 | 4.65× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,481.0 | 533.5 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,626.5 | 1,208.5 | 4.66× faster |
| vecdot | 3 elements | 716.3 | 153.8 | 4.66× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,334.5 | 286.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,563.5 | 1,194.0 | 4.66× faster |
| 2D vector addition | existing row, tuple as left operand | 683.7 | 146.7 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,130.5 | 242.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,596.0 | 556.5 | 4.66× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,275.3 | 6,488.1 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,599.0 | 1,199.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,505.5 | 536.5 | 4.67× faster |
| flatnonzero | 1,024 elements | 3,418.7 | 731.6 | 4.67× faster |
| Output reuse: var | 512 × 3, float64 | 28,932.3 | 6,184.2 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,307.5 | 4,340.5 | 4.68× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,333.5 | 497.5 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,517.5 | 536.0 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,145.0 | 243.5 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,127.0 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,105.5 | 235.0 | 4.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,002.0 | 4,464.0 | 4.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,074.5 | 4,479.0 | 4.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,341.0 | 921.5 | 4.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 686.7 | 145.5 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,471.5 | 523.5 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,375.0 | 503.0 | 4.72× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 833.5 | 176.5 | 4.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,383.0 | 292.5 | 4.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,487.0 | 525.0 | 4.74× faster |
| 2D vector subtraction | existing row, tuple as left operand | 681.7 | 143.8 | 4.74× faster |
| where | 3 elements | 815.1 | 171.8 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 680.7 | 143.4 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,152.5 | 5,504.5 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,243.0 | 5,517.5 | 4.76× faster |
| 2D vector addition | existing row, tuple as right operand | 703.9 | 147.9 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,437.0 | 512.0 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,516.5 | 528.5 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,119.0 | 235.0 | 4.76× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,555.5 | 536.5 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,590.5 | 543.5 | 4.77× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,144.4 | 1,078.6 | 4.77× faster |
| matmul | 3 elements | 777.6 | 163.0 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,444.0 | 512.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,685.0 | 976.5 | 4.80× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,121.5 | 2,108.2 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,615.0 | 544.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,416.5 | 1,127.5 | 4.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,357.0 | 4,443.5 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,071.5 | 1,055.0 | 4.81× faster |
| repeat | 1,024 elements | 2,844.8 | 591.4 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,487.0 | 517.0 | 4.81× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,136.5 | 1,065.4 | 4.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,316.0 | 4,417.0 | 4.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,418.5 | 293.5 | 4.83× faster |
| Arguments: var correction | 512 × 3, float64 | 28,854.2 | 5,964.6 | 4.84× faster |
| count nonzero | 1,024 elements | 786.1 | 162.4 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,277.5 | 1,089.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,453.5 | 506.0 | 4.85× faster |
| interp.unordered | 1,024 elements | 61,294.2 | 12,618.4 | 4.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,837.0 | 1,200.5 | 4.86× faster |
| array split | 3 elements | 4,971.2 | 1,021.4 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,516.0 | 1,132.5 | 4.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,135.0 | 4,543.0 | 4.87× faster |
| unique: return index | 512 elements | 14,608.3 | 2,997.3 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,429.5 | 497.5 | 4.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,535.0 | 928.0 | 4.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,970.0 | 1,017.0 | 4.89× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,326.5 | 475.5 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,440.5 | 498.5 | 4.90× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,312.0 | 5,981.4 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,146.0 | 233.5 | 4.91× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,895.9 | 5,887.2 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,235.5 | 455.0 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,199.5 | 1,057.0 | 4.92× faster |
| outer | 3 elements | 1,706.5 | 346.7 | 4.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 717.4 | 145.7 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as left operand | 713.2 | 144.8 | 4.93× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,983.0 | 1,009.5 | 4.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,265.0 | 4,510.5 | 4.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,264.0 | 863.0 | 4.94× faster |
| 3D vector addition | existing row, tuple as right operand | 737.3 | 148.8 | 4.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,434.0 | 491.0 | 4.96× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,544.0 | 512.5 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,389.5 | 1,085.5 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,142.5 | 230.0 | 4.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 704.6 | 141.8 | 4.97× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,305.5 | 463.5 | 4.97× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,592.5 | 520.0 | 4.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,083.0 | 2,624.0 | 4.99× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 720.2 | 144.4 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,407.5 | 1,283.0 | 4.99× faster |
| Array method: sum | 3 elements | 524.0 | 104.9 | 5.00× faster |
| split | 3 elements | 5,541.7 | 1,109.2 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,564.0 | 513.0 | 5.00× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,154.4 | 430.5 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,224.0 | 244.5 | 5.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,054.7 | 410.1 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,749.5 | 1,146.0 | 5.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,066.0 | 5,388.5 | 5.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,469.9 | 3,674.1 | 5.03× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,605.5 | 517.0 | 5.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 699.2 | 138.6 | 5.04× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 687.5 | 136.2 | 5.05× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,455.0 | 5,420.0 | 5.07× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,954.3 | 779.2 | 5.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,561.6 | 701.6 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,421.5 | 477.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,445.5 | 481.5 | 5.08× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,227.8 | 241.5 | 5.08× faster |
| 3D vector subtraction | existing row, tuple as right operand | 710.9 | 139.7 | 5.09× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,342.0 | 459.5 | 5.10× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,625.6 | 513.8 | 5.11× faster |
| Output reuse: stack | 512 × 3, float64 | 7,344.6 | 1,437.0 | 5.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,411.5 | 470.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,449.5 | 476.5 | 5.14× faster |
| prod | 1,024 elements | 2,361.4 | 459.3 | 5.14× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,247.0 | 242.0 | 5.15× faster |
| array | 1,024 elements | 30,213.2 | 5,860.5 | 5.16× faster |
| Array protocol: repr | 1,024 int64 elements | 30,135.1 | 5,844.6 | 5.16× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,540.5 | 492.5 | 5.16× faster |
| meshgrid | two 3-element vectors | 10,553.3 | 2,045.6 | 5.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 739.7 | 143.2 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,992.0 | 1,160.0 | 5.17× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 722.1 | 139.6 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,410.5 | 466.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,323.0 | 447.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,467.5 | 473.5 | 5.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,339.0 | 448.5 | 5.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,409.0 | 459.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,567.0 | 489.0 | 5.25× faster |
| zeros like: dtype=bool | 8 elements | 1,066.3 | 203.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,440.5 | 463.0 | 5.27× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,396.5 | 454.5 | 5.27× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,411.5 | 455.5 | 5.29× faster |
| integer operator.matmul | 3 elements, int64 | 738.4 | 139.3 | 5.30× faster |
| arctan2 | 1,024 elements | 16,638.9 | 3,137.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,764.0 | 898.0 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,845.0 | 1,100.5 | 5.31× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,529.0 | 475.0 | 5.32× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,556.0 | 480.0 | 5.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,773.5 | 893.5 | 5.34× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,333.0 | 436.5 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,440.5 | 456.5 | 5.35× faster |
| Array method: mean | 1,024 elements | 2,348.5 | 438.6 | 5.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,331.5 | 434.5 | 5.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,386.5 | 444.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,958.0 | 921.5 | 5.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,620.0 | 486.0 | 5.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,535.5 | 469.0 | 5.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,684.5 | 866.5 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,362.0 | 805.0 | 5.42× faster |
| in-place bitwise xor | 3 elements | 844.5 | 155.5 | 5.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,351.0 | 432.5 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,040.5 | 927.0 | 5.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,339.0 | 7,602.0 | 5.44× faster |
| around | 3 elements | 949.4 | 174.3 | 5.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,815.0 | 882.5 | 5.46× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,562.0 | 469.5 | 5.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,768.0 | 873.5 | 5.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,822.5 | 881.5 | 5.47× faster |
| sinh | 1,024 elements | 13,897.0 | 2,537.8 | 5.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,406.0 | 803.5 | 5.48× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,326.4 | 1,695.1 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 1,055.2 | 191.3 | 5.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,187.8 | 574.0 | 5.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,694.6 | 1,565.0 | 5.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,285.0 | 409.5 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,920.5 | 878.5 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 1,070.0 | 191.0 | 5.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,605.0 | 999.8 | 5.61× faster |
| argsort | 3 elements, non-monotonic | 1,133.9 | 202.1 | 5.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,762.5 | 845.5 | 5.63× faster |
| Arguments: interp period | 8 elements | 9,395.4 | 1,665.1 | 5.64× faster |
| searchsorted | 3 elements | 919.8 | 162.6 | 5.66× faster |
| zeros like: dtype=bool | 512 elements | 1,129.1 | 199.3 | 5.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,808.5 | 7,182.5 | 5.68× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,270.5 | 397.0 | 5.72× faster |
| interp.periodic | 3 elements | 8,656.8 | 1,513.3 | 5.72× faster |
| zeros like: dtype=int | 512 elements | 1,279.7 | 223.6 | 5.72× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,851.5 | 496.4 | 5.74× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,881.5 | 1,194.0 | 5.76× faster |
| zeros like: dtype=float | 512 elements | 1,265.7 | 219.4 | 5.77× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,907.0 | 676.5 | 5.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,399.5 | 1,106.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,354.0 | 405.5 | 5.81× faster |
| Array method: all | 3 elements | 1,004.9 | 172.8 | 5.82× faster |
| in-place right shift | 3 elements | 905.0 | 155.5 | 5.82× faster |
| Output reuse: round | 8 × 3, float64 | 939.2 | 161.2 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,738.0 | 812.0 | 5.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,890.0 | 1,179.5 | 5.84× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,298.0 | 1,074.0 | 5.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,830.0 | 1,163.0 | 5.87× faster |
| in-place bitwise and | 3 elements | 864.5 | 147.0 | 5.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,080.2 | 3,576.3 | 5.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,924.6 | 829.4 | 5.94× faster |
| isclose | 1,024 elements | 16,720.1 | 2,807.5 | 5.96× faster |
| in-place left shift | 3 elements | 871.0 | 146.0 | 5.97× faster |
| argmax | 3 elements | 897.6 | 150.1 | 5.98× faster |
| Output reuse: take | 512 × 3, float64 | 3,523.9 | 589.0 | 5.98× faster |
| argmin | 3 elements | 901.0 | 150.2 | 6.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,606.7 | 430.8 | 6.05× faster |
| hstack | 3 elements | 1,169.8 | 192.9 | 6.06× faster |
| in-place bitwise or | 3 elements | 879.5 | 145.0 | 6.07× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,638.2 | 431.8 | 6.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,877.0 | 796.5 | 6.12× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,136.3 | 347.8 | 6.14× faster |
| in-place mod | 3 elements | 879.5 | 143.0 | 6.15× faster |
| inner | 3 elements | 728.7 | 117.8 | 6.19× faster |
| operator.matmul | 3 elements | 783.2 | 126.5 | 6.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,675.8 | 753.9 | 6.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,540.2 | 407.3 | 6.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,097.6 | 814.9 | 6.26× faster |
| Array method: mean | 3 elements | 1,938.3 | 309.0 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 7,982.5 | 1,272.5 | 6.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,354.0 | 693.0 | 6.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,005.0 | 1,109.5 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,482.0 | 1,341.5 | 6.32× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,450.5 | 387.5 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,498.0 | 1,336.5 | 6.36× faster |
| 2D vector cross product | pre-existing rows | 451.3 | 70.9 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,445.5 | 1,325.0 | 6.37× faster |
| ones like | 3 elements | 1,035.6 | 161.9 | 6.40× faster |
| sum | 1,024 elements | 1,527.1 | 238.7 | 6.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,183.8 | 651.8 | 6.42× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,420.0 | 10,492.7 | 6.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,334.5 | 362.0 | 6.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,958.5 | 613.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,771.0 | 1,355.5 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,393.5 | 1,295.5 | 6.48× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,242.1 | 10,491.0 | 6.50× faster |
| ptp | 3 elements | 1,975.6 | 303.2 | 6.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,806.5 | 584.0 | 6.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,731.0 | 1,339.5 | 6.52× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,218.7 | 952.4 | 6.53× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,576.9 | 1,926.0 | 6.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,236.5 | 340.0 | 6.58× faster |
| mod | 1,024 elements | 8,275.4 | 1,255.5 | 6.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,717.5 | 563.5 | 6.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,918.0 | 1,045.5 | 6.62× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,822.7 | 274.9 | 6.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,370.5 | 1,256.5 | 6.66× faster |
| tile | 1,024 elements | 2,952.3 | 439.8 | 6.71× faster |
| zeros like | 1,024 elements | 1,198.2 | 177.3 | 6.76× faster |
| Output reuse: all | 512 × 3, float64 | 8,346.3 | 1,232.0 | 6.77× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,808.7 | 5,428.2 | 6.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,280.2 | 1,363.5 | 6.81× faster |
| round | 3 elements | 906.6 | 133.1 | 6.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,724.0 | 1,701.5 | 6.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,859.8 | 269.9 | 6.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,773.0 | 1,123.5 | 6.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,449.0 | 349.5 | 7.01× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,759.0 | 1,106.0 | 7.02× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,253.6 | 605.9 | 7.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,091.0 | 1,149.5 | 7.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,639.1 | 8,728.5 | 7.06× faster |
| linspace | 1,024 elements | 5,345.6 | 754.5 | 7.08× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,943.6 | 3,794.3 | 7.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,880.0 | 404.5 | 7.12× faster |
| remainder | 1,024 elements | 8,419.1 | 1,179.8 | 7.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,553.0 | 357.0 | 7.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,702.0 | 2,471.0 | 7.16× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,769.7 | 245.3 | 7.21× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,325.6 | 597.8 | 7.24× faster |
| cumsum | 3 elements | 1,327.6 | 183.3 | 7.24× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,525.6 | 210.3 | 7.25× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,234.9 | 583.2 | 7.26× faster |
| random.uniform | 3 elements | 1,637.6 | 224.8 | 7.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,502.9 | 8,578.3 | 7.29× faster |
| indices | 2 × 2 | 2,293.3 | 313.2 | 7.32× faster |
| ones | 3 elements | 800.1 | 109.1 | 7.33× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,592.5 | 217.1 | 7.34× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,351.0 | 320.5 | 7.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,418.5 | 327.5 | 7.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,436.0 | 329.5 | 7.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,118.5 | 421.5 | 7.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,923.0 | 394.5 | 7.41× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,908.5 | 2,674.1 | 7.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,314.5 | 310.5 | 7.45× faster |
| var | 1,024 elements | 10,197.0 | 1,367.5 | 7.46× faster |
| Output reuse: all | 8 × 3, float64 | 1,813.8 | 242.8 | 7.47× faster |
| Output reuse: prod | 8 × 3, float64 | 1,787.5 | 239.0 | 7.48× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,489.5 | 332.5 | 7.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,545.0 | 339.0 | 7.51× faster |
| std | 1,024 elements | 10,700.7 | 1,425.2 | 7.51× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,622.8 | 214.5 | 7.57× faster |
| clip | 3 elements | 1,696.5 | 223.5 | 7.59× faster |
| Output reuse: take | 8 × 3, float64 | 1,512.2 | 199.2 | 7.59× faster |
| Output reuse: amin | 8 × 3, float64 | 2,022.9 | 265.6 | 7.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,323.5 | 302.5 | 7.68× faster |
| Output reuse: amin | 512 × 3, float64 | 18,810.0 | 2,445.7 | 7.69× faster |
| Output reuse: amax | 8 × 3, float64 | 2,021.9 | 262.1 | 7.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,362.0 | 306.0 | 7.72× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,933.9 | 2,574.4 | 7.74× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,476.0 | 318.5 | 7.77× faster |
| isneginf | 3 elements | 1,223.0 | 157.3 | 7.77× faster |
| diagflat | 32 elements | 4,170.4 | 532.1 | 7.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,615.0 | 1,985.5 | 7.86× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,589.6 | 456.4 | 7.87× faster |
| dot | 3 elements | 533.7 | 67.7 | 7.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,820.1 | 610.8 | 7.89× faster |
| zeros like | 3 elements | 925.2 | 116.8 | 7.92× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,885.8 | 4,001.5 | 7.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,611.5 | 2,707.0 | 7.98× faster |
| Output reuse: any | 8 × 3, float64 | 1,856.4 | 232.2 | 7.99× faster |
| 3D vector dot product | pre-existing rows | 551.5 | 68.4 | 8.06× faster |
| 2D vector dot product | pre-existing rows | 546.1 | 67.7 | 8.07× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,123.3 | 2,486.7 | 8.09× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,257.0 | 278.5 | 8.10× faster |
| Arguments: unique options | 512 elements | 31,620.1 | 3,890.8 | 8.13× faster |
| nansum | 1,024 elements, finite/NaN | 7,136.6 | 873.2 | 8.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,315.5 | 1,866.5 | 8.21× faster |
| prod | 3 elements | 1,250.2 | 152.3 | 8.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 277.5 | 8.26× faster |
| operator.divmod | 1,024 elements | 10,050.6 | 1,199.5 | 8.38× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,605.7 | 191.4 | 8.39× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,419.5 | 3,266.5 | 8.39× faster |
| Output reuse: amax | 512 × 3, float64 | 18,811.6 | 2,236.2 | 8.41× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,242.2 | 147.6 | 8.42× faster |
| unique: return index | 8 elements | 4,852.7 | 576.2 | 8.42× faster |
| integer divmod | 1,024 elements, int64 | 10,124.9 | 1,196.8 | 8.46× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,502.1 | 177.5 | 8.46× faster |
| diagflat | 3 elements | 3,695.7 | 433.6 | 8.52× faster |
| any | 3 elements | 1,797.1 | 210.1 | 8.55× faster |
| linspace: dtype=int64 | 8 samples | 5,659.5 | 649.5 | 8.71× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,668.0 | 191.1 | 8.73× faster |
| cumprod | 3 elements | 1,261.9 | 144.1 | 8.76× faster |
| mean | 1,024 elements | 2,696.7 | 307.4 | 8.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,842.1 | 2,943.3 | 8.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,506.0 | 285.0 | 8.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,945.5 | 562.0 | 8.80× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,867.1 | 553.0 | 8.80× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,898.6 | 541.5 | 9.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,638.0 | 621.1 | 9.08× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,800.5 | 3,282.5 | 9.08× faster |
| 3D vector squared length | pre-existing rows | 595.7 | 65.1 | 9.15× faster |
| 2D vector squared length | pre-existing rows | 594.3 | 64.8 | 9.17× faster |
| determinant | 3 × 3 | 2,390.9 | 259.4 | 9.22× faster |
| squared length | 3 elements | 593.7 | 64.3 | 9.23× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,825.6 | 197.0 | 9.27× faster |
| linalg.det | 3 × 3 | 2,410.5 | 259.5 | 9.29× faster |
| linspace: dtype=float64 | 8 samples | 4,877.4 | 522.7 | 9.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,278.5 | 3,001.5 | 9.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,082.2 | 2,237.0 | 9.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,415.9 | 2,142.7 | 9.53× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,817.0 | 2,174.4 | 9.57× faster |
| Output reuse: prod | 512 × 3, float64 | 8,551.6 | 892.9 | 9.58× faster |
| linspace: dtype=bool | 8 samples | 5,348.7 | 555.5 | 9.63× faster |
| isposinf | 3 elements | 1,506.3 | 154.2 | 9.77× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,750.1 | 178.9 | 9.78× faster |
| any | 1,024 elements | 2,147.7 | 210.3 | 10.21× faster |
| linspace: endpoint=False | 8 samples | 4,012.3 | 389.5 | 10.30× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,169.8 | 205.7 | 10.55× faster |
| allclose | 1,024 elements | 19,044.9 | 1,803.0 | 10.56× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,589.6 | 150.1 | 10.59× faster |
| linspace: retstep=True | 8 samples | 4,577.1 | 417.5 | 10.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,977.3 | 271.2 | 10.98× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,868.6 | 351.8 | 11.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,412.7 | 581.0 | 11.04× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,933.0 | 352.9 | 11.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,312.0 | 1,367.5 | 11.20× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,024.4 | 269.9 | 11.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,392.0 | 1,360.5 | 11.31× faster |
| sum | 3 elements | 1,307.5 | 114.7 | 11.40× faster |
| argwhere | 3 elements | 1,881.0 | 163.2 | 11.53× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,996.4 | 259.5 | 11.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,602.5 | 1,088.0 | 11.58× faster |
| amax | 3 elements | 1,269.5 | 109.1 | 11.64× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,572.3 | 1,508.5 | 11.65× faster |
| amin | 3 elements | 1,280.3 | 109.2 | 11.72× faster |
| nansum | 3 elements, finite/NaN | 3,469.9 | 295.9 | 11.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,537.0 | 1,051.0 | 11.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,581.5 | 1,043.0 | 12.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,312.5 | 1,001.5 | 12.29× faster |
| mean | 3 elements | 2,237.6 | 182.0 | 12.29× faster |
| roll | 1,024 elements | 6,338.1 | 515.2 | 12.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,831.0 | 2,164.5 | 12.40× faster |
| tile | 3 elements | 2,383.3 | 191.8 | 12.43× faster |
| integer mod | 1,024 elements, int64 | 8,482.4 | 681.3 | 12.45× faster |
| integer remainder | 1,024 elements, int64 | 8,474.3 | 679.7 | 12.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,642.5 | 2,290.5 | 12.50× faster |
| 3D vector length (norm) | pre-existing rows | 1,041.4 | 82.1 | 12.68× faster |
| linalg.norm | 3 elements | 1,044.4 | 82.0 | 12.74× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,560.6 | 4,752.5 | 12.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,424.4 | 661.0 | 12.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,813.5 | 1,083.5 | 12.75× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,644.1 | 4,720.7 | 12.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,331.0 | 1,037.5 | 12.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,933.0 | 377.5 | 13.07× faster |
| unique: axis=0, return counts | 512 × 2 | 195,191.0 | 14,919.5 | 13.08× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,991.6 | 1,221.0 | 13.10× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,084.5 | 4,807.2 | 13.12× faster |
| integer floor divide | 1,024 elements, int64 | 8,401.4 | 639.2 | 13.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,501.9 | 4,677.4 | 13.15× faster |
| 2D vector length (norm) | pre-existing rows | 1,067.6 | 81.1 | 13.16× faster |
| Output reuse: any | 512 × 3, float64 | 7,456.0 | 561.8 | 13.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,419.0 | 1,008.5 | 13.31× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,316.2 | 4,744.5 | 13.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,765.0 | 4,760.3 | 13.40× faster |
| distance | 3 elements | 1,536.8 | 114.6 | 13.41× faster |
| 3D vector distance | pre-existing rows | 1,552.2 | 115.4 | 13.45× faster |
| operator.floordiv | 1,024 elements | 8,306.2 | 616.8 | 13.47× faster |
| 2D vector distance | pre-existing rows | 1,543.8 | 114.4 | 13.49× faster |
| random.seed | seed value | 1,371.0 | 101.5 | 13.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,625.5 | 1,000.5 | 13.62× faster |
| 3D vector squared distance | pre-existing rows | 999.1 | 73.3 | 13.63× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,300.5 | 4,687.8 | 13.72× faster |
| squared distance | 3 elements | 995.3 | 72.5 | 13.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,066.5 | 4,591.3 | 13.74× faster |
| 2D vector squared distance | pre-existing rows | 999.8 | 72.2 | 13.85× faster |
| unique: axis=0, return index | 512 × 2 | 206,012.7 | 14,874.4 | 13.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,016.0 | 1,078.0 | 13.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,910.9 | 4,541.7 | 14.07× faster |
| all | 3 elements | 1,726.4 | 122.4 | 14.10× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,947.9 | 1,623.9 | 14.13× faster |
| Output reuse: mean | 8 × 3, float64 | 3,898.0 | 275.6 | 14.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,310.0 | 1,079.5 | 14.18× faster |
| random.randint | 3 elements | 3,941.4 | 277.5 | 14.20× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,531.4 | 878.6 | 14.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,724.0 | 328.0 | 14.40× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,905.4 | 200.6 | 14.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,475.7 | 170.0 | 14.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 275,203.9 | 18,738.3 | 14.69× faster |
| unravel index | 1,024 elements | 15,405.8 | 1,047.3 | 14.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,801.5 | 799.5 | 14.76× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,432.5 | 4,594.9 | 14.89× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,681.0 | 15,250.1 | 14.93× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,815.5 | 1,920.0 | 15.01× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,729.0 | 1,904.5 | 15.08× faster |
| normalize | 3 elements | 1,774.4 | 117.0 | 15.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,804.5 | 778.0 | 15.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,065.7 | 4,550.7 | 15.18× faster |
| roll | 3 elements | 5,672.2 | 368.5 | 15.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,768.0 | 762.5 | 15.43× faster |
| 3D vector normalization | pre-existing rows | 1,844.1 | 117.2 | 15.73× faster |
| 2D vector normalization | pre-existing rows | 1,827.8 | 115.9 | 15.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,826.0 | 242.0 | 15.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,824.0 | 744.5 | 15.88× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,304.6 | 4,635.0 | 16.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,126.0 | 256.5 | 16.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,907.0 | 240.0 | 16.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,768.0 | 781.5 | 16.34× faster |
| Output reuse: var | 8 × 3, float64 | 9,697.1 | 591.8 | 16.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,194.4 | 192.4 | 16.60× faster |
| linspace | 3 elements | 4,239.7 | 252.1 | 16.82× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,386.5 | 3,644.9 | 16.84× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,045.0 | 3,607.0 | 16.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,713.5 | 749.0 | 16.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,200.5 | 777.5 | 16.98× faster |
| unique | 1,024 elements | 10,076.8 | 589.3 | 17.10× faster |
| Output reuse: std | 8 × 3, float64 | 10,132.5 | 587.6 | 17.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,980.5 | 731.0 | 17.76× faster |
| Arguments: unique equal nan | 8 elements | 8,284.4 | 466.5 | 17.76× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,548.6 | 3,517.1 | 17.78× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,661.7 | 262.1 | 17.79× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,558.5 | 813.0 | 17.91× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,619.3 | 3,493.8 | 17.92× faster |
| unique: return counts | 8 elements | 8,889.1 | 493.2 | 18.02× faster |
| nanmin | 3 elements, finite/NaN | 2,491.7 | 135.5 | 18.39× faster |
| nanmax | 3 elements, finite/NaN | 2,485.8 | 133.4 | 18.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,628.0 | 559.5 | 19.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,158.8 | 503.1 | 20.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,917.5 | 535.0 | 20.41× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,347.5 | 1,177.5 | 20.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,827.9 | 2,802.7 | 20.99× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,952.5 | 1,184.0 | 21.07× faster |
| Arguments: var correction | 8 × 3, float64 | 9,880.9 | 462.5 | 21.36× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,836.6 | 834.4 | 21.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,508.0 | 534.0 | 21.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,688.2 | 488.8 | 21.87× faster |
| Array protocol: contains | 3 int64 elements | 1,454.8 | 66.5 | 21.88× faster |
| in-place mod | 1,024 elements | 9,011.5 | 401.0 | 22.47× faster |
| Arguments: unique options | 8 elements | 17,580.8 | 776.7 | 22.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,363.0 | 501.0 | 22.68× faster |
| Arguments: std correction | 8 × 3, float64 | 10,335.0 | 437.8 | 23.61× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,951.7 | 416.3 | 23.91× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,552.7 | 425.9 | 24.78× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,618.0 | 507.0 | 24.89× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,146.0 | 543.0 | 26.05× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,187.5 | 505.0 | 26.11× faster |
| unique | 3 elements | 7,129.0 | 270.9 | 26.32× faster |
| isclose | 3 elements | 13,315.3 | 500.7 | 26.59× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,228.5 | 525.5 | 27.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,594.9 | 1,996.9 | 29.34× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,666.1 | 1,990.7 | 29.47× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,283.7 | 1,953.5 | 30.35× faster |
| allclose | 3 elements | 15,037.4 | 350.8 | 42.87× faster |
| std | 3 elements | 9,131.2 | 204.1 | 44.74× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,717.1 | 908.3 | 45.93× faster |
| unique: axis=0, return index | 8 × 2 | 32,429.0 | 662.4 | 48.96× faster |
| var | 3 elements | 8,576.4 | 154.2 | 55.62× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,877.3 | 897.7 | 56.68× faster |
| unique: axis=0, return counts | 8 × 2 | 38,686.4 | 678.5 | 57.02× faster |
| cross | 3 elements | 14,466.8 | 125.9 | 114.91× faster |
| 3D vector cross product | pre-existing rows | 14,753.4 | 126.2 | 116.90× faster |
| Array protocol: repr | 3 int64 elements | 19,170.1 | 100.2 | 191.32× faster |
| coplanar | 4 points | 20,144.8 | 67.4 | 298.88× faster |
| coplanar | 1,024 points | 1,096,410.9 | 1,703.8 | 643.51× faster |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental cases use medians of five 200-call timeit batches;
shape cases reorder or remove axes; sorts use non-monotonic input.
2D layout, reduction, masked-output, reflected-operator, assignment,
and CAD-style cases use 20 single-call benchmark rounds. The 2D
finite-domain sqrt cases instead use 20 rounds of 1,000 calls. Assignment
New option cases use 20 rounds of 10 calls, with inputs and output buffers
prepared outside timing; labels identify the options being exercised.
Protocol pickle rows time dumps; unpickle rows time loads of a prepared payload.
Argument cases use sizes 8 and 512 and 20 rounds of 10 calls; fixture
preparation is outside timing. fromiter includes a fresh iterator per call.
destination copies are prepared outside timing; some operations include
view creation. Short operations can be sensitive to timer resolution.
The added integer operator and function cases are marked `int64`; the original
`add`, `subtract`, and `multiply` cases use float64 inputs. Existing
bitwise, shift, `operator.floordiv`, and `operator.divmod` cases use int64.
`fromiter` includes iterator creation. Random streams differ between libraries.
`tolistoftuples` compares with `struct.iter_unpack` directly on NumPy's
contiguous buffer, using three float64 or int64 values per row.
`nvarray` construction is compared with NumPy `zeros`. The tested `empty` arrays
are uninitialized in both libraries. The NumPy coplanarity expression
and nvarray use an absolute tolerance of `1e-12`.
Tests use ordinary nonzero inputs; edge-case behavior can differ. Timings
include benchmark invocation overhead and vary between runs.
