# nvarray full benchmark (x86_64, linux)

**2026-12-16 09:04 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.22× faster** · Average nvarray vs NumPy: **5.17× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.9 | 50.7 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 82.9 | 87.7 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.9 | 87.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.0 | 87.8 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.1 | 87.9 | 1.05× slower |
| divmod | 1,024 elements | 10,089.5 | 10,052.2 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,067.7 | 24,790.2 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 48.0 | 47.0 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,401.7 | 66,898.5 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,679.2 | 21,514.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,780.7 | 59,552.1 | 1.05× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.9 | 129.8 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,787.8 | 12,862.4 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 214.0 | 196.8 | 1.09× faster |
| Array method: tolist | 3 elements | 124.9 | 114.2 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,741.3 | 2,488.1 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 141.4 | 126.0 | 1.12× faster |
| Array method: transpose | 3 elements | 234.2 | 207.3 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.8 | 121.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.8 | 119.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 141.0 | 122.7 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 287.9 | 247.6 | 1.16× faster |
| Array method: transpose | 1,024 elements | 237.9 | 203.7 | 1.17× faster |
| Array method: reshape | 1,024 elements | 207.0 | 177.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 179.5 | 149.2 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.0 | 88.8 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,582.0 | 1,266.5 | 1.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 401.5 | 317.7 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,156.7 | 2,488.7 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,855.5 | 50,575.8 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,480.9 | 9,724.8 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,164.3 | 45,183.6 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,439.7 | 9,602.1 | 1.30× faster |
| square | 3 elements | 373.8 | 285.2 | 1.31× faster |
| Array method: reshape | 3 elements | 207.7 | 157.5 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 386.8 | 292.7 | 1.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 387.8 | 289.9 | 1.34× faster |
| Arguments: bincount weights | 512 elements | 1,010.9 | 751.3 | 1.35× faster |
| Output reuse: floor | 512 × 3, float64 | 762.9 | 564.8 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.0 | 116.9 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.5 | 117.0 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 771.9 | 564.0 | 1.37× faster |
| Array method: ravel | 1,024 elements | 138.2 | 100.4 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.3 | 1,074.5 | 1.38× faster |
| sqrt | 1,024 elements | 1,182.4 | 858.0 | 1.38× faster |
| Array method: ravel | 3 elements | 137.9 | 99.4 | 1.39× faster |
| Array method: all | 1,024 elements | 1,284.5 | 924.7 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,607.5 | 1,152.0 | 1.40× faster |
| Output reuse: cos | 8 × 3, float64 | 524.3 | 365.5 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,405.5 | 976.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 961.5 | 666.5 | 1.44× faster |
| float64 | scalar 3 | 134.2 | 92.8 | 1.45× faster |
| isfinite | 1,024 elements | 600.8 | 414.4 | 1.45× faster |
| float64 | scalar 1,024 | 135.3 | 93.3 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 534.6 | 368.2 | 1.45× faster |
| Output reuse: multiply | 512 × 3, float64 | 976.8 | 669.1 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 734.8 | 502.4 | 1.46× faster |
| ceil | 1,024 elements | 619.2 | 421.0 | 1.47× faster |
| integer divide | 1,024 elements, int64 | 2,395.8 | 1,625.7 | 1.47× faster |
| sqrt out | 512 elements | 774.8 | 522.4 | 1.48× faster |
| integer true divide | 1,024 elements, int64 | 2,368.9 | 1,593.2 | 1.49× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,090.5 | 731.5 | 1.49× faster |
| Output reuse: tan | 8 × 3, float64 | 546.2 | 366.2 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,332.4 | 887.5 | 1.50× faster |
| floor | 1,024 elements | 630.4 | 418.7 | 1.51× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,275.5 | 844.5 | 1.51× faster |
| divide | 1,024 elements | 970.8 | 640.0 | 1.52× faster |
| iterable | 3 elements | 127.1 | 83.7 | 1.52× faster |
| integer negative | 1,024 elements, int64 | 592.1 | 389.9 | 1.52× faster |
| indices | 32 × 32 | 3,094.5 | 2,036.0 | 1.52× faster |
| subtract | 1,024 elements | 804.0 | 526.3 | 1.53× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,154.4 | 1,408.2 | 1.53× faster |
| iterable | 1,024 elements | 128.4 | 83.9 | 1.53× faster |
| Output reuse: floor divide | 8 × 3, float64 | 861.9 | 561.8 | 1.53× faster |
| true divide | 1,024 elements | 983.3 | 639.5 | 1.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 854.9 | 555.9 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,267.9 | 2,120.0 | 1.54× faster |
| normalize | 1,024 elements | 2,640.6 | 1,705.5 | 1.55× faster |
| integer operator.negative | 1,024 elements, int64 | 589.9 | 380.4 | 1.55× faster |
| Output reuse: sin | 8 × 3, float64 | 553.3 | 356.4 | 1.55× faster |
| Output reuse: power | 8 × 3, float64 | 1,062.3 | 683.4 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,822.0 | 1,164.5 | 1.56× faster |
| zeros | 3 elements | 169.6 | 107.6 | 1.58× faster |
| empty | 3 elements | 167.4 | 105.9 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,426.6 | 1,534.8 | 1.58× faster |
| in-place floor divide | 1,024 elements | 2,003.0 | 1,255.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 391.3 | 244.8 | 1.60× faster |
| nvarray | 3 elements | 169.6 | 105.8 | 1.60× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,227.7 | 764.6 | 1.61× faster |
| zeros | 1,024 elements | 305.1 | 189.0 | 1.61× faster |
| trunc | 1,024 elements | 644.7 | 396.2 | 1.63× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,057.7 | 648.9 | 1.63× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,369.5 | 2,059.5 | 1.64× faster |
| log | 1,024 elements | 6,051.0 | 3,671.9 | 1.65× faster |
| equal | 1,024 elements | 530.9 | 322.0 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 794.5 | 481.3 | 1.65× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,694.5 | 2,828.0 | 1.66× faster |
| ndim | 1,024 elements | 180.6 | 108.7 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,570.0 | 944.0 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,827.8 | 5,305.5 | 1.66× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,394.2 | 836.6 | 1.67× faster |
| ndim | 3 elements | 181.6 | 108.9 | 1.67× faster |
| negative | 1,024 elements | 575.1 | 344.7 | 1.67× faster |
| Output reuse: trunc | 512 × 3, float64 | 786.0 | 470.8 | 1.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 835.5 | 500.4 | 1.67× faster |
| less equal | 1,024 elements | 536.5 | 320.1 | 1.68× faster |
| greater | 1,024 elements | 531.6 | 317.1 | 1.68× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,679.7 | 2,191.4 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,812.5 | 2,866.0 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,438.1 | 1,451.8 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,577.5 | 937.5 | 1.68× faster |
| greater equal | 1,024 elements | 540.7 | 321.3 | 1.68× faster |
| rint | 1,024 elements | 633.4 | 374.6 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,172.0 | 10,134.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,413.0 | 829.5 | 1.70× faster |
| add | 3 elements | 387.2 | 226.9 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 707.2 | 413.2 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.5 | 815.5 | 1.71× faster |
| random.rand | 1,024 elements | 6,138.0 | 3,569.5 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,635.0 | 950.0 | 1.72× faster |
| multiply | 3 elements | 369.5 | 214.4 | 1.72× faster |
| Output reuse: log | 8 × 3, float64 | 532.6 | 308.7 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,327.3 | 1,348.0 | 1.73× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 879.0 | 507.0 | 1.73× faster |
| Output reuse: add | 512 × 3, float64 | 975.2 | 562.4 | 1.73× faster |
| not equal | 1,024 elements | 547.1 | 314.5 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,443.5 | 829.0 | 1.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,420.0 | 814.5 | 1.74× faster |
| array | 3 elements | 324.1 | 185.4 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 784.1 | 447.2 | 1.75× faster |
| Array method: astype | 1,024 elements | 810.4 | 461.9 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,620.0 | 922.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 532.2 | 302.6 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 2,802.0 | 1,590.8 | 1.76× faster |
| Output reuse: subtract | 512 × 3, float64 | 979.3 | 555.2 | 1.76× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 880.0 | 498.5 | 1.77× faster |
| fabs | 3 elements | 360.0 | 203.9 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,402.5 | 791.5 | 1.77× faster |
| exp | 1,024 elements | 6,014.9 | 3,393.2 | 1.77× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,219.5 | 1,250.0 | 1.78× faster |
| subtract | 3 elements | 369.1 | 207.7 | 1.78× faster |
| Array method: max | 1,024 elements | 720.4 | 404.9 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 8,667.8 | 4,868.9 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,936.0 | 2,209.5 | 1.78× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,036.3 | 578.6 | 1.79× faster |
| integer subtract | 1,024 elements, int64 | 740.9 | 413.4 | 1.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,241.5 | 692.6 | 1.79× faster |
| size | 1,024 elements | 218.1 | 121.6 | 1.79× faster |
| Array method: min | 1,024 elements | 725.8 | 404.0 | 1.80× faster |
| Output reuse: signbit | 512 × 3, float64 | 603.2 | 335.6 | 1.80× faster |
| Output reuse: rint | 512 × 3, float64 | 786.6 | 437.3 | 1.80× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,893.0 | 9,382.0 | 1.80× faster |
| size | 3 elements | 218.8 | 121.4 | 1.80× faster |
| less | 1,024 elements | 577.9 | 318.8 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 514.2 | 283.6 | 1.81× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,241.0 | 684.0 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,498.5 | 825.5 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,406.0 | 774.0 | 1.82× faster |
| empty | 1,024 elements | 218.2 | 119.9 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.5 | 206.7 | 1.82× faster |
| isinf | 1,024 elements | 588.3 | 322.2 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 951.5 | 521.0 | 1.83× faster |
| column stack | 1,024 elements | 2,617.0 | 1,424.1 | 1.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,805.0 | 2,070.0 | 1.84× faster |
| Output reuse: isinf | 512 × 3, float64 | 659.3 | 358.1 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,478.0 | 802.5 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,513.5 | 819.5 | 1.85× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,133.1 | 13,589.7 | 1.85× faster |
| nvarray | 1,024 elements | 309.2 | 167.0 | 1.85× faster |
| Output reuse: arcsin | 8 × 3, float64 | 526.0 | 284.0 | 1.85× faster |
| Output reuse: log1p | 8 × 3, float64 | 566.0 | 305.4 | 1.85× faster |
| 3D vector addition | pre-existing rows | 399.0 | 215.1 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,325.0 | 2,869.0 | 1.86× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,541.0 | 829.5 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,473.0 | 792.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,475.0 | 792.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,253.5 | 2,818.5 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,551.0 | 831.5 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,816.5 | 2,046.0 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 238.5 | 127.8 | 1.87× faster |
| concatenate | 1,024 elements | 1,039.2 | 556.1 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,562.0 | 835.0 | 1.87× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,235.5 | 1,194.0 | 1.87× faster |
| arcsinh | 3 elements | 402.0 | 214.6 | 1.87× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,938.6 | 2,101.5 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,283.0 | 684.5 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,733.6 | 13,721.4 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,448.4 | 13,541.3 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,883.0 | 2,065.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,367.5 | 9,233.5 | 1.88× faster |
| Arguments: empty like shape | 512 × 3, float64 | 457.7 | 243.2 | 1.88× faster |
| sinh | 3 elements | 399.7 | 211.6 | 1.89× faster |
| signbit | 1,024 elements | 536.7 | 283.9 | 1.89× faster |
| Output reuse: concatenate | 8 × 3, float64 | 778.6 | 411.6 | 1.89× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,221.2 | 1,174.0 | 1.89× faster |
| fromiter | 3 elements | 554.0 | 292.5 | 1.89× faster |
| integer operator.add | 1,024 elements, int64 | 738.8 | 390.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,211.0 | 2,217.0 | 1.90× faster |
| frombuffer.writable | 3 elements | 243.4 | 128.0 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 798.5 | 419.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,490.5 | 782.0 | 1.91× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 786.5 | 411.6 | 1.91× faster |
| empty like | 3 elements | 301.7 | 157.5 | 1.92× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,324.5 | 690.0 | 1.92× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,503.0 | 782.5 | 1.92× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,192.0 | 619.5 | 1.92× faster |
| Output reuse: divide | 8 × 3, float64 | 661.7 | 343.5 | 1.93× faster |
| Output reuse: log2 | 8 × 3, float64 | 565.8 | 293.7 | 1.93× faster |
| logical xor | 3 elements | 370.0 | 191.9 | 1.93× faster |
| Arguments: tobytes order | 512 × 3, float64 | 933.9 | 484.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,113.0 | 2,130.5 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,025.0 | 2,083.5 | 1.93× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,195.0 | 618.0 | 1.93× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,203.0 | 620.0 | 1.94× faster |
| integer less | 1,024 elements, int64 | 648.2 | 333.9 | 1.94× faster |
| rint | 3 elements | 360.6 | 185.6 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,628.1 | 2,382.0 | 1.94× faster |
| 2D vector addition | pre-existing rows | 415.9 | 213.8 | 1.95× faster |
| Output reuse: isfinite | 512 × 3, float64 | 697.0 | 358.2 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 288.0 | 148.0 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.7 | 204.7 | 1.95× faster |
| integer add | 3 elements, int64 | 363.7 | 186.7 | 1.95× faster |
| deg2rad | 3 elements | 326.6 | 167.6 | 1.95× faster |
| log1p | 3 elements | 380.8 | 195.4 | 1.95× faster |
| Output reuse: expm1 | 8 × 3, float64 | 553.0 | 283.7 | 1.95× faster |
| arctan2 | 3 elements | 400.3 | 204.9 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,062.0 | 2,078.5 | 1.95× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 995.0 | 509.0 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,247.0 | 1,144.0 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,135.5 | 2,104.0 | 1.97× faster |
| Arguments: fromiter count | 8 Python integers | 720.6 | 366.4 | 1.97× faster |
| logical or | 3 elements | 374.3 | 190.2 | 1.97× faster |
| Array method: copy | 3 elements | 241.7 | 122.8 | 1.97× faster |
| sin out | 8 elements | 435.4 | 220.9 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,789.5 | 906.5 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,353.5 | 685.5 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,057.5 | 1,548.0 | 1.98× faster |
| log10 | 3 elements | 383.6 | 193.9 | 1.98× faster |
| Array method: flatten | 3 elements | 246.8 | 124.7 | 1.98× faster |
| expm1 | 3 elements | 378.7 | 190.8 | 1.98× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 538.9 | 269.9 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 505.8 | 253.2 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,004.3 | 502.7 | 2.00× faster |
| integer add | 1,024 elements, int64 | 742.3 | 370.5 | 2.00× faster |
| integer greater | 1,024 elements, int64 | 669.9 | 334.1 | 2.01× faster |
| 3D vector component-wise multiplication | pre-existing rows | 415.2 | 206.7 | 2.01× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,030.5 | 2,005.5 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 397.3 | 197.6 | 2.01× faster |
| log2 | 3 elements | 379.5 | 188.7 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,429.7 | 710.4 | 2.01× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,404.8 | 697.6 | 2.01× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 955.0 | 473.5 | 2.02× faster |
| fmin | 1,024 elements | 752.1 | 371.7 | 2.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,226.0 | 2,087.0 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 672.3 | 331.3 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,252.5 | 617.0 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 673.4 | 331.6 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,686.0 | 1,814.5 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,150.0 | 1,550.5 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,229.0 | 604.5 | 2.03× faster |
| Arguments: interp period | 512 elements | 16,365.6 | 8,046.6 | 2.03× faster |
| Output reuse: radians | 8 × 3, float64 | 410.2 | 201.4 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 895.5 | 439.0 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 396.6 | 194.4 | 2.04× faster |
| log | 3 elements | 375.8 | 184.2 | 2.04× faster |
| arctan | 3 elements | 377.4 | 184.9 | 2.04× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,118.0 | 547.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,654.0 | 4,232.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 436.0 | 213.2 | 2.05× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,994.0 | 974.5 | 2.05× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 488.5 | 2.05× faster |
| arcsin | 3 elements | 373.8 | 182.6 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,265.0 | 617.5 | 2.05× faster |
| integer multiply | 3 elements, int64 | 370.6 | 180.9 | 2.05× faster |
| integer remainder | 3 elements, int64 | 389.7 | 190.1 | 2.05× faster |
| cumprod | 1,024 elements | 5,200.1 | 2,534.3 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,282.0 | 624.5 | 2.05× faster |
| radians | 3 elements | 344.4 | 167.6 | 2.05× faster |
| exp | 3 elements | 374.5 | 182.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,587.5 | 1,742.0 | 2.06× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,073.7 | 521.1 | 2.06× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,145.0 | 555.5 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,789.0 | 4,260.5 | 2.06× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,846.2 | 893.8 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,295.5 | 627.0 | 2.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,287.5 | 623.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,113.5 | 1,506.5 | 2.07× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 445.4 | 215.4 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,202.0 | 1,547.0 | 2.07× faster |
| degrees | 3 elements | 330.2 | 159.5 | 2.07× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.0 | 577.5 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 825.5 | 398.5 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 852.0 | 411.0 | 2.07× faster |
| operator.divmod | 3 elements | 994.8 | 478.3 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 637.5 | 306.0 | 2.08× faster |
| fmin.different | 1,024 elements | 687.1 | 329.8 | 2.08× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,202.0 | 576.0 | 2.09× faster |
| absolute | 1,024 elements | 616.6 | 295.4 | 2.09× faster |
| abs | 1,024 elements | 617.2 | 295.5 | 2.09× faster |
| interp.periodic | 1,024 elements | 38,973.5 | 18,642.4 | 2.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.5 | 568.0 | 2.09× faster |
| squared distance | 1,024 elements | 1,488.7 | 711.9 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 869.0 | 414.0 | 2.10× faster |
| multiply | 1,024 elements | 742.5 | 353.5 | 2.10× faster |
| right shift | 3 elements | 363.5 | 172.8 | 2.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 912.5 | 433.5 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,237.5 | 1,537.5 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,709.0 | 1,286.0 | 2.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,033.5 | 490.5 | 2.11× faster |
| Output reuse: greater | 512 × 3, float64 | 849.8 | 403.1 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.5 | 611.0 | 2.11× faster |
| integer divmod | 3 elements, int64 | 954.2 | 452.3 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 854.5 | 405.0 | 2.11× faster |
| integer operator.greater | 1,024 elements, int64 | 733.6 | 347.6 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,225.5 | 580.5 | 2.11× faster |
| frombuffer | 1,024 elements | 250.3 | 118.4 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 569.0 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 578.6 | 273.4 | 2.12× faster |
| where(condition): 1d | 8 elements | 376.5 | 177.9 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,242.0 | 1,531.5 | 2.12× faster |
| random.uniform | 1,024 elements | 7,793.6 | 3,678.5 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,260.0 | 1,536.5 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,627.5 | 1,237.0 | 2.12× faster |
| Output reuse: greater equal | 512 × 3, float64 | 853.5 | 401.7 | 2.12× faster |
| left shift | 3 elements | 368.8 | 173.2 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,634.0 | 1,701.0 | 2.14× faster |
| frombuffer | 3 elements | 253.7 | 118.7 | 2.14× faster |
| integer pow | 3 elements, int64 | 369.2 | 172.7 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,422.5 | 2,065.5 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 849.0 | 396.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.5 | 600.5 | 2.14× faster |
| Output reuse: log10 | 8 × 3, float64 | 621.6 | 289.7 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.5 | 569.0 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 657.0 | 306.0 | 2.15× faster |
| integer mod | 3 elements, int64 | 409.1 | 190.5 | 2.15× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,352.8 | 2,491.6 | 2.15× faster |
| pow | 1,024 elements | 16,749.2 | 7,786.7 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.5 | 2,053.0 | 2.15× faster |
| power | 1,024 elements | 16,756.5 | 7,782.3 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.0 | 592.5 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,334.5 | 1,547.0 | 2.16× faster |
| integer power | 3 elements, int64 | 369.1 | 171.2 | 2.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,753.5 | 1,275.0 | 2.16× faster |
| rad2deg | 3 elements | 344.3 | 159.2 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,363.0 | 630.0 | 2.16× faster |
| hypot | 3 elements | 376.1 | 173.8 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 423.5 | 195.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 927.0 | 427.0 | 2.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 932.0 | 429.0 | 2.17× faster |
| empty like | 1,024 elements | 338.2 | 155.6 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 408.2 | 187.8 | 2.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,327.0 | 609.0 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 475.6 | 218.0 | 2.18× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,288.0 | 589.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,348.5 | 8,395.5 | 2.19× faster |
| arcsinh | 1,024 elements | 17,014.2 | 7,774.3 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 477.2 | 217.9 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 839.0 | 383.0 | 2.19× faster |
| floor divide | 1,024 elements | 8,999.7 | 4,107.9 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,386.0 | 8,389.0 | 2.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,802.5 | 820.5 | 2.20× faster |
| where(condition): 1d | 512 elements | 1,457.6 | 662.7 | 2.20× faster |
| bitwise xor | 3 elements | 364.6 | 165.7 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,694.0 | 8,030.0 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,262.0 | 572.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,834.5 | 1,735.5 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,069.5 | 22,623.5 | 2.21× faster |
| Arguments: bincount weights | 8 elements | 516.5 | 233.3 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 869.0 | 392.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,892.0 | 8,078.0 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,217.5 | 1,452.5 | 2.22× faster |
| integer subtract | 3 elements, int64 | 383.8 | 173.2 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,430.5 | 22,728.5 | 2.22× faster |
| floor | 3 elements | 338.4 | 152.0 | 2.23× faster |
| where | 1,024 elements | 1,703.8 | 764.7 | 2.23× faster |
| Arguments: take clip | 512 × 3, float64 | 2,468.8 | 1,108.0 | 2.23× faster |
| bitwise or | 3 elements | 363.8 | 163.1 | 2.23× faster |
| Array protocol: pickle | 3 int64 elements | 4,190.2 | 1,874.9 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,155.5 | 7,675.0 | 2.24× faster |
| Output reuse: add | 8 × 3, float64 | 669.8 | 299.2 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,881.5 | 840.0 | 2.24× faster |
| Output reuse: square | 512 × 3, float64 | 780.9 | 348.6 | 2.24× faster |
| searchsorted | 1,024 elements | 13,760.7 | 6,138.9 | 2.24× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 437.5 | 195.0 | 2.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 898.4 | 400.3 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,585.5 | 2,043.0 | 2.24× faster |
| fmax | 1,024 elements | 784.6 | 349.4 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,601.5 | 1,603.5 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,265.0 | 563.0 | 2.25× faster |
| Array method: copy | 1,024 elements | 403.2 | 179.4 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,217.5 | 541.5 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,554.0 | 2,023.5 | 2.25× faster |
| tan | 3 elements | 341.2 | 151.6 | 2.25× faster |
| argmax | 1,024 elements | 1,147.1 | 509.3 | 2.25× faster |
| Arguments: astype dtype | 8 × 3, float64 | 370.0 | 164.2 | 2.25× faster |
| integer maximum | 1,024 elements, int64 | 836.6 | 370.8 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,360.5 | 1,931.0 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,633.5 | 1,165.0 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,265.5 | 559.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 872.0 | 385.0 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,384.5 | 1,494.0 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,262.5 | 557.0 | 2.27× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,147.0 | 1,388.2 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,221.0 | 538.0 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,352.0 | 595.0 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,241.0 | 545.5 | 2.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 417.5 | 183.5 | 2.28× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,947.0 | 7,439.0 | 2.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,958.0 | 7,442.0 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,313.0 | 1,453.0 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 664.0 | 291.0 | 2.28× faster |
| integer operator.less equal | 1,024 elements, int64 | 744.0 | 326.0 | 2.28× faster |
| all | 1,024 elements | 1,995.9 | 874.5 | 2.28× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,261.0 | 552.5 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 410.9 | 180.0 | 2.28× faster |
| integer not equal | 1,024 elements, int64 | 620.9 | 271.7 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,743.5 | 1,198.5 | 2.29× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,607.0 | 702.0 | 2.29× faster |
| true divide | 3 elements | 358.3 | 156.5 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 668.6 | 292.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,322.0 | 1,448.5 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,197.0 | 7,930.5 | 2.29× faster |
| Output reuse: invert | 512 × 3, int64 | 716.2 | 312.1 | 2.29× faster |
| integer operator.less | 1,024 elements, int64 | 744.8 | 324.5 | 2.30× faster |
| Output reuse: multiply | 8 × 3, float64 | 674.5 | 293.8 | 2.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.5 | 480.5 | 2.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,763.0 | 1,637.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,786.0 | 2,082.0 | 2.30× faster |
| reshape | 1,024 elements | 630.0 | 274.0 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,288.0 | 560.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,177.0 | 1,381.0 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,361.5 | 591.0 | 2.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,801.0 | 1,648.5 | 2.31× faster |
| divide | 3 elements | 361.1 | 156.6 | 2.31× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.3 | 273.3 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,951.5 | 846.0 | 2.31× faster |
| integer operator.greater equal | 1,024 elements, int64 | 747.9 | 324.1 | 2.31× faster |
| integer operator.add | 3 elements, int64 | 395.8 | 171.5 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,392.5 | 7,969.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,131.0 | 1,789.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,862.5 | 2,106.0 | 2.31× faster |
| copysign | 3 elements | 397.2 | 172.0 | 2.31× faster |
| bitwise and | 3 elements | 380.5 | 164.7 | 2.31× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,589.5 | 688.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,301.0 | 10,499.5 | 2.31× faster |
| concatenate | 3 elements | 609.7 | 263.3 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,458.0 | 629.5 | 2.32× faster |
| cos | 3 elements | 341.7 | 147.4 | 2.32× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,468.7 | 11,416.4 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,797.5 | 1,206.5 | 2.32× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 816.6 | 351.7 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,877.0 | 1,669.5 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,842.5 | 2,084.5 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.0 | 563.5 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 394.4 | 169.3 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,742.5 | 2,031.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 424.0 | 181.5 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 413.5 | 177.0 | 2.34× faster |
| sqrt out | 8 elements | 374.2 | 160.1 | 2.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,773.0 | 1,610.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,871.5 | 8,048.0 | 2.34× faster |
| isscalar | 3 elements | 687.5 | 292.9 | 2.35× faster |
| Output reuse: less | 512 × 3, float64 | 844.1 | 359.4 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,270.0 | 540.5 | 2.35× faster |
| copysign | 1,024 elements | 1,260.3 | 536.3 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,417.0 | 1,879.5 | 2.35× faster |
| atleast 1d | 1,024 elements | 243.0 | 103.3 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,338.5 | 569.0 | 2.35× faster |
| Output reuse: not equal | 512 × 3, float64 | 834.5 | 354.5 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,106.5 | 470.0 | 2.35× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 425.0 | 180.5 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,582.5 | 1,520.0 | 2.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,251.5 | 5,197.0 | 2.36× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,820.0 | 772.0 | 2.36× faster |
| atleast 1d | 3 elements | 243.3 | 103.2 | 2.36× faster |
| Output reuse: equal | 512 × 3, float64 | 839.4 | 356.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,590.5 | 7,036.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,181.5 | 7,709.5 | 2.36× faster |
| sin | 3 elements | 341.6 | 144.8 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,822.0 | 2,043.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,897.5 | 7,582.5 | 2.36× faster |
| in-place right shift | 1,024 elements | 1,240.0 | 524.5 | 2.36× faster |
| Output reuse: less equal | 512 × 3, float64 | 848.8 | 358.6 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 386.1 | 163.1 | 2.37× faster |
| signbit | 3 elements | 371.4 | 156.8 | 2.37× faster |
| bitwise xor | 1,024 elements | 726.5 | 306.6 | 2.37× faster |
| ceil | 3 elements | 358.2 | 151.1 | 2.37× faster |
| bincount | 3 elements | 355.1 | 149.7 | 2.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,004.0 | 7,166.5 | 2.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,334.5 | 562.0 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,345.5 | 566.5 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,334.5 | 561.5 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,341.5 | 564.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 619.8 | 260.3 | 2.38× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,201.7 | 924.4 | 2.38× faster |
| trunc | 3 elements | 372.3 | 156.3 | 2.38× faster |
| logical and | 3 elements | 385.3 | 161.7 | 2.38× faster |
| isnan | 1,024 elements | 565.7 | 237.4 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,874.0 | 7,910.5 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 622.7 | 260.7 | 2.39× faster |
| Output reuse: logical not | 8 × 3, float64 | 411.8 | 172.4 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,868.5 | 7,479.0 | 2.39× faster |
| integer true divide | 3 elements, int64 | 842.2 | 351.8 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,201.5 | 501.5 | 2.40× faster |
| Array method: astype | 3 elements | 349.5 | 145.7 | 2.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,173.0 | 7,156.5 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,350.0 | 562.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,236.5 | 514.5 | 2.40× faster |
| transpose | 1 × 3 | 362.5 | 150.7 | 2.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,180.3 | 2,152.2 | 2.41× faster |
| integer divide | 3 elements, int64 | 836.6 | 347.3 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,722.5 | 7,357.0 | 2.41× faster |
| Output reuse: sign | 8 × 3, float64 | 406.9 | 168.9 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,491.0 | 10,578.5 | 2.41× faster |
| integer less | 3 elements, int64 | 367.3 | 152.4 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,280.0 | 531.0 | 2.41× faster |
| bitwise or | 1,024 elements | 709.4 | 294.2 | 2.41× faster |
| nonzero | 3 elements | 507.4 | 210.3 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,355.0 | 7,605.5 | 2.41× faster |
| transpose | 16 × 64 | 364.8 | 151.1 | 2.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,331.5 | 551.0 | 2.42× faster |
| atleast 2d | 3 elements | 467.0 | 193.2 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,998.0 | 2,067.5 | 2.42× faster |
| 3D vector component-wise division | pre-existing rows | 400.7 | 165.7 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,952.0 | 9,903.0 | 2.42× faster |
| isnan | 3 elements | 377.9 | 156.1 | 2.42× faster |
| integer less equal | 3 elements, int64 | 367.1 | 151.6 | 2.42× faster |
| divmod | 3 elements | 935.9 | 386.4 | 2.42× faster |
| operator.floordiv | 3 elements | 416.4 | 171.8 | 2.42× faster |
| shape | 3 elements | 203.4 | 83.9 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,205.0 | 497.0 | 2.42× faster |
| integer greater equal | 3 elements, int64 | 368.2 | 151.8 | 2.43× faster |
| atleast 2d | 1,024 elements | 469.2 | 193.4 | 2.43× faster |
| less equal | 3 elements | 377.3 | 155.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,921.5 | 6,967.5 | 2.43× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 689.8 | 284.0 | 2.43× faster |
| shape | 1,024 elements | 203.3 | 83.7 | 2.43× faster |
| integer minimum | 1,024 elements, int64 | 832.3 | 342.4 | 2.43× faster |
| isinf | 3 elements | 381.9 | 157.1 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.5 | 444.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,728.5 | 10,156.0 | 2.43× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 929.5 | 381.6 | 2.44× faster |
| operator.xor | 1,024 elements | 734.8 | 301.4 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,976.5 | 10,226.0 | 2.44× faster |
| power | 3 elements | 412.7 | 168.8 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,583.0 | 2,283.0 | 2.45× faster |
| not equal | 3 elements | 377.3 | 154.2 | 2.45× faster |
| bitwise and | 1,024 elements | 707.4 | 289.0 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,891.5 | 1,180.5 | 2.45× faster |
| equal | 3 elements | 379.6 | 154.9 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,032.0 | 2,052.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,151.0 | 1,285.0 | 2.45× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 691.4 | 281.9 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,038.5 | 1,646.5 | 2.45× faster |
| bitwise not | 3 elements | 333.8 | 136.0 | 2.45× faster |
| unravel index | 3 elements | 774.7 | 315.4 | 2.46× faster |
| bitwise invert | 3 elements | 333.9 | 135.9 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 902.0 | 367.0 | 2.46× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 646.5 | 263.0 | 2.46× faster |
| maximum | 3 elements | 381.4 | 155.1 | 2.46× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,127.6 | 458.5 | 2.46× faster |
| Output reuse: ceil | 8 × 3, float64 | 387.2 | 157.4 | 2.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,834.5 | 745.3 | 2.46× faster |
| pow | 3 elements | 412.8 | 167.7 | 2.46× faster |
| less | 3 elements | 378.9 | 153.9 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,061.0 | 1,242.5 | 2.46× faster |
| isfinite | 3 elements | 382.9 | 155.4 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,002.0 | 1,217.5 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,435.5 | 986.5 | 2.47× faster |
| integer minimum | 3 elements, int64 | 373.4 | 151.2 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 699.0 | 283.0 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,229.0 | 497.5 | 2.47× faster |
| arctan | 1,024 elements | 6,196.4 | 2,507.2 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,279.0 | 517.5 | 2.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 451.5 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 660.5 | 267.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,748.5 | 9,994.5 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,831.5 | 9,211.0 | 2.48× faster |
| integer multiply | 1,024 elements, int64 | 824.5 | 332.6 | 2.48× faster |
| Arguments: tobytes order | 8 × 3, float64 | 382.0 | 154.0 | 2.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,485.9 | 599.0 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,156.4 | 869.0 | 2.48× faster |
| minimum | 1,024 elements | 705.5 | 284.3 | 2.48× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,142.5 | 2,072.0 | 2.48× faster |
| integer operator.power | 3 elements, int64 | 390.4 | 157.2 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,392.5 | 9,416.5 | 2.48× faster |
| integer operator.equal | 1,024 elements, int64 | 667.5 | 268.5 | 2.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,581.0 | 2,244.5 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,639.0 | 2,266.0 | 2.49× faster |
| Output reuse: floor | 8 × 3, float64 | 386.5 | 155.3 | 2.49× faster |
| isscalar | 1,024 elements | 690.8 | 277.5 | 2.49× faster |
| log1p | 1,024 elements | 8,352.3 | 3,354.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,672.5 | 9,088.5 | 2.49× faster |
| arccos | 3 elements | 353.6 | 141.7 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,107.5 | 1,244.5 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,617.0 | 2,249.5 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,160.0 | 464.5 | 2.50× faster |
| unique: return counts | 512 elements | 12,287.3 | 4,917.9 | 2.50× faster |
| logical and | 1,024 elements | 1,612.1 | 645.1 | 2.50× faster |
| copy | 3 elements | 479.0 | 191.5 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,027.5 | 1,210.0 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 408.5 | 163.2 | 2.50× faster |
| sign | 3 elements | 341.2 | 136.3 | 2.50× faster |
| Array method: flatten | 1,024 elements | 454.1 | 181.4 | 2.50× faster |
| maximum | 1,024 elements | 704.7 | 281.4 | 2.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.0 | 150.1 | 2.50× faster |
| result type | 3 elements | 183.5 | 73.2 | 2.51× faster |
| integer abs | 3 elements, int64 | 330.8 | 131.9 | 2.51× faster |
| result type | 1,024 elements | 183.4 | 73.1 | 2.51× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,462.4 | 582.2 | 2.51× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 621.7 | 247.4 | 2.51× faster |
| square | 1,024 elements | 633.2 | 251.8 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,506.5 | 7,346.5 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,322.0 | 2,111.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,264.0 | 2,087.0 | 2.52× faster |
| integer absolute | 3 elements, int64 | 332.2 | 131.7 | 2.52× faster |
| integer equal | 3 elements, int64 | 384.5 | 152.4 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 2,117.0 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,048.5 | 1,601.5 | 2.53× faster |
| count nonzero | 3 elements | 273.9 | 108.3 | 2.53× faster |
| arcsin | 1,024 elements | 6,216.3 | 2,457.7 | 2.53× faster |
| diagonal | 1 × 3 | 615.5 | 243.3 | 2.53× faster |
| diagonal | 32 × 32 | 615.3 | 243.2 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,306.5 | 2,096.5 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,289.5 | 2,089.5 | 2.53× faster |
| operator.xor | 3 elements | 394.9 | 155.7 | 2.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,810.3 | 1,502.2 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,350.5 | 2,108.0 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,946.5 | 1,946.5 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,325.5 | 521.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,044.0 | 1,197.0 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,954.5 | 3,519.7 | 2.54× faster |
| integer negative | 3 elements, int64 | 352.5 | 138.3 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,056.5 | 1,198.5 | 2.55× faster |
| integer greater | 3 elements, int64 | 387.3 | 151.7 | 2.55× faster |
| flip | 1,024 elements | 407.2 | 159.4 | 2.55× faster |
| integer operator.bitwise and | 3 elements, int64 | 395.2 | 154.7 | 2.55× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.2 | 154.3 | 2.55× faster |
| integer not equal | 3 elements, int64 | 387.5 | 151.3 | 2.56× faster |
| vstack | 1,024 elements | 2,406.8 | 939.3 | 2.56× faster |
| Output reuse: invert | 8 × 3, int64 | 380.8 | 148.5 | 2.56× faster |
| where(condition): 2d | 8 × 2 | 673.5 | 262.6 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,378.0 | 536.5 | 2.57× faster |
| operator.right shift | 3 elements | 415.4 | 161.7 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,404.0 | 9,481.5 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,086.0 | 421.5 | 2.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,907.0 | 9,666.5 | 2.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,156.5 | 1,225.0 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.0 | 427.5 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,091.0 | 423.0 | 2.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,095.0 | 8,176.0 | 2.58× faster |
| integer maximum | 3 elements, int64 | 390.4 | 151.3 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,071.0 | 415.0 | 2.58× faster |
| fmax | 3 elements | 430.3 | 166.7 | 2.58× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,371.0 | 531.0 | 2.58× faster |
| flip | 3 elements | 406.0 | 157.1 | 2.58× faster |
| diff | 1,024 elements | 2,286.0 | 884.1 | 2.59× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 416.5 | 2.59× faster |
| greater equal | 3 elements | 395.5 | 152.9 | 2.59× faster |
| operator.left shift | 3 elements | 418.1 | 161.6 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,436.0 | 555.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,415.0 | 2,092.5 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,592.5 | 8,727.0 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,005.0 | 6,952.5 | 2.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,917.0 | 1,896.0 | 2.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,274.0 | 9,745.0 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,114.5 | 429.5 | 2.59× faster |
| log2 | 1,024 elements | 7,407.6 | 2,853.3 | 2.60× faster |
| invert | 3 elements | 352.7 | 135.8 | 2.60× faster |
| greater | 3 elements | 397.0 | 152.7 | 2.60× faster |
| round.decimals | 3 elements | 2,425.6 | 932.6 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,349.0 | 518.5 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,340.5 | 515.0 | 2.60× faster |
| positive | 3 elements | 335.1 | 128.7 | 2.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 635.5 | 244.0 | 2.60× faster |
| integer operator.not equal | 1,024 elements, int64 | 688.5 | 264.3 | 2.60× faster |
| Output reuse: abs | 8 × 3, float64 | 391.4 | 150.2 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,181.0 | 8,507.5 | 2.61× faster |
| Output reuse: rint | 8 × 3, float64 | 398.6 | 152.5 | 2.61× faster |
| squeeze | 1 × 3 | 279.2 | 106.7 | 2.62× faster |
| reshape | 3 elements | 660.0 | 252.2 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.0 | 418.0 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 414.0 | 2.62× faster |
| right shift | 1,024 elements | 809.7 | 309.1 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,408.0 | 2,064.0 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 419.0 | 2.62× faster |
| frombuffer.offset | 1,024 elements | 478.7 | 182.3 | 2.63× faster |
| copy | 1,024 elements | 725.1 | 276.1 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,253.5 | 477.0 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 686.0 | 261.0 | 2.63× faster |
| integer positive | 3 elements, int64 | 332.3 | 126.3 | 2.63× faster |
| fmin | 3 elements | 430.6 | 163.6 | 2.63× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,411.0 | 536.0 | 2.63× faster |
| Output reuse: signbit | 8 × 3, float64 | 391.0 | 148.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,239.5 | 1,230.0 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.0 | 454.5 | 2.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,224.0 | 464.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,733.0 | 1,413.0 | 2.64× faster |
| Output reuse: isnan | 8 × 3, float64 | 396.3 | 150.0 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,306.5 | 494.5 | 2.64× faster |
| matmul | 1,024 elements | 886.5 | 335.4 | 2.64× faster |
| frombuffer.offset | 3 elements | 482.6 | 182.4 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.0 | 409.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,370.5 | 8,817.0 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,293.5 | 487.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,347.5 | 1,260.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.5 | 406.5 | 2.66× faster |
| minimum | 3 elements | 399.6 | 150.3 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,234.0 | 1,213.5 | 2.67× faster |
| logical xor | 1,024 elements | 1,616.2 | 605.9 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.0 | 413.0 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 412.0 | 154.1 | 2.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,805.6 | 4,038.0 | 2.68× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,801.4 | 4,781.1 | 2.68× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,203.6 | 3,433.6 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,365.0 | 1,255.0 | 2.68× faster |
| around.decimals | 3 elements | 2,432.1 | 907.0 | 2.68× faster |
| Output reuse: positive | 8 × 3, float64 | 394.1 | 146.9 | 2.68× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,345.5 | 501.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,498.5 | 1,675.0 | 2.69× faster |
| interp.unordered | 3 elements | 826.0 | 307.5 | 2.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 685.0 | 255.0 | 2.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 863.4 | 321.3 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,178.5 | 2,299.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,307.0 | 2,343.0 | 2.69× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,008.2 | 745.3 | 2.69× faster |
| sqrt | 3 elements | 327.3 | 121.4 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 21,894.5 | 8,114.5 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 724.5 | 268.5 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,132.3 | 1,160.7 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 397.0 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 451.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,340.5 | 495.5 | 2.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,376.0 | 1,616.5 | 2.71× faster |
| Output reuse: isfinite | 8 × 3, float64 | 406.1 | 149.9 | 2.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,611.5 | 1,699.0 | 2.71× faster |
| arange | 3 elements | 354.2 | 130.3 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,764.5 | 6,895.0 | 2.72× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,349.5 | 5,639.5 | 2.72× faster |
| integer operator.absolute | 1,024 elements, int64 | 685.4 | 251.6 | 2.72× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,226.5 | 450.0 | 2.73× faster |
| dot | 1,024 elements | 635.2 | 232.9 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,418.5 | 2,352.5 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,185.5 | 434.5 | 2.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,650.5 | 2,070.5 | 2.73× faster |
| Output reuse: fabs | 8 × 3, float64 | 408.8 | 149.7 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.5 | 394.5 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.0 | 445.5 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,335.0 | 2,316.0 | 2.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,350.5 | 1,224.5 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,282.5 | 468.5 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 727.0 | 265.5 | 2.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,281.5 | 468.0 | 2.74× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,235.8 | 816.1 | 2.74× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,066.0 | 6,952.0 | 2.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,040.5 | 1,108.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,832.0 | 2,852.0 | 2.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,501.5 | 6,734.5 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 729.5 | 265.5 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.5 | 438.5 | 2.75× faster |
| Output reuse: isinf | 8 × 3, float64 | 397.1 | 144.4 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.0 | 1,386.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,512.5 | 1,275.0 | 2.75× faster |
| negative | 3 elements | 344.4 | 125.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,233.0 | 8,431.0 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.5 | 1,647.5 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,281.5 | 1,551.5 | 2.76× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,837.0 | 5,375.5 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.5 | 394.0 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,295.0 | 469.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,188.0 | 2,240.0 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,861.0 | 1,035.5 | 2.76× faster |
| arccos | 1,024 elements | 6,345.6 | 2,295.9 | 2.76× faster |
| operator.right shift | 1,024 elements | 830.7 | 300.5 | 2.76× faster |
| Output reuse: hypot | 8 × 3, float64 | 839.9 | 303.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,594.5 | 8,163.5 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,683.0 | 2,772.0 | 2.77× faster |
| floor divide | 3 elements | 392.5 | 141.6 | 2.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,431.1 | 516.2 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,232.0 | 444.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,350.5 | 486.5 | 2.78× faster |
| integer operator.invert | 3 elements, int64 | 353.4 | 127.2 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,463.5 | 1,606.5 | 2.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,061.5 | 382.0 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,686.5 | 1,326.5 | 2.78× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,885.3 | 678.2 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,218.5 | 1,517.0 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,257.0 | 1,530.5 | 2.78× faster |
| Output reuse: negative | 8 × 3, float64 | 416.6 | 149.7 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,302.0 | 2,264.0 | 2.78× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,317.5 | 5,497.0 | 2.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,991.5 | 714.5 | 2.79× faster |
| column stack | 3 elements | 1,673.5 | 600.2 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,324.0 | 1,550.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,132.5 | 1,481.0 | 2.79× faster |
| interp | 3 elements | 851.9 | 305.1 | 2.79× faster |
| absolute | 3 elements | 343.0 | 122.7 | 2.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,128.4 | 1,117.0 | 2.80× faster |
| 3D vector absolute value | pre-existing rows | 343.5 | 122.5 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,713.0 | 4,531.5 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,349.0 | 1,549.5 | 2.81× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 569.2 | 202.4 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,498.5 | 1,599.0 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.5 | 435.5 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,808.0 | 5,256.0 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,234.0 | 437.5 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,413.5 | 1,209.5 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,436.5 | 1,569.5 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 428.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,197.5 | 1,131.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.0 | 394.0 | 2.83× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,981.5 | 6,707.5 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,386.5 | 489.0 | 2.84× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 707.5 | 249.5 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,377.0 | 1,543.0 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 737.0 | 259.5 | 2.84× faster |
| operator.matmul | 1,024 elements | 845.8 | 297.8 | 2.84× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,035.9 | 364.5 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,407.5 | 1,549.0 | 2.85× faster |
| in-place floor divide | 3 elements | 902.5 | 317.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,998.5 | 1,053.0 | 2.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.0 | 448.0 | 2.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,542.6 | 3,345.6 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,181.3 | 413.6 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 431.5 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,628.5 | 1,269.5 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.5 | 451.5 | 2.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,762.0 | 1,312.0 | 2.87× faster |
| fliplr | 1,024 elements | 351.2 | 122.4 | 2.87× faster |
| arange | 1,024 elements | 683.2 | 237.8 | 2.87× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,742.0 | 1,302.0 | 2.87× faster |
| random.randint | 1,024 elements | 11,769.8 | 4,085.6 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,425.0 | 1,534.5 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,631.0 | 1,259.0 | 2.88× faster |
| vecdot | 1,024 elements | 787.1 | 272.9 | 2.88× faster |
| fliplr | 3 elements | 352.5 | 122.2 | 2.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 733.0 | 254.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,661.0 | 1,268.0 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.5 | 450.5 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 351.1 | 121.2 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,374.5 | 474.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,755.5 | 1,295.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,220.5 | 1,454.5 | 2.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 972.0 | 334.9 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,479.5 | 1,543.0 | 2.90× faster |
| bitwise not | 1,024 elements | 580.4 | 199.8 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.5 | 433.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.0 | 1,540.0 | 2.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,370.0 | 6,315.5 | 2.91× faster |
| bitwise invert | 1,024 elements | 576.6 | 198.2 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.5 | 446.0 | 2.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,349.0 | 6,306.5 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,951.5 | 1,358.0 | 2.91× faster |
| mod | 3 elements | 406.3 | 139.6 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,444.5 | 1,526.0 | 2.91× faster |
| sort | 3 elements, non-monotonic | 830.9 | 285.2 | 2.91× faster |
| integer operator.negative | 3 elements, int64 | 372.2 | 127.7 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,220.5 | 1,104.5 | 2.92× faster |
| hypot | 1,024 elements | 9,214.5 | 3,159.8 | 2.92× faster |
| abs | 3 elements | 358.8 | 123.0 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,220.5 | 1,446.5 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,215.5 | 1,102.0 | 2.92× faster |
| array equal | 1,024 elements | 1,671.0 | 572.5 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,688.0 | 1,263.0 | 2.92× faster |
| remainder | 3 elements | 406.4 | 139.1 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.0 | 449.0 | 2.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,939.5 | 1,345.0 | 2.93× faster |
| Arguments: index range | 512 × 3, float64 | 26,919.8 | 9,189.0 | 2.93× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,218.9 | 756.9 | 2.93× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,475.8 | 844.3 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 424.4 | 144.6 | 2.93× faster |
| stack | 1,024 elements | 2,507.1 | 854.1 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,686.0 | 1,255.5 | 2.94× faster |
| in-place power | 3 elements | 442.0 | 150.5 | 2.94× faster |
| integer operator.greater equal | 3 elements, int64 | 424.4 | 144.4 | 2.94× faster |
| logical not | 3 elements | 343.9 | 117.0 | 2.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,351.0 | 459.0 | 2.94× faster |
| 2D vector unary plus | pre-existing rows | 354.0 | 120.2 | 2.95× faster |
| diag | 3 elements | 1,041.9 | 353.6 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.0 | 443.5 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,403.0 | 476.0 | 2.95× faster |
| integer operator.less equal | 3 elements, int64 | 422.1 | 143.2 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,672.0 | 1,245.5 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,818.9 | 616.5 | 2.95× faster |
| sign | 1,024 elements | 1,190.9 | 403.4 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.5 | 436.5 | 2.96× faster |
| flatnonzero | 3 elements | 887.2 | 300.0 | 2.96× faster |
| linspace: dtype=float64 | 512 samples | 5,462.9 | 1,846.6 | 2.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,845.5 | 1,636.0 | 2.96× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 739.0 | 249.5 | 2.96× faster |
| around.decimals | 1,024 elements | 3,699.1 | 1,248.7 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,355.5 | 457.5 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.5 | 434.5 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,475.0 | 1,509.0 | 2.97× faster |
| random.rand | 3 elements | 518.1 | 174.7 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,290.5 | 435.0 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,508.5 | 1,517.5 | 2.97× faster |
| integer operator.greater | 3 elements, int64 | 423.2 | 142.4 | 2.97× faster |
| 2D vector absolute value | pre-existing rows | 362.4 | 121.9 | 2.97× faster |
| integer operator.not equal | 3 elements, int64 | 424.9 | 142.8 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,399.0 | 470.0 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,242.0 | 1,089.0 | 2.98× faster |
| Arguments: take clip | 8 × 3, float64 | 981.4 | 329.0 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,930.0 | 980.0 | 2.99× faster |
| linspace: dtype=bool | 512 samples | 6,190.5 | 2,069.7 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,308.5 | 437.0 | 2.99× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,443.5 | 1,147.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.5 | 433.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,641.0 | 4,205.5 | 3.01× faster |
| distance | 1,024 elements | 2,281.6 | 758.6 | 3.01× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,799.5 | 1,595.5 | 3.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,378.5 | 1,455.5 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,408.0 | 1,461.5 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,214.0 | 733.6 | 3.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,453.5 | 812.4 | 3.02× faster |
| array equiv | 1,024 elements | 2,049.1 | 678.0 | 3.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,759.0 | 582.0 | 3.02× faster |
| 3D vector unary plus | pre-existing rows | 365.4 | 120.7 | 3.03× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,797.5 | 1,253.5 | 3.03× faster |
| round.decimals | 1,024 elements | 3,781.7 | 1,247.7 | 3.03× faster |
| vstack | 3 elements | 1,868.2 | 615.9 | 3.03× faster |
| Output reuse: argmin | 8 × 3, float64 | 899.5 | 296.5 | 3.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,318.5 | 434.5 | 3.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,789.0 | 1,248.0 | 3.04× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,578.0 | 1,178.5 | 3.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,860.0 | 5,878.5 | 3.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,520.0 | 7,078.0 | 3.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,409.5 | 463.5 | 3.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,866.5 | 5,873.5 | 3.04× faster |
| diff | 3 elements | 1,664.2 | 547.0 | 3.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,896.5 | 1,280.5 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,790.5 | 1,245.5 | 3.04× faster |
| integer operator.less | 3 elements, int64 | 437.9 | 143.5 | 3.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,318.5 | 432.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,940.5 | 1,289.5 | 3.06× faster |
| ptp | 1,024 elements | 2,419.0 | 790.8 | 3.06× faster |
| diag | 32 elements | 1,361.6 | 444.9 | 3.06× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,120.5 | 366.0 | 3.06× faster |
| expm1 | 1,024 elements | 7,486.4 | 2,444.8 | 3.06× faster |
| linspace: dtype=int64 | 512 samples | 6,784.1 | 2,213.7 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 424.0 | 3.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,331.5 | 434.0 | 3.07× faster |
| Output reuse: sign | 512 × 3, float64 | 1,724.4 | 561.1 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,703.5 | 1,205.0 | 3.07× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,933.6 | 4,856.8 | 3.07× faster |
| fmin.different | 3 elements | 389.3 | 126.6 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,301.0 | 423.0 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,673.9 | 4,440.7 | 3.08× faster |
| Output reuse: round | 512 × 3, float64 | 1,378.3 | 447.4 | 3.08× faster |
| integer operator.positive | 3 elements, int64 | 368.9 | 119.7 | 3.08× faster |
| squared length | 1,024 elements | 706.6 | 229.1 | 3.08× faster |
| logical not | 1,024 elements | 1,090.8 | 353.3 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,722.0 | 1,529.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,104.5 | 1,651.5 | 3.09× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 680.3 | 220.0 | 3.09× faster |
| invert | 1,024 elements | 600.5 | 194.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,322.0 | 427.0 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,409.0 | 6,910.0 | 3.10× faster |
| left shift | 1,024 elements | 687.4 | 221.7 | 3.10× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,992.1 | 2,254.0 | 3.10× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,156.0 | 372.5 | 3.10× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,561.1 | 3,077.9 | 3.11× faster |
| integer positive | 1,024 elements, int64 | 599.8 | 192.9 | 3.11× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 773.0 | 248.5 | 3.11× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,322.4 | 424.8 | 3.11× faster |
| argmin | 1,024 elements | 1,137.4 | 365.3 | 3.11× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,022.0 | 328.0 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 689.5 | 220.9 | 3.12× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 371.8 | 119.1 | 3.12× faster |
| Array protocol: contains | 1,024 int64 elements | 1,778.4 | 569.1 | 3.12× faster |
| add | 1,024 elements | 821.1 | 262.7 | 3.13× faster |
| integer operator.true divide | 3 elements, int64 | 861.6 | 275.6 | 3.13× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 682.7 | 217.6 | 3.14× faster |
| Output reuse: fmax | 8 × 3, float64 | 684.5 | 217.8 | 3.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,989.9 | 951.3 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 10,882.5 | 3,460.6 | 3.14× faster |
| broadcast arrays | 3 elements | 1,112.8 | 353.3 | 3.15× faster |
| broadcast arrays | 1,024 elements | 1,114.3 | 353.5 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,097.0 | 3,518.0 | 3.15× faster |
| inner | 1,024 elements | 899.9 | 285.1 | 3.16× faster |
| 3D vector negation | pre-existing rows | 364.2 | 115.3 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,713.5 | 1,175.5 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,055.0 | 3,495.5 | 3.16× faster |
| isneginf | 1,024 elements | 1,768.6 | 558.8 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,272.0 | 3,559.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,918.5 | 1,237.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,717.5 | 1,169.5 | 3.18× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,477.3 | 464.7 | 3.18× faster |
| Array method: prod | 1,024 elements | 1,732.3 | 544.6 | 3.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,358.5 | 425.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,160.0 | 3,799.5 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,994.5 | 3,740.0 | 3.21× faster |
| Array method: prod | 3 elements | 662.3 | 206.5 | 3.21× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,015.0 | 316.0 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,109.0 | 3,768.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,765.0 | 1,482.0 | 3.22× faster |
| integer operator.invert | 1,024 elements, int64 | 619.8 | 192.7 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,023.5 | 1,250.0 | 3.22× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,631.5 | 1,128.0 | 3.22× faster |
| eye | 2 × 2 | 1,059.9 | 329.1 | 3.22× faster |
| array equiv | 3 elements | 1,567.5 | 485.5 | 3.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,958.8 | 606.3 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 977.0 | 302.4 | 3.23× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,412.0 | 436.0 | 3.24× faster |
| 2D vector negation | pre-existing rows | 362.9 | 112.0 | 3.24× faster |
| rad2deg | 1,024 elements | 1,759.8 | 542.4 | 3.24× faster |
| moveaxis | 1 × 3 | 2,054.8 | 633.1 | 3.25× faster |
| ix  | 1,024 elements | 1,957.0 | 602.8 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,728.0 | 532.0 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,385.5 | 426.5 | 3.25× faster |
| bool | scalar 1,024 | 275.2 | 84.7 | 3.25× faster |
| array equal | 3 elements | 1,279.9 | 393.6 | 3.25× faster |
| degrees | 1,024 elements | 1,756.7 | 539.6 | 3.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,317.0 | 404.5 | 3.26× faster |
| bool | scalar 3 | 275.5 | 84.6 | 3.26× faster |
| nanmin | 1,024 elements, finite/NaN | 2,908.1 | 892.8 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,150.5 | 3,417.5 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,377.0 | 422.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,032.0 | 3,681.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,728.5 | 1,444.5 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,897.1 | 884.6 | 3.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,492.3 | 455.1 | 3.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,911.9 | 887.3 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,838.5 | 1,169.5 | 3.28× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,854.8 | 564.9 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,382.5 | 421.0 | 3.28× faster |
| moveaxis | 16 × 64 | 2,077.3 | 632.5 | 3.28× faster |
| Output reuse: stack | 8 × 3, float64 | 2,246.4 | 683.8 | 3.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,487.8 | 452.7 | 3.29× faster |
| trace | 32 × 32 | 1,020.3 | 310.4 | 3.29× faster |
| rollaxis | 1 × 3 | 615.4 | 187.2 | 3.29× faster |
| rollaxis | 16 × 64 | 617.3 | 187.6 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,495.5 | 3,491.5 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,733.0 | 1,436.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,344.0 | 3,435.5 | 3.30× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,113.8 | 337.3 | 3.30× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,331.0 | 403.0 | 3.30× faster |
| log10 | 1,024 elements | 9,359.7 | 2,833.2 | 3.30× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,620.9 | 1,095.0 | 3.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,925.0 | 1,186.0 | 3.31× faster |
| ix  | 3 elements | 1,946.4 | 587.1 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,097.8 | 934.2 | 3.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,480.6 | 446.5 | 3.32× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,394.2 | 721.9 | 3.32× faster |
| where(condition): 2d | 512 × 2 | 5,507.9 | 1,654.8 | 3.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 706.4 | 211.7 | 3.34× faster |
| cumsum | 1,024 elements | 3,894.7 | 1,166.5 | 3.34× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,084.4 | 324.6 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,483.5 | 1,341.0 | 3.34× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,534.0 | 1,356.0 | 3.34× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,585.4 | 1,070.5 | 3.35× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,563.3 | 3,452.1 | 3.35× faster |
| linspace: retstep=True | 512 samples | 5,088.5 | 1,518.2 | 3.35× faster |
| Array method: max | 3 elements | 543.3 | 162.0 | 3.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,971.4 | 587.8 | 3.35× faster |
| Output reuse: copysign | 8 × 3, float64 | 657.5 | 196.0 | 3.35× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,410.6 | 717.9 | 3.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,479.0 | 1,333.0 | 3.36× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,252.5 | 372.5 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,633.0 | 3,158.5 | 3.37× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,473.5 | 437.0 | 3.37× faster |
| in-place power | 1,024 elements | 780.0 | 231.0 | 3.38× faster |
| Array method: min | 3 elements | 550.9 | 163.1 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,585.5 | 1,357.5 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,804.5 | 3,790.5 | 3.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,482.5 | 5,470.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,489.0 | 1,328.0 | 3.38× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,285.3 | 7,774.6 | 3.38× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,416.8 | 418.8 | 3.38× faster |
| take | 3 elements | 888.7 | 262.5 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,832.5 | 3,194.0 | 3.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,505.0 | 1,328.0 | 3.39× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,356.0 | 399.5 | 3.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,306.5 | 974.0 | 3.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,346.5 | 1,277.5 | 3.40× faster |
| Output reuse: argmax | 8 × 3, float64 | 898.4 | 263.9 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,680.7 | 4,017.2 | 3.41× faster |
| hstack | 1,024 elements | 1,841.1 | 539.0 | 3.42× faster |
| in-place left shift | 1,024 elements | 1,195.5 | 349.5 | 3.42× faster |
| operator.left shift | 1,024 elements | 760.8 | 222.3 | 3.42× faster |
| Array method: sum | 1,024 elements | 776.4 | 226.8 | 3.42× faster |
| full like | 1,024 elements | 1,176.5 | 342.9 | 3.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,304.0 | 3,293.0 | 3.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,447.0 | 1,295.0 | 3.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,736.0 | 1,377.5 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,648.5 | 3,386.5 | 3.44× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,130.5 | 328.6 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,587.5 | 1,333.0 | 3.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,153.5 | 334.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,748.5 | 3,111.5 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,940.0 | 1,717.0 | 3.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,453.0 | 998.0 | 3.46× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,397.5 | 691.5 | 3.47× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,430.9 | 412.4 | 3.47× faster |
| integer operator.positive | 1,024 elements, int64 | 643.3 | 185.4 | 3.47× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,427.8 | 411.3 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,812.5 | 3,402.0 | 3.47× faster |
| Arguments: index range | 8 × 3, float64 | 2,136.7 | 615.1 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,756.0 | 3,096.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,642.0 | 3,348.0 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,975.0 | 3,719.0 | 3.49× faster |
| isposinf | 1,024 elements | 2,177.6 | 624.0 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,261.5 | 1,794.0 | 3.49× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,025.0 | 5,443.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,130.5 | 1,752.5 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,679.0 | 3,049.5 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,737.0 | 3,066.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,616.5 | 1,317.0 | 3.51× faster |
| full | 1,024 elements | 1,057.8 | 301.7 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,041.5 | 3,718.0 | 3.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,848.5 | 1,382.0 | 3.51× faster |
| linspace: endpoint=False | 512 samples | 4,457.4 | 1,270.5 | 3.51× faster |
| cross | 1,024 × 3 | 22,656.5 | 6,454.7 | 3.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,619.0 | 1,031.0 | 3.51× faster |
| eye | 32 × 32 | 1,475.3 | 419.8 | 3.51× faster |
| sin out | 512 elements | 4,011.4 | 1,140.8 | 3.52× faster |
| trace | 1 × 3 | 1,019.0 | 289.1 | 3.52× faster |
| nanmax | 1,024 elements, finite/NaN | 3,031.2 | 859.1 | 3.53× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,005.5 | 5,950.0 | 3.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 671.5 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,399.5 | 3,786.5 | 3.54× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,581.5 | 5,523.0 | 3.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,520.5 | 1,275.0 | 3.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,113.5 | 1,722.5 | 3.55× faster |
| sin | 1,024 elements | 6,809.5 | 1,918.2 | 3.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,387.0 | 671.5 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,816.0 | 1,353.5 | 3.56× faster |
| stack | 3 elements | 1,834.3 | 514.8 | 3.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,230.3 | 625.5 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,418.0 | 1,237.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,491.0 | 1,256.5 | 3.57× faster |
| take | 1,024 elements | 2,289.0 | 640.4 | 3.57× faster |
| logical or | 1,024 elements | 1,614.7 | 451.4 | 3.58× faster |
| Arguments: fromiter count | 512 Python integers | 10,286.2 | 2,874.5 | 3.58× faster |
| linalg.norm | 1,024 elements | 1,122.9 | 313.7 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,044.0 | 1,408.5 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,594.0 | 7,698.5 | 3.58× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,225.8 | 899.7 | 3.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,469.5 | 5,986.5 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,801.5 | 1,058.5 | 3.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,514.0 | 1,256.0 | 3.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,926.0 | 5,543.0 | 3.59× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,267.5 | 630.5 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,539.0 | 1,262.0 | 3.60× faster |
| Output reuse: cos | 512 × 3, float64 | 10,710.9 | 2,973.8 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,538.0 | 1,259.5 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,476.0 | 1,240.5 | 3.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,553.0 | 1,260.5 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,825.0 | 6,035.0 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,596.5 | 1,547.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,750.5 | 1,036.0 | 3.62× faster |
| Output reuse: minimum | 8 × 3, float64 | 682.0 | 188.3 | 3.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,635.5 | 1,552.5 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,655.5 | 1,282.0 | 3.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,553.0 | 1,253.0 | 3.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,594.5 | 1,534.0 | 3.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,551.5 | 1,246.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,447.0 | 3,407.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,248.5 | 3,351.5 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,507.5 | 3,416.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,756.5 | 1,025.5 | 3.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,365.0 | 3,374.0 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,885.0 | 1,060.0 | 3.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,426.8 | 388.3 | 3.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,277.0 | 619.0 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,754.0 | 5,361.5 | 3.68× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,178.5 | 319.7 | 3.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 325.0 | 3.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,289.5 | 619.5 | 3.70× faster |
| Output reuse: maximum | 8 × 3, float64 | 685.5 | 185.4 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,513.0 | 1,487.5 | 3.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,703.0 | 1,538.5 | 3.71× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,000.1 | 538.2 | 3.72× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,323.5 | 625.0 | 3.72× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,407.8 | 645.5 | 3.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,694.0 | 5,814.5 | 3.73× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,190.7 | 318.6 | 3.74× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,203.0 | 857.0 | 3.74× faster |
| 2D vector addition | indexed row, tuple as right operand | 833.1 | 222.7 | 3.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,699.2 | 988.0 | 3.74× faster |
| Output reuse: positive | 512 × 3, float64 | 1,009.9 | 269.7 | 3.74× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,479.5 | 661.0 | 3.75× faster |
| cos | 1,024 elements | 7,603.2 | 2,026.0 | 3.75× faster |
| expand dims | 3 elements | 1,258.7 | 335.4 | 3.75× faster |
| Array method: any | 3 elements | 1,185.2 | 315.7 | 3.75× faster |
| int64 | scalar 1,024 | 312.6 | 83.2 | 3.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,481.0 | 1,458.5 | 3.76× faster |
| Array protocol: iter | 1,024 int64 elements | 28,948.0 | 7,698.2 | 3.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,125.5 | 564.0 | 3.77× faster |
| int64 | scalar 3 | 311.8 | 82.7 | 3.77× faster |
| around | 1,024 elements | 1,388.7 | 368.3 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 814.6 | 215.7 | 3.78× faster |
| intp | scalar 1,024 | 313.0 | 82.8 | 3.78× faster |
| intp | scalar 3 | 312.8 | 82.7 | 3.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 832.2 | 220.0 | 3.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,687.1 | 974.5 | 3.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,620.5 | 427.7 | 3.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,606.8 | 423.6 | 3.79× faster |
| Output reuse: sin | 512 × 3, float64 | 10,369.2 | 2,727.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,943.0 | 1,299.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,717.5 | 450.5 | 3.81× faster |
| argwhere | 1,024 elements | 5,228.3 | 1,370.1 | 3.82× faster |
| expand dims | 1,024 elements | 1,277.7 | 334.5 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,373.0 | 1,667.5 | 3.82× faster |
| ravel multi index | 3 elements | 1,002.9 | 262.4 | 3.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,183.0 | 571.0 | 3.82× faster |
| fromiter | 1,024 elements | 19,972.9 | 5,218.3 | 3.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 840.6 | 219.2 | 3.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,259.0 | 328.0 | 3.84× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,523.0 | 396.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,132.0 | 1,852.0 | 3.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,009.0 | 1,555.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,351.5 | 608.0 | 3.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,371.5 | 354.5 | 3.87× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,897.0 | 489.3 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,344.5 | 1,635.5 | 3.88× faster |
| clip | 1,024 elements | 2,286.6 | 588.5 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,981.5 | 1,281.5 | 3.89× faster |
| Output reuse: tan | 512 × 3, float64 | 11,205.1 | 2,881.4 | 3.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,177.0 | 559.5 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,876.5 | 1,252.5 | 3.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 678.7 | 174.3 | 3.89× faster |
| Output reuse: equal | 8 × 3, float64 | 665.6 | 170.9 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,116.0 | 1,312.5 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 849.0 | 217.8 | 3.90× faster |
| round | 1,024 elements | 1,238.1 | 317.6 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 845.2 | 216.8 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 952.1 | 243.3 | 3.91× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 736.0 | 188.0 | 3.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,011.5 | 1,276.0 | 3.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,416.5 | 615.0 | 3.93× faster |
| tan | 1,024 elements | 8,139.3 | 2,069.7 | 3.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,085.0 | 5,358.5 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,107.5 | 535.0 | 3.94× faster |
| 3D vector addition | indexed row, tuple as right operand | 884.8 | 224.5 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 838.8 | 212.8 | 3.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 662.8 | 167.9 | 3.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,066.0 | 1,029.5 | 3.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,730.0 | 944.0 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 874.5 | 221.3 | 3.95× faster |
| Output reuse: less | 8 × 3, float64 | 676.4 | 171.1 | 3.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,513.0 | 5,188.0 | 3.95× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,295.0 | 579.5 | 3.96× faster |
| Output reuse: greater | 8 × 3, float64 | 675.1 | 170.4 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,388.0 | 3.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,001.0 | 1,261.5 | 3.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,920.0 | 1,241.0 | 3.96× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,358.0 | 594.0 | 3.97× faster |
| identity | 2 × 2 | 1,422.8 | 358.2 | 3.97× faster |
| outer | 1,024 elements | 12,301.0 | 3,093.8 | 3.98× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,870.0 | 973.0 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.5 | 355.5 | 3.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,585.5 | 4,915.0 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 864.8 | 216.9 | 3.99× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,041.5 | 261.0 | 3.99× faster |
| 3D vector addition | indexed row, tuple as left operand | 896.2 | 224.1 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,938.5 | 984.5 | 4.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 676.0 | 168.9 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,096.5 | 1,023.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,491.5 | 1,371.0 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 888.4 | 221.7 | 4.01× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 891.0 | 221.5 | 4.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,658.0 | 1,405.0 | 4.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,061.0 | 1,254.0 | 4.04× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,458.0 | 609.0 | 4.04× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,310.5 | 572.0 | 4.04× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,246.0 | 556.0 | 4.04× faster |
| amax | 1,024 elements | 1,432.2 | 353.9 | 4.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,178.2 | 291.1 | 4.05× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,461.8 | 1,348.5 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,145.2 | 282.5 | 4.05× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,204.5 | 297.0 | 4.06× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.0 | 339.5 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,014.0 | 1,729.0 | 4.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,102.0 | 1,256.5 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,124.0 | 523.0 | 4.06× faster |
| broadcast shapes | 3 elements | 1,120.2 | 275.4 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,333.0 | 573.5 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.5 | 269.0 | 4.07× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 850.4 | 209.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,232.0 | 548.5 | 4.07× faster |
| Array protocol: iter | 3 int64 elements | 574.5 | 141.1 | 4.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,641.0 | 5,314.0 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,318.5 | 569.0 | 4.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 890.8 | 218.5 | 4.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,242.5 | 5,205.5 | 4.08× faster |
| broadcast shapes | 1,024 elements | 1,126.0 | 275.7 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,684.4 | 2,368.1 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,453.0 | 355.0 | 4.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,426.0 | 4,986.5 | 4.10× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,312.0 | 320.0 | 4.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,175.0 | 1,015.5 | 4.11× faster |
| ones | 1,024 elements | 1,069.4 | 259.9 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,508.0 | 609.5 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,651.5 | 885.5 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,221.0 | 538.0 | 4.13× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 889.0 | 215.1 | 4.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,047.0 | 1,221.0 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 883.4 | 213.5 | 4.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,887.7 | 697.3 | 4.14× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,007.0 | 484.3 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,361.0 | 569.5 | 4.15× faster |
| amin | 1,024 elements | 1,462.2 | 351.9 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,177.6 | 283.2 | 4.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,466.0 | 1,555.0 | 4.16× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,079.5 | 259.5 | 4.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.0 | 260.0 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,344.5 | 562.5 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,273.0 | 544.0 | 4.18× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,642.5 | 632.0 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,245.5 | 1,253.5 | 4.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,169.5 | 995.0 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,445.0 | 582.5 | 4.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.5 | 260.5 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,403.5 | 571.5 | 4.21× faster |
| vecdot | 3 elements | 661.9 | 157.2 | 4.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,698.0 | 5,152.0 | 4.21× faster |
| Output reuse: sum | 512 × 3, float64 | 8,814.3 | 2,088.6 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,319.0 | 312.5 | 4.22× faster |
| fabs | 1,024 elements | 1,764.8 | 417.5 | 4.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,564.0 | 1,315.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 4,983.0 | 1,177.5 | 4.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,848.4 | 436.6 | 4.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,354.5 | 319.0 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,505.5 | 1,060.5 | 4.25× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,941.3 | 3,044.9 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,407.5 | 331.0 | 4.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,960.5 | 5,158.0 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,227.5 | 523.0 | 4.26× faster |
| meshgrid | two 32-element vectors | 12,245.6 | 2,874.7 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,672.5 | 1,564.0 | 4.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 898.5 | 210.5 | 4.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,850.0 | 433.2 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,375.5 | 322.0 | 4.27× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,222.5 | 520.0 | 4.27× faster |
| in-place bitwise xor | 1,024 elements | 1,145.5 | 268.0 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,348.0 | 315.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,058.0 | 1,181.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,151.0 | 1,202.5 | 4.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,206.5 | 281.5 | 4.29× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,914.3 | 2,311.4 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,327.5 | 542.0 | 4.29× faster |
| full | 3 elements | 728.4 | 169.3 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,418.5 | 562.0 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,335.5 | 310.0 | 4.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,243.5 | 520.5 | 4.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,386.0 | 321.5 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,510.0 | 1,278.0 | 4.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,382.5 | 782.5 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,379.0 | 550.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,242.5 | 518.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,222.5 | 1,204.5 | 4.34× faster |
| identity | 32 × 32 | 1,940.8 | 447.6 | 4.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,475.5 | 1,032.0 | 4.34× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,085.0 | 250.0 | 4.34× faster |
| full like | 3 elements | 934.4 | 214.6 | 4.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,764.5 | 864.5 | 4.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,820.8 | 647.4 | 4.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,592.0 | 822.5 | 4.37× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 873.5 | 200.0 | 4.37× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,775.0 | 1,548.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,593.5 | 592.5 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,473.5 | 565.0 | 4.38× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 862.5 | 197.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,520.5 | 575.5 | 4.38× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 919.5 | 209.5 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,286.5 | 520.5 | 4.39× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,488.5 | 566.0 | 4.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,436.0 | 326.5 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,855.5 | 4,965.0 | 4.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,847.7 | 645.4 | 4.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,355.4 | 760.0 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 19,840.5 | 4,493.0 | 4.42× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,360.5 | 308.0 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,354.0 | 985.5 | 4.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,782.5 | 1,534.5 | 4.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,846.5 | 1,772.5 | 4.43× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,017.4 | 906.9 | 4.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.5 | 315.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,222.5 | 500.0 | 4.45× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,356.5 | 304.5 | 4.45× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,270.5 | 285.0 | 4.46× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,387.5 | 535.5 | 4.46× faster |
| interp | 1,024 elements | 7,359.0 | 1,649.3 | 4.46× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,522.0 | 565.0 | 4.46× faster |
| linalg.det | 32 × 32 | 9,538.3 | 2,136.7 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 4,948.5 | 1,107.5 | 4.47× faster |
| in-place bitwise or | 1,024 elements | 1,131.0 | 253.0 | 4.47× faster |
| positive | 1,024 elements | 839.3 | 187.6 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.5 | 558.0 | 4.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,723.5 | 1,722.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,498.0 | 557.0 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,470.0 | 550.5 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,093.0 | 243.5 | 4.49× faster |
| Output reuse: right shift | 8 × 3, int64 | 768.5 | 171.2 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,354.5 | 524.5 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,485.0 | 553.5 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,099.0 | 1,135.5 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.5 | 245.0 | 4.49× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 894.0 | 199.0 | 4.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,096.5 | 244.0 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,353.0 | 523.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,341.5 | 520.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,373.5 | 527.0 | 4.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 751.7 | 166.9 | 4.50× faster |
| Array method: any | 1,024 elements | 1,447.7 | 321.3 | 4.51× faster |
| Output reuse: std | 512 × 3, float64 | 29,443.2 | 6,534.0 | 4.51× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,395.5 | 531.5 | 4.51× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,327.0 | 515.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,031.0 | 1,113.5 | 4.52× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,346.0 | 297.5 | 4.52× faster |
| integer power | 1,024 elements, int64 | 2,385.8 | 526.6 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,407.5 | 531.0 | 4.53× faster |
| count nonzero | 1,024 elements | 791.9 | 174.6 | 4.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,285.0 | 4,470.0 | 4.54× faster |
| determinant | 32 × 32 | 9,549.7 | 2,103.1 | 4.54× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,503.0 | 551.0 | 4.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,279.5 | 942.0 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,236.5 | 492.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,297.0 | 1,164.5 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,378.0 | 522.5 | 4.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,273.0 | 499.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,396.0 | 526.0 | 4.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,533.0 | 556.0 | 4.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,218.0 | 925.5 | 4.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 512.0 | 4.56× faster |
| Output reuse: left shift | 8 × 3, int64 | 758.1 | 166.3 | 4.56× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 942.3 | 206.7 | 4.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,305.0 | 286.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,891.5 | 4,577.5 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,892.5 | 4,575.5 | 4.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,741.0 | 1,257.0 | 4.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.5 | 239.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,281.5 | 1,155.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,291.5 | 1,157.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,291.5 | 500.5 | 4.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,460.0 | 537.0 | 4.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,525.0 | 987.5 | 4.58× faster |
| broadcast to | 1,024 elements | 2,114.9 | 461.3 | 4.58× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,528.5 | 551.5 | 4.58× faster |
| in-place bitwise and | 1,024 elements | 1,148.5 | 250.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,077.5 | 235.0 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,816.5 | 1,268.5 | 4.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,132.5 | 2,640.0 | 4.60× faster |
| Output reuse: var | 512 × 3, float64 | 28,283.6 | 6,153.9 | 4.60× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,403.5 | 522.5 | 4.60× faster |
| integer pow | 1,024 elements, int64 | 2,416.9 | 525.4 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,081.5 | 235.0 | 4.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,507.5 | 544.5 | 4.61× faster |
| broadcast to | 3 elements | 2,123.0 | 460.8 | 4.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.5 | 237.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,033.5 | 1,090.5 | 4.62× faster |
| 2D vector addition | existing row, tuple as right operand | 690.6 | 149.6 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,291.5 | 496.0 | 4.62× faster |
| bincount | 1,024 elements | 1,285.1 | 278.1 | 4.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,766.0 | 814.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,501.0 | 540.5 | 4.63× faster |
| 2D vector addition | existing row, tuple as left operand | 690.7 | 149.2 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,130.5 | 5,856.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,642.0 | 570.0 | 4.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,381.2 | 729.3 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,606.5 | 562.0 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,102.0 | 237.5 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,415.0 | 5,901.0 | 4.65× faster |
| nonzero | 1,024 elements | 2,885.4 | 620.4 | 4.65× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,195.5 | 257.0 | 4.65× faster |
| Output reuse: radians | 512 × 3, float64 | 2,405.6 | 516.9 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 564.0 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,746.5 | 4,455.0 | 4.66× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,897.6 | 835.7 | 4.66× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,291.5 | 276.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,336.5 | 500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,414.0 | 515.5 | 4.68× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,389.0 | 509.0 | 4.69× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,525.0 | 537.5 | 4.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,271.5 | 1,121.0 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,298.0 | 488.5 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,953.5 | 1,052.0 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 675.6 | 143.4 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,529.0 | 536.5 | 4.71× faster |
| 3D vector addition | existing row, tuple as right operand | 722.7 | 153.3 | 4.71× faster |
| flatnonzero | 1,024 elements | 3,369.4 | 713.7 | 4.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,705.5 | 996.5 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,143.5 | 5,536.0 | 4.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,277.5 | 4,502.5 | 4.73× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,401.0 | 1,565.0 | 4.73× faster |
| where | 3 elements | 827.3 | 174.9 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,402.0 | 507.0 | 4.74× faster |
| integer operator.power | 1,024 elements, int64 | 2,454.0 | 517.9 | 4.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,370.8 | 710.6 | 4.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,337.5 | 4,497.5 | 4.74× faster |
| 2D vector subtraction | existing row, tuple as left operand | 699.2 | 147.3 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 698.1 | 147.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,405.5 | 927.5 | 4.75× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 781.0 | 164.4 | 4.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,419.0 | 927.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,234.5 | 1,097.5 | 4.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,829.8 | 593.3 | 4.77× faster |
| Arguments: std correction | 512 × 3, float64 | 29,446.8 | 6,170.6 | 4.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,788.5 | 1,211.5 | 4.78× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 779.2 | 163.0 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,099.5 | 230.0 | 4.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,279.5 | 5,495.5 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 693.2 | 144.9 | 4.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,890.0 | 1,230.0 | 4.79× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,009.1 | 1,254.8 | 4.79× faster |
| 3D vector addition | existing row, tuple as left operand | 724.1 | 151.0 | 4.80× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,764.2 | 6,206.0 | 4.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,183.5 | 4,414.5 | 4.80× faster |
| matmul | 3 elements | 782.6 | 162.9 | 4.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,072.0 | 1,055.0 | 4.81× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,792.0 | 6,195.5 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,453.0 | 510.0 | 4.81× faster |
| ones like | 1,024 elements | 1,414.3 | 293.9 | 4.81× faster |
| repeat | 3 elements | 937.1 | 194.2 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,263.5 | 1,090.5 | 4.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 711.3 | 147.3 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 685.8 | 141.9 | 4.83× faster |
| unique: return index | 512 elements | 14,550.2 | 3,009.0 | 4.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,674.5 | 1,792.5 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,139.0 | 235.0 | 4.85× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,877.0 | 5,956.4 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,545.5 | 525.0 | 4.85× faster |
| interp.unordered | 1,024 elements | 61,499.5 | 12,657.9 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,481.0 | 510.5 | 4.86× faster |
| prod | 1,024 elements | 2,380.6 | 489.7 | 4.86× faster |
| Arguments: var correction | 512 × 3, float64 | 28,708.5 | 5,900.5 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 731.1 | 150.2 | 4.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,105.0 | 1,664.5 | 4.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,597.5 | 944.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,113.0 | 1,048.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,249.5 | 461.0 | 4.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 730.2 | 149.5 | 4.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 681.8 | 139.5 | 4.89× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,194.0 | 244.0 | 4.89× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,699.1 | 5,859.3 | 4.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,462.0 | 909.5 | 4.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 728.6 | 148.3 | 4.91× faster |
| array split | 1,024 elements | 5,824.8 | 1,184.3 | 4.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,765.5 | 967.5 | 4.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,162.5 | 1,657.0 | 4.93× faster |
| Output reuse: stack | 512 × 3, float64 | 7,273.7 | 1,475.7 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,473.5 | 501.5 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,224.5 | 450.0 | 4.94× faster |
| radians | 1,024 elements | 1,760.7 | 354.2 | 4.97× faster |
| zeros like: dtype=bool | 8 elements | 1,043.5 | 209.3 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,415.5 | 482.0 | 5.01× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,208.1 | 1,038.7 | 5.01× faster |
| repeat | 1,024 elements | 2,947.8 | 587.9 | 5.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,637.2 | 1,719.0 | 5.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 711.6 | 141.5 | 5.03× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,393.0 | 475.5 | 5.03× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,719.5 | 937.0 | 5.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,003.0 | 1,588.5 | 5.04× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,424.0 | 480.5 | 5.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,656.5 | 1,715.0 | 5.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,976.0 | 984.0 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 735.5 | 145.4 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,459.0 | 485.5 | 5.06× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,664.0 | 525.6 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,426.5 | 478.5 | 5.07× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,238.8 | 1,032.9 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,427.5 | 478.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,306.0 | 454.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,449.5 | 481.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,504.0 | 883.5 | 5.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,973.5 | 975.5 | 5.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,426.0 | 475.5 | 5.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,830.5 | 1,142.5 | 5.10× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,198.1 | 430.4 | 5.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,469.5 | 483.5 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,120.0 | 1,587.5 | 5.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,348.5 | 457.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,470.0 | 480.5 | 5.14× faster |
| outer | 3 elements | 1,757.0 | 340.6 | 5.16× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,489.0 | 1,255.5 | 5.17× faster |
| deg2rad | 1,024 elements | 1,758.8 | 340.1 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,366.0 | 457.0 | 5.18× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,573.5 | 497.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,552.5 | 877.5 | 5.19× faster |
| array split | 3 elements | 5,061.2 | 972.8 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,396.0 | 459.5 | 5.21× faster |
| split | 1,024 elements | 6,417.8 | 1,227.3 | 5.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,080.5 | 971.5 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,748.5 | 906.5 | 5.24× faster |
| Array method: sum | 3 elements | 536.0 | 102.3 | 5.24× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,126.0 | 5.24× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,022.9 | 767.0 | 5.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,476.0 | 471.0 | 5.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,902.3 | 930.6 | 5.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,256.0 | 427.5 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,447.5 | 462.5 | 5.29× faster |
| zeros like: dtype=float | 8 elements | 1,027.1 | 193.8 | 5.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,674.0 | 881.0 | 5.31× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,526.2 | 1,795.5 | 5.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,334.0 | 439.5 | 5.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,377.5 | 447.5 | 5.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,191.5 | 7,748.5 | 5.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,295.0 | 431.5 | 5.32× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,257.5 | 424.0 | 5.32× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,967.5 | 932.5 | 5.33× faster |
| zeros like: dtype=int | 8 elements | 1,026.4 | 192.4 | 5.33× faster |
| arctan2 | 1,024 elements | 16,690.5 | 3,123.4 | 5.34× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,423.5 | 453.0 | 5.35× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,282.3 | 239.3 | 5.36× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,483.5 | 463.0 | 5.36× faster |
| sinh | 1,024 elements | 13,898.3 | 2,589.4 | 5.37× faster |
| meshgrid | two 3-element vectors | 11,007.2 | 2,050.4 | 5.37× faster |
| zeros like: dtype=bool | 512 elements | 1,124.7 | 208.8 | 5.39× faster |
| array | 1,024 elements | 29,973.2 | 5,559.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,390.5 | 443.0 | 5.40× faster |
| Array protocol: repr | 1,024 int64 elements | 29,462.6 | 5,455.8 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,239.0 | 413.5 | 5.41× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,388.0 | 441.0 | 5.41× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,181.2 | 587.2 | 5.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,744.0 | 874.5 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 773.7 | 142.1 | 5.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,335.0 | 427.0 | 5.47× faster |
| Output reuse: mean | 512 × 3, float64 | 11,350.9 | 2,075.6 | 5.47× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,360.0 | 431.5 | 5.47× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,255.0 | 412.0 | 5.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,545.0 | 830.0 | 5.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,320.5 | 423.5 | 5.48× faster |
| Arguments: interp period | 8 elements | 9,062.1 | 1,649.9 | 5.49× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,735.1 | 861.6 | 5.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,121.0 | 931.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,355.0 | 428.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,311.5 | 420.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,291.5 | 414.5 | 5.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,326.5 | 782.0 | 5.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,662.0 | 842.0 | 5.54× faster |
| argsort | 3 elements, non-monotonic | 1,134.9 | 204.6 | 5.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,364.5 | 424.0 | 5.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,339.0 | 778.0 | 5.58× faster |
| searchsorted | 3 elements | 932.4 | 166.8 | 5.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,756.0 | 7,278.5 | 5.60× faster |
| Array method: mean | 1,024 elements | 2,443.7 | 433.2 | 5.64× faster |
| split | 3 elements | 5,783.5 | 1,024.7 | 5.64× faster |
| operator.matmul | 3 elements | 733.7 | 129.8 | 5.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,753.5 | 838.5 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,574.5 | 805.0 | 5.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,026.0 | 1,411.5 | 5.69× faster |
| Output reuse: round | 8 × 3, float64 | 933.4 | 163.9 | 5.69× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,317.7 | 2,161.0 | 5.70× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,624.4 | 985.9 | 5.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,310.0 | 755.0 | 5.71× faster |
| around | 3 elements | 998.2 | 174.6 | 5.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,292.0 | 1,098.5 | 5.73× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,872.8 | 499.8 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 7,930.5 | 1,377.0 | 5.76× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,095.0 | 3,655.9 | 5.77× faster |
| zeros like: dtype=int | 512 elements | 1,317.2 | 227.4 | 5.79× faster |
| Array method: all | 3 elements | 1,005.0 | 173.4 | 5.80× faster |
| zeros like: dtype=float | 512 elements | 1,312.5 | 226.1 | 5.80× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,622.6 | 2,002.1 | 5.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,166.5 | 1,398.0 | 5.84× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,221.5 | 1,064.5 | 5.84× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,422.7 | 414.0 | 5.85× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 7,889.0 | 1,345.0 | 5.87× faster |
| in-place bitwise xor | 3 elements | 864.0 | 146.5 | 5.90× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,562.2 | 2,124.6 | 5.91× faster |
| Output reuse: take | 512 × 3, float64 | 3,496.2 | 591.1 | 5.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,824.0 | 812.5 | 5.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,897.5 | 654.0 | 5.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,529.5 | 1,428.8 | 5.97× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,189.5 | 365.4 | 5.99× faster |
| in-place mod | 3 elements | 901.0 | 150.0 | 6.01× faster |
| in-place left shift | 3 elements | 856.0 | 142.0 | 6.03× faster |
| in-place right shift | 3 elements | 866.5 | 143.5 | 6.04× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,626.5 | 600.5 | 6.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,863.0 | 1,136.0 | 6.04× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,647.9 | 437.3 | 6.06× faster |
| argmax | 3 elements | 915.7 | 150.3 | 6.09× faster |
| argmin | 3 elements | 907.5 | 148.8 | 6.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,778.0 | 1,108.5 | 6.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,401.3 | 2,987.7 | 6.16× faster |
| in-place bitwise or | 3 elements | 879.0 | 142.5 | 6.17× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,377.3 | 1,510.1 | 6.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,681.4 | 431.8 | 6.21× faster |
| in-place bitwise and | 3 elements | 886.5 | 141.0 | 6.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,232.0 | 355.0 | 6.29× faster |
| isclose | 1,024 elements | 17,819.7 | 2,817.1 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,698.0 | 582.5 | 6.35× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,728.3 | 271.7 | 6.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,642.5 | 571.5 | 6.37× faster |
| 2D vector cross product | pre-existing rows | 444.5 | 69.7 | 6.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.5 | 371.5 | 6.39× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,348.5 | 366.5 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,856.5 | 1,069.5 | 6.41× faster |
| inner | 3 elements | 756.2 | 117.5 | 6.44× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,175.4 | 804.1 | 6.44× faster |
| hstack | 3 elements | 1,260.9 | 195.7 | 6.44× faster |
| interp.periodic | 3 elements | 9,639.5 | 1,493.2 | 6.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,205.9 | 649.9 | 6.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,184.8 | 954.2 | 6.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,587.5 | 10,370.5 | 6.52× faster |
| sum | 1,024 elements | 1,551.0 | 236.2 | 6.57× faster |
| ptp | 3 elements | 1,980.9 | 300.9 | 6.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,040.9 | 10,318.0 | 6.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,770.5 | 1,174.0 | 6.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,747.5 | 5,549.7 | 6.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,526.9 | 529.5 | 6.66× faster |
| Output reuse: sum | 8 × 3, float64 | 1,829.4 | 274.1 | 6.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,959.9 | 4,038.3 | 6.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,753.5 | 1,160.5 | 6.68× faster |
| round | 3 elements | 885.0 | 132.4 | 6.68× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,265.0 | 337.5 | 6.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,747.5 | 408.0 | 6.73× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,859.6 | 274.8 | 6.77× faster |
| ravel multi index | 1,024 elements | 5,799.0 | 856.0 | 6.77× faster |
| zeros like | 1,024 elements | 1,239.8 | 181.9 | 6.82× faster |
| indices | 2 × 2 | 2,205.7 | 322.5 | 6.84× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,396.5 | 349.5 | 6.86× faster |
| Array method: mean | 3 elements | 2,087.2 | 304.1 | 6.86× faster |
| linspace | 1,024 elements | 5,188.0 | 755.4 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,876.0 | 418.5 | 6.87× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,213.0 | 608.8 | 6.92× faster |
| mod | 1,024 elements | 8,128.7 | 1,174.4 | 6.92× faster |
| remainder | 1,024 elements | 8,121.2 | 1,173.3 | 6.92× faster |
| ones like | 3 elements | 1,123.4 | 161.8 | 6.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,035.5 | 1,298.8 | 6.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,295.5 | 329.0 | 6.98× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,414.3 | 202.3 | 6.99× faster |
| Output reuse: amin | 512 × 3, float64 | 18,761.1 | 2,677.4 | 7.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,253.0 | 318.0 | 7.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,499.0 | 352.0 | 7.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,845.0 | 400.5 | 7.10× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,443.0 | 343.0 | 7.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,380.4 | 609.2 | 7.19× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,689.5 | 2,454.0 | 7.21× faster |
| ones | 3 elements | 800.6 | 111.0 | 7.21× faster |
| Output reuse: take | 8 × 3, float64 | 1,490.4 | 206.1 | 7.23× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,776.6 | 245.2 | 7.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,099.0 | 289.5 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,371.5 | 327.0 | 7.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,225.0 | 305.5 | 7.28× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,239.2 | 580.1 | 7.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,239.5 | 305.0 | 7.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,447.5 | 1,559.0 | 7.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 320.5 | 7.35× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,656.1 | 8,499.4 | 7.37× faster |
| tile | 1,024 elements | 3,069.0 | 415.1 | 7.39× faster |
| nansum | 1,024 elements, finite/NaN | 7,498.4 | 1,008.0 | 7.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,676.0 | 359.0 | 7.45× faster |
| allclose | 1,024 elements | 19,467.7 | 2,604.5 | 7.47× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,949.5 | 8,511.5 | 7.51× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,649.7 | 219.3 | 7.52× faster |
| Output reuse: prod | 8 × 3, float64 | 1,806.8 | 239.6 | 7.54× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,494.5 | 330.5 | 7.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,768.0 | 366.0 | 7.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,212.0 | 291.0 | 7.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,731.6 | 621.2 | 7.62× faster |
| clip | 3 elements | 1,723.0 | 226.0 | 7.62× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,638.6 | 214.2 | 7.65× faster |
| zeros like | 3 elements | 915.8 | 119.4 | 7.67× faster |
| isneginf | 3 elements | 1,199.4 | 155.6 | 7.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,109.5 | 1,050.0 | 7.72× faster |
| Output reuse: amin | 8 × 3, float64 | 2,088.3 | 269.2 | 7.76× faster |
| Output reuse: amax | 8 × 3, float64 | 2,057.5 | 264.9 | 7.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,301.0 | 296.0 | 7.77× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,324.0 | 297.5 | 7.81× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,812.0 | 4,062.7 | 7.83× faster |
| cumsum | 3 elements | 1,425.6 | 181.5 | 7.85× faster |
| random.uniform | 3 elements | 1,725.2 | 219.5 | 7.86× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,686.0 | 2,758.5 | 7.86× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,393.7 | 177.2 | 7.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,381.5 | 302.5 | 7.87× faster |
| Output reuse: all | 8 × 3, float64 | 1,857.9 | 235.7 | 7.88× faster |
| var | 1,024 elements | 10,351.9 | 1,310.0 | 7.90× faster |
| 2D vector dot product | pre-existing rows | 541.5 | 68.5 | 7.91× faster |
| 3D vector dot product | pre-existing rows | 541.8 | 68.5 | 7.91× faster |
| dot | 3 elements | 543.1 | 68.5 | 7.93× faster |
| Arguments: unique options | 512 elements | 31,191.0 | 3,913.5 | 7.97× faster |
| std | 1,024 elements | 10,874.2 | 1,361.2 | 7.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,366.5 | 296.0 | 7.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,463.0 | 308.0 | 8.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,136.0 | 2,517.5 | 8.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,315.5 | 288.0 | 8.04× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,327.5 | 288.0 | 8.08× faster |
| unique: return index | 8 elements | 4,689.7 | 580.0 | 8.09× faster |
| Output reuse: amax | 512 × 3, float64 | 18,755.1 | 2,311.5 | 8.11× faster |
| Output reuse: any | 8 × 3, float64 | 1,883.4 | 232.1 | 8.11× faster |
| operator.divmod | 1,024 elements | 10,102.2 | 1,243.9 | 8.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,139.5 | 383.0 | 8.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,462.5 | 298.5 | 8.25× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,544.2 | 1,033.8 | 8.26× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,740.0 | 572.6 | 8.28× faster |
| integer divmod | 1,024 elements, int64 | 10,057.8 | 1,213.1 | 8.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,439.0 | 294.0 | 8.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,444.0 | 294.0 | 8.31× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,238.0 | 148.7 | 8.33× faster |
| linspace: dtype=int64 | 8 samples | 5,501.8 | 660.1 | 8.33× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,818.6 | 2,374.0 | 8.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,841.6 | 579.1 | 8.36× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,306.5 | 273.5 | 8.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,193.5 | 377.5 | 8.46× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,447.0 | 3,236.5 | 8.48× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,176.0 | 256.5 | 8.48× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,627.6 | 191.7 | 8.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,004.8 | 2,939.9 | 8.51× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,843.0 | 333.5 | 8.52× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,183.5 | 256.0 | 8.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,141.5 | 367.5 | 8.55× faster |
| prod | 3 elements | 1,298.5 | 151.7 | 8.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,231.5 | 260.5 | 8.57× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,583.2 | 650.6 | 8.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,891.0 | 335.0 | 8.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,953.0 | 342.0 | 8.63× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,637.4 | 189.2 | 8.65× faster |
| diagflat | 32 elements | 4,568.4 | 527.8 | 8.66× faster |
| mean | 1,024 elements | 2,734.9 | 315.3 | 8.67× faster |
| cumprod | 3 elements | 1,214.7 | 139.7 | 8.70× faster |
| any | 3 elements | 1,840.6 | 211.6 | 8.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,866.0 | 325.0 | 8.82× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,812.3 | 544.4 | 8.84× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,303.0 | 260.5 | 8.84× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,498.0 | 3,331.5 | 8.85× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,748.7 | 1,436.4 | 8.88× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,791.4 | 201.8 | 8.88× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,252.0 | 253.5 | 8.88× faster |
| linalg.det | 3 × 3 | 2,325.0 | 260.8 | 8.91× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,307.5 | 257.5 | 8.96× faster |
| 2D vector squared length | pre-existing rows | 574.1 | 64.0 | 8.97× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,534.0 | 1,730.5 | 8.98× faster |
| linspace: dtype=float64 | 8 samples | 4,685.4 | 521.9 | 8.98× faster |
| squared length | 3 elements | 575.5 | 64.1 | 8.98× faster |
| determinant | 3 × 3 | 2,346.7 | 261.0 | 8.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,526.4 | 2,162.2 | 9.03× faster |
| 3D vector squared length | pre-existing rows | 577.6 | 63.9 | 9.04× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,297.0 | 252.0 | 9.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,756.4 | 2,152.1 | 9.18× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,876.9 | 2,164.5 | 9.18× faster |
| linspace: dtype=bool | 8 samples | 5,182.4 | 560.4 | 9.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,922.4 | 2,257.6 | 9.27× faster |
| linspace: endpoint=False | 8 samples | 3,708.0 | 399.7 | 9.28× faster |
| diagflat | 3 elements | 4,028.2 | 432.8 | 9.31× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,545.3 | 272.2 | 9.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,258.0 | 3,008.0 | 9.39× faster |
| Output reuse: all | 512 × 3, float64 | 8,319.5 | 879.7 | 9.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,887.0 | 1,573.5 | 9.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,232.0 | 1,589.0 | 9.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,254.5 | 1,587.5 | 9.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,296.5 | 1,571.0 | 9.74× faster |
| Output reuse: prod | 512 × 3, float64 | 8,539.3 | 870.9 | 9.81× faster |
| isposinf | 3 elements | 1,543.3 | 156.3 | 9.87× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,777.4 | 179.4 | 9.91× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,975.7 | 195.3 | 10.12× faster |
| linspace: retstep=True | 8 samples | 4,314.5 | 425.5 | 10.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,565.7 | 350.1 | 10.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,322.5 | 1,503.0 | 10.19× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,175.9 | 598.6 | 10.32× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,572.8 | 152.0 | 10.35× faster |
| any | 1,024 elements | 2,222.2 | 211.8 | 10.49× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,667.4 | 343.6 | 10.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,027.0 | 1,116.5 | 10.77× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,896.0 | 267.3 | 10.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,947.9 | 271.7 | 10.85× faster |
| amin | 3 elements | 1,210.9 | 111.5 | 10.86× faster |
| sum | 3 elements | 1,244.2 | 114.0 | 10.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,982.0 | 1,092.5 | 10.97× faster |
| amax | 3 elements | 1,221.6 | 111.0 | 11.01× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,865.3 | 259.9 | 11.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,886.0 | 1,052.5 | 11.29× faster |
| unravel index | 1,024 elements | 15,559.8 | 1,362.3 | 11.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,040.0 | 1,054.0 | 11.42× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,511.6 | 5,380.7 | 11.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,471.0 | 388.5 | 11.51× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,486.3 | 5,457.2 | 11.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,810.5 | 1,095.0 | 11.70× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,598.0 | 5,398.7 | 11.78× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,627.0 | 1,496.3 | 11.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.5 | 390.5 | 11.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,016.8 | 5,419.6 | 11.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,095.3 | 5,426.0 | 11.81× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 64,178.9 | 5,429.9 | 11.82× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,988.2 | 5,388.3 | 11.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,117.0 | 1,089.0 | 12.04× faster |
| integer remainder | 1,024 elements, int64 | 8,473.5 | 680.3 | 12.46× faster |
| nansum | 3 elements, finite/NaN | 3,753.7 | 300.8 | 12.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,918.5 | 1,030.0 | 12.54× faster |
| integer mod | 1,024 elements, int64 | 8,467.4 | 673.2 | 12.58× faster |
| 3D vector length (norm) | pre-existing rows | 1,028.7 | 81.3 | 12.65× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,484.7 | 670.4 | 12.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,004.5 | 1,026.0 | 12.67× faster |
| mean | 3 elements | 2,331.5 | 183.7 | 12.69× faster |
| linalg.norm | 3 elements | 1,028.0 | 80.8 | 12.72× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,526.5 | 351.5 | 12.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,529.0 | 1,203.7 | 12.90× faster |
| 2D vector length (norm) | pre-existing rows | 1,040.1 | 80.2 | 12.97× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,431.0 | 340.5 | 13.01× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,633.0 | 355.5 | 13.03× faster |
| integer floor divide | 1,024 elements, int64 | 8,327.2 | 637.6 | 13.06× faster |
| random.seed | seed value | 1,379.1 | 105.4 | 13.08× faster |
| tile | 3 elements | 2,510.2 | 190.5 | 13.18× faster |
| Output reuse: any | 512 × 3, float64 | 7,475.4 | 563.5 | 13.27× faster |
| argwhere | 3 elements | 1,940.9 | 145.9 | 13.30× faster |
| roll | 1,024 elements | 6,610.5 | 496.6 | 13.31× faster |
| all | 3 elements | 1,664.4 | 124.2 | 13.40× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,846.5 | 2,298.5 | 13.42× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,210.9 | 5,368.9 | 13.45× faster |
| unique: axis=0, return counts | 512 × 2 | 195,279.7 | 14,516.4 | 13.45× faster |
| 3D vector squared distance | pre-existing rows | 1,006.9 | 74.8 | 13.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,378.0 | 324.5 | 13.49× faster |
| 2D vector distance | pre-existing rows | 1,496.7 | 110.8 | 13.51× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,372.7 | 1,649.5 | 13.56× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 65,805.0 | 4,829.0 | 13.63× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,401.7 | 4,722.7 | 13.64× faster |
| squared distance | 3 elements | 996.9 | 72.7 | 13.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 29,765.0 | 2,169.5 | 13.72× faster |
| distance | 3 elements | 1,532.0 | 111.4 | 13.75× faster |
| operator.floordiv | 1,024 elements | 8,411.3 | 611.4 | 13.76× faster |
| 3D vector distance | pre-existing rows | 1,535.3 | 111.5 | 13.77× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,629.7 | 912.3 | 13.84× faster |
| 2D vector squared distance | pre-existing rows | 996.5 | 71.5 | 13.94× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,414.0 | 170.8 | 14.13× faster |
| normalize | 3 elements | 1,694.9 | 119.6 | 14.17× faster |
| Output reuse: mean | 8 × 3, float64 | 3,884.6 | 271.8 | 14.29× faster |
| unique: axis=0, return index | 512 × 2 | 205,716.7 | 14,390.6 | 14.30× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,958.8 | 18,787.8 | 14.48× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,603.8 | 4,705.9 | 14.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,857.5 | 196.0 | 14.58× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,550.1 | 4,745.0 | 14.66× faster |
| 3D vector normalization | pre-existing rows | 1,761.9 | 119.6 | 14.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,731.5 | 795.5 | 14.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,556.0 | 779.0 | 14.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,800.5 | 1,933.0 | 14.90× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,813.0 | 1,932.5 | 14.91× faster |
| 2D vector normalization | pre-existing rows | 1,767.2 | 118.3 | 14.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,713.5 | 248.5 | 14.94× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,955.1 | 197.2 | 14.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,596.5 | 759.0 | 15.28× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,471.5 | 14,896.9 | 15.34× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,475.0 | 740.0 | 15.51× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,684.5 | 365.5 | 15.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,824.0 | 373.5 | 15.59× faster |
| random.randint | 3 elements | 4,332.7 | 277.0 | 15.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,338.0 | 786.5 | 15.69× faster |
| linspace | 3 elements | 4,070.1 | 254.4 | 16.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,468.0 | 771.0 | 16.17× faster |
| Output reuse: var | 8 × 3, float64 | 9,637.6 | 595.8 | 16.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,088.5 | 742.0 | 16.29× faster |
| roll | 3 elements | 6,013.3 | 368.7 | 16.31× faster |
| unique: return counts | 8 elements | 8,775.2 | 526.0 | 16.68× faster |
| unique | 1,024 elements | 9,973.7 | 594.5 | 16.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,398.5 | 735.5 | 16.86× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,089.1 | 829.9 | 16.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,173.5 | 245.5 | 17.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,829.4 | 3,585.1 | 17.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,979.9 | 3,585.2 | 17.29× faster |
| Output reuse: std | 8 × 3, float64 | 10,236.5 | 590.0 | 17.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,962.5 | 228.0 | 17.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,589.0 | 321.5 | 17.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.5 | 326.0 | 17.49× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,020.6 | 3,536.3 | 17.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,927.2 | 3,515.6 | 17.61× faster |
| nanmax | 3 elements, finite/NaN | 2,413.1 | 135.3 | 17.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,670.5 | 259.7 | 17.98× faster |
| Arguments: unique equal nan | 8 elements | 8,544.2 | 467.1 | 18.29× faster |
| nanmin | 3 elements, finite/NaN | 2,488.9 | 134.5 | 18.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,583.5 | 557.0 | 19.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,039.6 | 506.7 | 19.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,443.5 | 517.0 | 20.20× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,261.5 | 1,176.0 | 20.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,853.5 | 1,185.0 | 20.97× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,061.6 | 2,805.2 | 21.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,202.5 | 532.0 | 21.06× faster |
| Arguments: var correction | 8 × 3, float64 | 9,785.2 | 463.0 | 21.13× faster |
| Array protocol: contains | 3 int64 elements | 1,413.9 | 66.6 | 21.23× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,434.5 | 475.0 | 21.97× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,013.3 | 815.5 | 22.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,117.0 | 487.5 | 22.80× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,804.0 | 419.1 | 23.39× faster |
| Arguments: std correction | 8 × 3, float64 | 10,352.4 | 439.5 | 23.55× faster |
| Arguments: unique options | 8 elements | 18,341.0 | 773.5 | 23.71× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,455.5 | 523.5 | 23.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,289.5 | 431.7 | 23.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,604.0 | 504.0 | 25.01× faster |
| in-place mod | 1,024 elements | 9,038.0 | 352.0 | 25.68× faster |
| unique | 3 elements | 7,204.0 | 277.6 | 25.95× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,089.0 | 517.5 | 27.23× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,147.5 | 516.5 | 27.39× faster |
| isclose | 3 elements | 13,872.3 | 504.0 | 27.52× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,798.5 | 1,995.2 | 29.47× faster |
| sum method: out | 512 × 4 × 3, float64 | 61,299.7 | 2,044.7 | 29.98× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,379.1 | 2,024.8 | 30.31× faster |
| allclose | 3 elements | 15,987.2 | 353.4 | 45.24× faster |
| std | 3 elements | 9,300.5 | 203.3 | 45.75× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,307.4 | 879.7 | 46.96× faster |
| unique: axis=0, return index | 8 × 2 | 32,129.3 | 667.8 | 48.11× faster |
| unique: axis=0, return counts | 8 × 2 | 38,442.0 | 706.4 | 54.42× faster |
| var | 3 elements | 8,638.5 | 156.7 | 55.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,832.4 | 911.1 | 55.79× faster |
| 3D vector cross product | pre-existing rows | 14,674.1 | 126.4 | 116.09× faster |
| cross | 3 elements | 14,783.6 | 126.5 | 116.87× faster |
| Array protocol: repr | 3 int64 elements | 19,282.7 | 102.1 | 188.86× faster |
| coplanar | 4 points | 20,466.5 | 68.4 | 299.22× faster |
| coplanar | 1,024 points | 1,145,740.8 | 2,325.6 | 492.66× faster |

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
