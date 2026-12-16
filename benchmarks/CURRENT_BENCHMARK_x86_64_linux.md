# nvarray full benchmark (x86_64, linux)

**2026-12-16 04:07 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.91× faster** · Average nvarray vs NumPy: **4.79× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: transpose **NumPy wins** | 3 elements | 278.5 | 535.7 | 1.92× slower |
| frombuffer **NumPy wins** | 3 elements | 303.7 | 350.3 | 1.15× slower |
| 3D vector addition **NumPy wins** | indexed row, tuple as left operand | 888.7 | 976.2 | 1.10× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.7 | 86.0 | 1.04× slower |
| integer multiply **NumPy wins** | 1,024 elements, int64 | 739.0 | 762.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.6 | 86.2 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 84.4 | 86.3 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 84.8 | 85.8 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 47.1 | 46.7 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,120.7 | 24,873.6 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.2 | 46.6 | 1.01× faster |
| frombuffer.offset | 3 elements | 521.5 | 512.8 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,682.9 | 22,045.6 | 1.03× faster |
| divmod | 1,024 elements | 10,186.0 | 9,856.4 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,439.8 | 59,717.1 | 1.05× faster |
| Output reuse: arctan | 8 × 3, float64 | 517.9 | 492.4 | 1.05× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,826.4 | 3,622.8 | 1.06× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,625.2 | 16,618.6 | 1.06× faster |
| in-place mod | 1,024 elements | 9,015.0 | 8,478.5 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,167.2 | 66,755.9 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,814.0 | 12,824.4 | 1.08× faster |
| Output reuse: arcsin | 8 × 3, float64 | 534.8 | 495.3 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,705.3 | 2,486.9 | 1.09× faster |
| Array method: tolist | 3 elements | 124.7 | 114.0 | 1.09× faster |
| floor divide | 1,024 elements | 9,045.7 | 8,243.3 | 1.10× faster |
| pow | 3 elements | 410.1 | 373.7 | 1.10× faster |
| trunc | 1,024 elements | 644.0 | 586.4 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 880.5 | 800.0 | 1.10× faster |
| Output reuse: trunc | 512 × 3, float64 | 770.3 | 699.6 | 1.10× faster |
| power | 3 elements | 409.5 | 371.6 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.8 | 131.3 | 1.10× faster |
| round.decimals | 1,024 elements | 4,162.2 | 3,740.3 | 1.11× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,330.0 | 2,087.5 | 1.12× faster |
| mod | 1,024 elements | 8,104.2 | 7,257.0 | 1.12× faster |
| fmin | 1,024 elements | 747.2 | 665.3 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 138.7 | 123.3 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.2 | 120.6 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 139.0 | 122.9 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.8 | 121.7 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 873.0 | 768.5 | 1.14× faster |
| remainder | 1,024 elements | 8,304.2 | 7,268.1 | 1.14× faster |
| Array method: tobytes | 1,024 elements | 223.3 | 194.3 | 1.15× faster |
| fmin.different | 1,024 elements | 693.1 | 600.5 | 1.15× faster |
| remainder | 3 elements | 388.5 | 336.1 | 1.16× faster |
| multiply | 1,024 elements | 751.6 | 648.4 | 1.16× faster |
| round.decimals | 3 elements | 2,542.1 | 2,191.8 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 286.8 | 247.2 | 1.16× faster |
| mod | 3 elements | 388.4 | 332.7 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.6 | 177.9 | 1.17× faster |
| in-place power | 1,024 elements | 769.5 | 655.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 181.5 | 154.2 | 1.18× faster |
| add | 1,024 elements | 641.8 | 537.1 | 1.19× faster |
| around.decimals | 1,024 elements | 4,223.8 | 3,529.1 | 1.20× faster |
| isnan | 1,024 elements | 568.9 | 474.7 | 1.20× faster |
| trunc | 3 elements | 374.2 | 312.1 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,427.5 | 3,664.5 | 1.21× faster |
| logical xor | 1,024 elements | 1,589.3 | 1,309.0 | 1.21× faster |
| Array method: tobytes | 3 elements | 106.7 | 87.2 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,579.4 | 1,279.6 | 1.23× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,387.3 | 1,116.9 | 1.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 399.4 | 321.5 | 1.24× faster |
| fmax | 1,024 elements | 776.9 | 623.9 | 1.25× faster |
| square | 3 elements | 388.2 | 308.9 | 1.26× faster |
| Array method: astype | 1,024 elements | 810.6 | 645.0 | 1.26× faster |
| floor divide | 3 elements | 392.2 | 311.5 | 1.26× faster |
| Arguments: bincount weights | 512 elements | 1,036.8 | 821.1 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.7 | 617.9 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,155.6 | 2,494.0 | 1.27× faster |
| logical not | 1,024 elements | 1,067.6 | 842.9 | 1.27× faster |
| subtract | 1,024 elements | 686.8 | 541.7 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,499.2 | 9,853.1 | 1.27× faster |
| bitwise and | 1,024 elements | 685.7 | 540.1 | 1.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,092.2 | 857.3 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,330.4 | 1,040.3 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,168.1 | 45,464.7 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,558.6 | 9,815.2 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,094.3 | 50,838.3 | 1.28× faster |
| integer maximum | 1,024 elements, int64 | 861.1 | 668.9 | 1.29× faster |
| integer negative | 1,024 elements, int64 | 504.3 | 388.8 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,490.5 | 9,590.6 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,262.4 | 968.3 | 1.30× faster |
| square | 1,024 elements | 638.4 | 488.2 | 1.31× faster |
| true divide | 1,024 elements | 935.6 | 714.0 | 1.31× faster |
| divide | 1,024 elements | 942.6 | 713.7 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 915.0 | 692.5 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 385.0 | 291.3 | 1.32× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 925.0 | 699.5 | 1.32× faster |
| Array method: reshape | 3 elements | 209.4 | 157.6 | 1.33× faster |
| Output reuse: ceil | 512 × 3, float64 | 759.3 | 567.5 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.9 | 117.2 | 1.34× faster |
| sqrt | 1,024 elements | 1,149.5 | 857.8 | 1.34× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 710.2 | 529.9 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 756.1 | 563.8 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.6 | 118.0 | 1.35× faster |
| Output reuse: floor | 512 × 3, float64 | 766.7 | 566.6 | 1.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,709.0 | 1,261.0 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,851.7 | 1,353.5 | 1.37× faster |
| sign | 1,024 elements | 1,219.2 | 889.3 | 1.37× faster |
| Output reuse: trunc | 8 × 3, float64 | 393.7 | 285.5 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,474.1 | 1,068.1 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,520.5 | 2,549.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,574.5 | 1,137.0 | 1.38× faster |
| isfinite | 1,024 elements | 600.7 | 433.7 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 966.0 | 691.5 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,006.5 | 720.0 | 1.40× faster |
| Array method: ravel | 1,024 elements | 140.0 | 100.0 | 1.40× faster |
| Array method: ravel | 3 elements | 140.1 | 100.0 | 1.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 631.4 | 450.3 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.7 | 1,050.5 | 1.41× faster |
| 2D vector addition | indexed row, tuple as right operand | 830.2 | 586.4 | 1.42× faster |
| floor | 1,024 elements | 597.9 | 421.9 | 1.42× faster |
| ceil | 1,024 elements | 598.6 | 419.7 | 1.43× faster |
| hypot | 1,024 elements | 9,125.6 | 6,388.2 | 1.43× faster |
| Output reuse: arccos | 8 × 3, float64 | 532.3 | 371.8 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,090.5 | 761.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,238.0 | 862.5 | 1.44× faster |
| float64 | scalar 3 | 132.0 | 91.9 | 1.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,106.5 | 764.0 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 528.9 | 365.1 | 1.45× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,367.0 | 943.5 | 1.45× faster |
| float64 | scalar 1,024 | 132.3 | 91.0 | 1.45× faster |
| Output reuse: negative | 512 × 3, float64 | 772.1 | 530.9 | 1.45× faster |
| Output reuse: sinh | 8 × 3, float64 | 723.2 | 495.3 | 1.46× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,710.9 | 2,533.1 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,823.0 | 2,605.5 | 1.47× faster |
| iterable | 3 elements | 124.4 | 84.6 | 1.47× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.2 | 263.1 | 1.47× faster |
| integer divide | 1,024 elements, int64 | 2,328.0 | 1,581.8 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,347.5 | 2,265.0 | 1.48× faster |
| atleast 1d | 3 elements | 243.6 | 164.5 | 1.48× faster |
| atleast 1d | 1,024 elements | 243.3 | 164.1 | 1.48× faster |
| integer true divide | 1,024 elements, int64 | 2,364.6 | 1,594.5 | 1.48× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 842.7 | 566.1 | 1.49× faster |
| sqrt out | 512 elements | 784.2 | 524.4 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 546.4 | 365.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,451.0 | 2,298.5 | 1.50× faster |
| Array method: transpose | 1,024 elements | 328.0 | 217.6 | 1.51× faster |
| normalize | 1,024 elements | 2,565.7 | 1,698.3 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 845.4 | 558.8 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,046.8 | 687.2 | 1.52× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,809.5 | 1,186.0 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 671.0 | 439.3 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 663.8 | 434.2 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 549.1 | 356.3 | 1.54× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,074.7 | 695.4 | 1.55× faster |
| Output reuse: round | 512 × 3, float64 | 1,382.0 | 892.1 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,643.5 | 2,351.0 | 1.55× faster |
| not equal | 1,024 elements | 534.2 | 344.5 | 1.55× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,237.5 | 1,439.5 | 1.55× faster |
| iterable | 1,024 elements | 129.7 | 83.3 | 1.56× faster |
| flip | 1,024 elements | 409.1 | 262.4 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,286.9 | 3,387.0 | 1.56× faster |
| flip | 3 elements | 409.8 | 262.4 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,053.5 | 673.9 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 476.7 | 304.3 | 1.57× faster |
| Output reuse: isfinite | 512 × 3, float64 | 682.7 | 435.7 | 1.57× faster |
| Output reuse: invert | 512 × 3, int64 | 649.1 | 412.7 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 480.2 | 304.5 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,441.7 | 1,541.7 | 1.58× faster |
| integer operator.multiply | 1,024 elements, int64 | 859.8 | 542.1 | 1.59× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,236.5 | 774.0 | 1.60× faster |
| zeros | 3 elements | 168.9 | 105.3 | 1.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,135.8 | 707.7 | 1.60× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 890.7 | 553.4 | 1.61× faster |
| isinf | 1,024 elements | 588.1 | 365.0 | 1.61× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 931.5 | 577.5 | 1.61× faster |
| integer operator.negative | 1,024 elements, int64 | 615.1 | 381.3 | 1.61× faster |
| nvarray | 3 elements | 168.9 | 104.7 | 1.61× faster |
| empty | 3 elements | 167.0 | 103.4 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,392.3 | 2,089.9 | 1.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 824.5 | 506.1 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 770.7 | 471.4 | 1.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,867.0 | 2,357.5 | 1.64× faster |
| Array method: min | 1,024 elements | 723.0 | 440.4 | 1.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 718.3 | 437.3 | 1.64× faster |
| log | 1,024 elements | 6,074.5 | 3,691.7 | 1.65× faster |
| ndim | 3 elements | 179.0 | 108.7 | 1.65× faster |
| diagonal | 1 × 3 | 608.0 | 368.3 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,426.0 | 3,267.5 | 1.66× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,213.9 | 730.9 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,547.5 | 931.0 | 1.66× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 863.1 | 518.2 | 1.67× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,136.6 | 1,280.2 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 438.7 | 262.4 | 1.67× faster |
| rint | 1,024 elements | 629.1 | 374.0 | 1.68× faster |
| logical or | 1,024 elements | 1,604.3 | 952.5 | 1.68× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,803.5 | 1,069.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,468.0 | 3,240.5 | 1.69× faster |
| diagonal | 32 × 32 | 608.6 | 360.2 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 8,852.1 | 5,234.6 | 1.69× faster |
| where(condition): 1d | 8 elements | 375.1 | 221.4 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,134.0 | 10,109.0 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,605.0 | 943.0 | 1.70× faster |
| less equal | 1,024 elements | 542.1 | 318.5 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,458.5 | 1,444.0 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 528.5 | 310.4 | 1.70× faster |
| ndim | 1,024 elements | 181.0 | 106.3 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,619.0 | 949.5 | 1.71× faster |
| empty | 1,024 elements | 197.4 | 115.5 | 1.71× faster |
| var | 1,024 elements | 10,258.2 | 5,989.7 | 1.71× faster |
| array | 3 elements | 319.0 | 186.2 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,243.0 | 1,883.0 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 876.3 | 507.0 | 1.73× faster |
| add | 3 elements | 368.7 | 213.2 | 1.73× faster |
| in-place floor divide | 1,024 elements | 2,023.5 | 1,170.0 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 520.3 | 300.0 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,235.0 | 710.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,552.5 | 2,617.0 | 1.74× faster |
| nvarray | 1,024 elements | 292.3 | 167.8 | 1.74× faster |
| Arguments: tobytes order | 512 × 3, float64 | 917.8 | 526.2 | 1.74× faster |
| exp | 1,024 elements | 6,033.0 | 3,445.1 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,647.0 | 940.5 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,004.0 | 2,857.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 981.0 | 559.5 | 1.75× faster |
| equal | 1,024 elements | 556.6 | 316.9 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,569.5 | 2,601.5 | 1.76× faster |
| copysign | 3 elements | 401.0 | 228.2 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,113.5 | 2,336.0 | 1.76× faster |
| greater | 1,024 elements | 560.4 | 318.0 | 1.76× faster |
| zeros | 1,024 elements | 321.5 | 182.1 | 1.77× faster |
| frombuffer | 1,024 elements | 837.6 | 474.0 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 8,662.7 | 4,901.2 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 2,855.2 | 1,611.6 | 1.77× faster |
| less | 1,024 elements | 564.1 | 318.2 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 522.5 | 294.2 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,902.0 | 9,508.5 | 1.78× faster |
| greater equal | 1,024 elements | 562.3 | 316.3 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,720.0 | 2,652.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,456.0 | 818.0 | 1.78× faster |
| size | 3 elements | 217.6 | 122.2 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,166.0 | 2,337.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,367.0 | 766.0 | 1.78× faster |
| signbit | 1,024 elements | 536.2 | 300.2 | 1.79× faster |
| Output reuse: rint | 512 × 3, float64 | 784.7 | 439.2 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,998.5 | 2,794.5 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,192.7 | 15,193.0 | 1.79× faster |
| size | 1,024 elements | 218.9 | 122.3 | 1.79× faster |
| empty like | 3 elements | 280.6 | 156.7 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,662.0 | 2,602.5 | 1.79× faster |
| concatenate | 1,024 elements | 1,018.6 | 568.2 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,449.0 | 805.0 | 1.80× faster |
| Output reuse: add | 512 × 3, float64 | 1,045.7 | 580.2 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,645.0 | 4,796.0 | 1.80× faster |
| bincount | 3 elements | 353.5 | 195.8 | 1.81× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,285.0 | 711.5 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,095.1 | 606.2 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,879.5 | 2,146.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,294.5 | 1,821.0 | 1.81× faster |
| fromiter | 3 elements | 538.4 | 297.3 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 452.4 | 249.6 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,955.5 | 11,557.5 | 1.81× faster |
| subtract | 3 elements | 368.0 | 202.6 | 1.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,204.0 | 662.5 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 611.6 | 336.5 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,757.5 | 2,066.0 | 1.82× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,039.1 | 569.7 | 1.82× faster |
| multiply | 3 elements | 369.2 | 202.4 | 1.82× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,183.5 | 1,196.0 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.2 | 206.5 | 1.83× faster |
| fmax | 3 elements | 432.6 | 236.7 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,943.5 | 4,891.0 | 1.83× faster |
| Array method: max | 1,024 elements | 736.0 | 402.5 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,412.0 | 772.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,408.5 | 768.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,422.0 | 774.5 | 1.84× faster |
| integer add | 1,024 elements, int64 | 675.6 | 367.6 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,488.0 | 809.5 | 1.84× faster |
| fmin | 3 elements | 432.0 | 234.7 | 1.84× faster |
| atleast 2d | 3 elements | 465.9 | 252.9 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,912.5 | 11,342.5 | 1.84× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 457.0 | 247.7 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,437.5 | 12,158.5 | 1.85× faster |
| var | 3 elements | 8,514.7 | 4,609.8 | 1.85× faster |
| atleast 2d | 1,024 elements | 468.1 | 253.3 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,503.0 | 11,619.5 | 1.85× faster |
| indices | 32 × 32 | 3,414.2 | 1,843.2 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,589.0 | 11,650.5 | 1.85× faster |
| fabs | 3 elements | 363.3 | 196.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,727.0 | 12,250.5 | 1.86× faster |
| Array method: copy | 3 elements | 242.7 | 130.8 | 1.86× faster |
| column stack | 1,024 elements | 2,644.2 | 1,424.9 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,123.0 | 604.5 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,400.5 | 9,350.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,965.0 | 11,251.5 | 1.86× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,037.5 | 556.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,320.0 | 707.0 | 1.87× faster |
| arcsinh | 3 elements | 403.1 | 215.7 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,722.5 | 11,617.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,855.5 | 2,061.0 | 1.87× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,055.5 | 564.0 | 1.87× faster |
| Array method: flatten | 3 elements | 247.8 | 132.2 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,304.5 | 1,762.0 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 987.5 | 525.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,524.0 | 809.0 | 1.88× faster |
| bitwise xor | 1,024 elements | 687.3 | 364.7 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.4 | 302.4 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,444.0 | 765.5 | 1.89× faster |
| bitwise or | 1,024 elements | 682.0 | 360.8 | 1.89× faster |
| Array method: all | 1,024 elements | 1,297.6 | 686.3 | 1.89× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,248.9 | 1,188.9 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,021.0 | 11,111.5 | 1.89× faster |
| searchsorted | 1,024 elements | 13,656.4 | 7,217.6 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,822.0 | 1,491.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,485.5 | 783.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,466.5 | 772.5 | 1.90× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,472.5 | 774.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,454.5 | 10,746.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,451.0 | 761.0 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,872.5 | 2,019.0 | 1.92× faster |
| logical xor | 3 elements | 369.4 | 192.2 | 1.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,016.0 | 2,607.5 | 1.92× faster |
| interp.periodic | 1,024 elements | 39,732.6 | 20,634.4 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,888.0 | 2,019.0 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,247.0 | 1,166.5 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,284.5 | 2,223.5 | 1.93× faster |
| negative | 1,024 elements | 580.6 | 301.3 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,810.0 | 1,458.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,551.0 | 2,360.5 | 1.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,117.0 | 2,653.5 | 1.93× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,339.5 | 693.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,173.0 | 2,159.0 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 705.5 | 364.9 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,236.0 | 10,981.5 | 1.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,048.5 | 13,449.8 | 1.94× faster |
| log10 | 3 elements | 381.3 | 196.8 | 1.94× faster |
| Output reuse: concatenate | 8 × 3, float64 | 770.0 | 397.0 | 1.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,353.3 | 13,585.0 | 1.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 752.2 | 387.7 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,030.5 | 11,348.0 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,305.0 | 672.0 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,512.0 | 777.5 | 1.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,108.5 | 13,425.5 | 1.94× faster |
| abs | 1,024 elements | 573.9 | 295.1 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,508.0 | 2,317.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,793.0 | 11,199.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 553.4 | 283.4 | 1.95× faster |
| rint | 3 elements | 361.2 | 184.7 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,111.5 | 1,590.5 | 1.96× faster |
| integer less | 1,024 elements, int64 | 648.5 | 331.2 | 1.96× faster |
| expm1 | 3 elements | 374.6 | 191.3 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,343.5 | 685.0 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 502.4 | 256.0 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,533.0 | 781.0 | 1.96× faster |
| sinh | 3 elements | 417.4 | 212.5 | 1.96× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,814.3 | 2,446.7 | 1.97× faster |
| log1p | 3 elements | 379.5 | 192.8 | 1.97× faster |
| random.rand | 1,024 elements | 7,012.0 | 3,558.3 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,686.5 | 1,870.5 | 1.97× faster |
| integer greater | 1,024 elements, int64 | 650.6 | 330.0 | 1.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 723.6 | 366.4 | 1.97× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.3 | 277.1 | 1.98× faster |
| fmin.different | 3 elements | 389.8 | 197.3 | 1.98× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 754.6 | 381.9 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,647.5 | 2,352.0 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 753.3 | 380.7 | 1.98× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,012.9 | 511.7 | 1.98× faster |
| integer less equal | 1,024 elements, int64 | 652.7 | 329.7 | 1.98× faster |
| integer greater equal | 1,024 elements, int64 | 654.5 | 330.6 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,660.5 | 2,348.5 | 1.98× faster |
| sin out | 8 elements | 430.5 | 216.7 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,459.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 291.6 | 146.7 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,158.5 | 582.0 | 1.99× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,995.0 | 2,509.0 | 1.99× faster |
| integer add | 3 elements, int64 | 363.9 | 182.1 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,488.5 | 10,746.5 | 2.00× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,937.7 | 1,968.9 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,818.0 | 4,408.0 | 2.00× faster |
| arcsin | 3 elements | 372.7 | 186.1 | 2.00× faster |
| radians | 3 elements | 327.7 | 163.6 | 2.00× faster |
| operator.xor | 1,024 elements | 724.0 | 361.4 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,134.0 | 2,061.5 | 2.01× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,953.5 | 2,465.0 | 2.01× faster |
| empty like | 1,024 elements | 314.4 | 156.4 | 2.01× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,899.0 | 1,441.5 | 2.01× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,338.0 | 2,647.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,244.5 | 2,600.5 | 2.02× faster |
| degrees | 3 elements | 327.2 | 162.1 | 2.02× faster |
| absolute | 1,024 elements | 601.6 | 297.8 | 2.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,389.0 | 2,171.5 | 2.02× faster |
| log | 3 elements | 371.8 | 183.8 | 2.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.5 | 533.0 | 2.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,910.5 | 3,413.0 | 2.02× faster |
| rad2deg | 3 elements | 328.8 | 162.3 | 2.03× faster |
| log2 | 3 elements | 376.0 | 185.4 | 2.03× faster |
| deg2rad | 3 elements | 328.1 | 161.7 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,453.5 | 1,701.5 | 2.03× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 532.2 | 261.6 | 2.03× faster |
| arctan2 | 3 elements | 419.7 | 206.3 | 2.03× faster |
| operator.divmod | 3 elements | 993.4 | 487.9 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,181.5 | 2,049.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,957.5 | 1,447.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,435.5 | 2,169.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,202.5 | 2,054.0 | 2.05× faster |
| cumprod | 1,024 elements | 5,190.5 | 2,536.7 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 669.0 | 326.5 | 2.05× faster |
| divide | 3 elements | 356.6 | 174.0 | 2.05× faster |
| arctan | 3 elements | 374.9 | 182.9 | 2.05× faster |
| Output reuse: greater equal | 512 × 3, float64 | 827.3 | 403.4 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,421.0 | 692.1 | 2.05× faster |
| logical or | 3 elements | 388.9 | 189.4 | 2.05× faster |
| true divide | 3 elements | 356.8 | 173.7 | 2.05× faster |
| signbit | 3 elements | 362.4 | 176.2 | 2.06× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.0 | 526.5 | 2.06× faster |
| 3D vector component-wise multiplication | pre-existing rows | 418.2 | 202.6 | 2.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 529.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,074.5 | 2,457.5 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,816.5 | 4,268.0 | 2.07× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,189.0 | 575.5 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,199.5 | 1,548.0 | 2.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.5 | 520.5 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,165.0 | 563.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,238.0 | 2,045.5 | 2.07× faster |
| Output reuse: radians | 8 × 3, float64 | 407.7 | 196.4 | 2.08× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 438.5 | 211.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,104.5 | 1,493.0 | 2.08× faster |
| Array method: flatten | 1,024 elements | 429.1 | 206.3 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,249.0 | 1,561.5 | 2.08× faster |
| 2D vector addition | pre-existing rows | 418.3 | 201.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,951.5 | 1,415.5 | 2.09× faster |
| 3D vector addition | pre-existing rows | 419.3 | 201.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,305.5 | 1,584.0 | 2.09× faster |
| right shift | 3 elements | 362.3 | 173.3 | 2.09× faster |
| Output reuse: greater | 512 × 3, float64 | 841.7 | 402.4 | 2.09× faster |
| integer operator.greater | 1,024 elements, int64 | 675.9 | 322.9 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,394.5 | 2,099.0 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,241.0 | 592.5 | 2.09× faster |
| Array method: astype | 3 elements | 308.6 | 147.3 | 2.10× faster |
| 3D vector subtraction | pre-existing rows | 413.4 | 197.1 | 2.10× faster |
| integer divmod | 3 elements, int64 | 946.0 | 450.1 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,219.0 | 1,530.5 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,000.5 | 2,377.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,669.0 | 2,219.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,195.5 | 568.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,040.5 | 8,569.5 | 2.11× faster |
| isnan | 3 elements | 375.9 | 178.5 | 2.11× faster |
| integer operator.greater equal | 1,024 elements, int64 | 682.4 | 323.9 | 2.11× faster |
| 2D vector subtraction | pre-existing rows | 413.0 | 195.9 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,184.0 | 561.5 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,364.5 | 647.0 | 2.11× faster |
| take | 1,024 elements | 2,258.2 | 1,070.7 | 2.11× faster |
| random.uniform | 1,024 elements | 7,798.7 | 3,687.7 | 2.11× faster |
| where(condition): 2d | 8 × 2 | 680.8 | 321.6 | 2.12× faster |
| Array method: copy | 1,024 elements | 413.4 | 195.1 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 575.6 | 271.6 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,223.0 | 576.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,896.0 | 893.5 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,164.0 | 548.5 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,526.5 | 1,661.5 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 748.5 | 352.5 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,240.5 | 1,526.0 | 2.12× faster |
| integer subtract | 3 elements, int64 | 362.7 | 170.6 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,096.0 | 515.5 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,917.0 | 1,370.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,776.5 | 833.5 | 2.13× faster |
| 2D vector component-wise multiplication | pre-existing rows | 418.4 | 196.1 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 568.0 | 2.13× faster |
| left shift | 3 elements | 367.9 | 172.4 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,252.0 | 1,523.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,514.0 | 2,114.5 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 732.0 | 342.5 | 2.14× faster |
| isfinite | 3 elements | 376.6 | 176.1 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 730.5 | 341.5 | 2.14× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,418.3 | 662.3 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,613.0 | 8,687.5 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,216.0 | 567.5 | 2.14× faster |
| Output reuse: divide | 8 × 3, float64 | 653.4 | 304.9 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,645.0 | 1,700.5 | 2.14× faster |
| frombuffer.writable | 1,024 elements | 676.3 | 315.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,661.5 | 1,708.0 | 2.14× faster |
| isinf | 3 elements | 378.0 | 176.3 | 2.14× faster |
| integer remainder | 3 elements, int64 | 383.2 | 178.7 | 2.14× faster |
| copy | 3 elements | 429.1 | 199.9 | 2.15× faster |
| integer mod | 3 elements, int64 | 383.6 | 178.7 | 2.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 559.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,292.5 | 1,533.5 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,925.0 | 896.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,456.0 | 2,075.0 | 2.15× faster |
| integer multiply | 3 elements, int64 | 364.8 | 169.8 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,191.0 | 1,485.0 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,723.5 | 1,732.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,648.5 | 1,695.5 | 2.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 617.4 | 286.7 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.0 | 556.0 | 2.15× faster |
| exp | 3 elements | 391.6 | 181.7 | 2.16× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,673.6 | 5,415.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,624.5 | 2,144.5 | 2.16× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,039.5 | 945.5 | 2.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 569.5 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,537.5 | 8,119.5 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,911.5 | 8,752.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,130.5 | 2,374.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,198.0 | 554.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,804.0 | 3,145.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,105.5 | 2,357.5 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,075.5 | 496.5 | 2.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 423.5 | 195.5 | 2.17× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,359.2 | 2,471.5 | 2.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 421.0 | 194.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,791.0 | 3,129.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 384.7 | 177.2 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,286.5 | 1,511.0 | 2.18× faster |
| hypot | 3 elements | 375.3 | 172.5 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,556.0 | 2,553.0 | 2.18× faster |
| Output reuse: add | 8 × 3, float64 | 654.3 | 300.6 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,776.5 | 8,610.0 | 2.18× faster |
| integer operator.less | 1,024 elements, int64 | 707.1 | 324.0 | 2.18× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 427.5 | 195.5 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.5 | 580.5 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,053.0 | 2,310.0 | 2.19× faster |
| pow | 1,024 elements | 17,108.1 | 7,815.3 | 2.19× faster |
| power | 1,024 elements | 17,131.5 | 7,818.6 | 2.19× faster |
| integer operator.less equal | 1,024 elements, int64 | 707.3 | 322.8 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,248.0 | 569.0 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,766.5 | 1,260.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,542.5 | 7,984.0 | 2.20× faster |
| arctan | 1,024 elements | 6,189.3 | 2,815.9 | 2.20× faster |
| concatenate | 3 elements | 583.9 | 265.6 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.5 | 558.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,583.5 | 1,627.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,790.5 | 1,721.0 | 2.20× faster |
| Arguments: interp period | 512 elements | 16,437.5 | 7,461.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,755.5 | 2,155.0 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 862.0 | 390.5 | 2.21× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,067.9 | 483.7 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 667.0 | 302.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,614.5 | 7,520.5 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,297.0 | 1,490.5 | 2.21× faster |
| full | 1,024 elements | 931.6 | 420.9 | 2.21× faster |
| integer not equal | 1,024 elements, int64 | 603.6 | 272.7 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,442.5 | 22,747.5 | 2.22× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 810.3 | 365.4 | 2.22× faster |
| arcsinh | 1,024 elements | 17,187.1 | 7,747.3 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,409.5 | 634.5 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,726.0 | 1,226.5 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,105.5 | 22,541.0 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,193.0 | 1,886.0 | 2.22× faster |
| floor | 3 elements | 338.0 | 152.0 | 2.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,984.5 | 1,340.5 | 2.23× faster |
| invert | 1,024 elements | 587.3 | 263.7 | 2.23× faster |
| ceil | 3 elements | 338.2 | 151.8 | 2.23× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,325.0 | 594.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,946.0 | 8,041.5 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,258.5 | 563.5 | 2.23× faster |
| integer operator.add | 1,024 elements, int64 | 673.4 | 301.5 | 2.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 657.7 | 294.4 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,330.0 | 11,333.5 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,352.5 | 8,204.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,902.0 | 2,191.0 | 2.24× faster |
| argmax | 1,024 elements | 1,156.3 | 516.5 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,484.1 | 662.1 | 2.24× faster |
| bitwise xor | 3 elements | 363.0 | 161.9 | 2.24× faster |
| transpose | 16 × 64 | 359.9 | 160.5 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 827.5 | 369.0 | 2.24× faster |
| squared distance | 1,024 elements | 1,466.6 | 653.6 | 2.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 430.0 | 191.5 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,253.0 | 557.5 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,755.0 | 3,450.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,314.5 | 1,474.5 | 2.25× faster |
| bitwise invert | 1,024 elements | 593.7 | 264.1 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 497.0 | 2.25× faster |
| Output reuse: vecdot | 8 × 3, float64 | 886.1 | 393.9 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.5 | 569.5 | 2.25× faster |
| bitwise and | 3 elements | 362.4 | 161.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,326.0 | 8,141.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 867.0 | 385.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,275.5 | 566.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,378.5 | 611.5 | 2.25× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,519.1 | 5,553.4 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.5 | 583.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,811.5 | 2,133.5 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,297.0 | 11,217.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 885.5 | 392.5 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,280.5 | 567.5 | 2.26× faster |
| bitwise or | 3 elements | 363.8 | 161.2 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,895.0 | 2,168.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 662.1 | 293.1 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,458.5 | 8,169.0 | 2.26× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,512.6 | 2,439.4 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,522.0 | 1,999.5 | 2.26× faster |
| bitwise not | 1,024 elements | 597.3 | 263.9 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,751.5 | 3,422.5 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,537.0 | 2,001.5 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 821.0 | 361.5 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,356.0 | 596.5 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 825.5 | 362.5 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,251.5 | 549.5 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 4,182.3 | 1,835.7 | 2.28× faster |
| sqrt out | 8 elements | 370.1 | 162.2 | 2.28× faster |
| Arguments: take clip | 512 × 3, float64 | 2,485.2 | 1,089.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,983.0 | 1,743.5 | 2.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,223.5 | 1,410.5 | 2.29× faster |
| copysign | 1,024 elements | 1,254.4 | 548.6 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,752.5 | 1,203.5 | 2.29× faster |
| integer pow | 3 elements, int64 | 363.4 | 158.8 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 860.0 | 375.5 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 349.0 | 2.29× faster |
| Output reuse: equal | 512 × 3, float64 | 826.3 | 360.3 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,715.0 | 2,055.5 | 2.29× faster |
| Output reuse: less | 512 × 3, float64 | 832.1 | 362.6 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,122.0 | 1,796.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 781.5 | 340.5 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,252.0 | 545.0 | 2.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,595.5 | 694.5 | 2.30× faster |
| integer power | 3 elements, int64 | 363.6 | 158.2 | 2.30× faster |
| reshape | 1,024 elements | 626.6 | 272.6 | 2.30× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,214.5 | 963.3 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,849.5 | 804.0 | 2.30× faster |
| integer operator.equal | 1,024 elements, int64 | 610.6 | 265.4 | 2.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 448.0 | 194.5 | 2.30× faster |
| Output reuse: less equal | 512 × 3, float64 | 830.5 | 360.3 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 473.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,495.0 | 10,599.5 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,114.0 | 1,780.0 | 2.31× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,348.0 | 583.0 | 2.31× faster |
| maximum | 3 elements | 380.2 | 164.4 | 2.31× faster |
| Output reuse: not equal | 512 × 3, float64 | 839.2 | 362.3 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,418.5 | 1,906.5 | 2.32× faster |
| sin | 3 elements | 341.3 | 147.2 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,451.5 | 8,385.5 | 2.32× faster |
| tan | 3 elements | 341.0 | 147.0 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,401.0 | 1,893.0 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 662.0 | 284.5 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 406.5 | 174.4 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,697.0 | 8,448.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,497.0 | 11,364.9 | 2.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 368.1 | 157.8 | 2.33× faster |
| arccos | 3 elements | 336.9 | 144.4 | 2.33× faster |
| unique: return counts | 512 elements | 12,576.6 | 5,389.2 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 618.6 | 265.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,699.5 | 7,577.5 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,247.5 | 533.5 | 2.34× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,312.3 | 988.7 | 2.34× faster |
| right shift | 1,024 elements | 720.8 | 308.1 | 2.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,202.8 | 1,368.1 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,311.0 | 1,414.0 | 2.34× faster |
| Output reuse: logical not | 8 × 3, float64 | 408.1 | 174.0 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,345.0 | 5,255.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,865.0 | 2,069.0 | 2.35× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,109.9 | 897.3 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,267.5 | 539.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,811.5 | 2,046.0 | 2.35× faster |
| cos | 3 elements | 342.0 | 145.4 | 2.35× faster |
| integer absolute | 1,024 elements, int64 | 619.8 | 263.1 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,621.0 | 7,891.5 | 2.36× faster |
| copy | 1,024 elements | 638.4 | 270.5 | 2.36× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.0 | 540.5 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,842.0 | 3,317.0 | 2.36× faster |
| frombuffer.offset | 1,024 elements | 1,335.5 | 564.8 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,247.0 | 10,676.5 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,804.5 | 2,029.5 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,477.0 | 10,761.5 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,394.5 | 588.0 | 2.37× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,466.5 | 1,883.0 | 2.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,356.0 | 571.5 | 2.37× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 576.0 | 242.6 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,791.5 | 754.5 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,359.0 | 571.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,241.5 | 522.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 365.4 | 153.4 | 2.38× faster |
| integer not equal | 3 elements, int64 | 364.7 | 153.0 | 2.38× faster |
| integer operator.invert | 1,024 elements, int64 | 614.9 | 257.7 | 2.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,814.5 | 1,598.5 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 413.1 | 173.1 | 2.39× faster |
| in-place right shift | 1,024 elements | 1,283.0 | 537.0 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,267.0 | 530.0 | 2.39× faster |
| integer less | 3 elements, int64 | 365.4 | 152.4 | 2.40× faster |
| integer greater equal | 3 elements, int64 | 365.8 | 152.5 | 2.40× faster |
| repeat | 1,024 elements | 2,966.3 | 1,235.9 | 2.40× faster |
| integer power | 1,024 elements, int64 | 2,366.0 | 985.3 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,842.5 | 2,016.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,267.5 | 1,360.0 | 2.40× faster |
| integer pow | 1,024 elements, int64 | 2,368.5 | 985.2 | 2.40× faster |
| integer equal | 3 elements, int64 | 365.8 | 152.1 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,814.0 | 7,397.0 | 2.41× faster |
| bitwise invert | 3 elements | 329.5 | 136.8 | 2.41× faster |
| divmod | 3 elements | 928.3 | 385.4 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,780.0 | 1,568.0 | 2.41× faster |
| integer greater | 3 elements, int64 | 366.2 | 151.9 | 2.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,844.0 | 1,179.5 | 2.41× faster |
| invert | 3 elements | 329.6 | 136.6 | 2.41× faster |
| minimum | 3 elements | 398.1 | 164.9 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,349.5 | 10,497.5 | 2.41× faster |
| integer positive | 3 elements, int64 | 328.3 | 135.9 | 2.42× faster |
| bitwise not | 3 elements | 329.4 | 136.3 | 2.42× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 904.4 | 373.7 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,073.5 | 7,879.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,428.5 | 9,670.0 | 2.42× faster |
| logical and | 3 elements | 388.5 | 160.2 | 2.43× faster |
| arcsin | 1,024 elements | 6,168.4 | 2,542.2 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.0 | 534.5 | 2.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,902.5 | 1,196.0 | 2.43× faster |
| nonzero | 3 elements | 515.2 | 212.0 | 2.43× faster |
| integer negative | 3 elements, int64 | 333.8 | 137.3 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,194.5 | 3,368.0 | 2.43× faster |
| shape | 1,024 elements | 203.0 | 83.4 | 2.43× faster |
| shape | 3 elements | 203.8 | 83.7 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,969.0 | 1,218.5 | 2.44× faster |
| full like | 1,024 elements | 1,143.9 | 469.2 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,806.0 | 1,560.5 | 2.44× faster |
| not equal | 3 elements | 376.7 | 154.3 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 848.5 | 347.5 | 2.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 395.9 | 162.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,741.5 | 1,120.5 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,252.0 | 511.5 | 2.45× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.4 | 153.3 | 2.45× faster |
| transpose | 1 × 3 | 366.1 | 149.5 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.5 | 524.0 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.5 | 306.0 | 2.45× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,345.0 | 548.0 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,053.0 | 429.0 | 2.45× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,192.5 | 1,300.5 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 752.5 | 306.5 | 2.46× faster |
| less | 3 elements | 378.9 | 154.3 | 2.46× faster |
| integer absolute | 3 elements, int64 | 330.7 | 134.6 | 2.46× faster |
| less equal | 3 elements | 377.5 | 153.6 | 2.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,769.5 | 1,533.5 | 2.46× faster |
| integer abs | 3 elements, int64 | 330.9 | 134.6 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,294.5 | 526.5 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,213.5 | 9,843.0 | 2.46× faster |
| integer operator.subtract | 3 elements, int64 | 407.5 | 165.6 | 2.46× faster |
| equal | 3 elements | 377.9 | 153.5 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,961.0 | 2,015.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,340.0 | 544.0 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 887.0 | 360.0 | 2.46× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,314.0 | 532.6 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,738.0 | 9,211.5 | 2.47× faster |
| 3D vector component-wise division | pre-existing rows | 404.2 | 163.7 | 2.47× faster |
| greater equal | 3 elements | 378.7 | 153.2 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,801.5 | 1,133.0 | 2.47× faster |
| greater | 3 elements | 378.4 | 153.0 | 2.47× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,064.0 | 430.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,504.0 | 1,415.5 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 777.5 | 314.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,805.0 | 10,013.0 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,374.5 | 554.5 | 2.48× faster |
| integer operator.power | 1,024 elements, int64 | 2,403.4 | 969.4 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.5 | 569.0 | 2.48× faster |
| logical and | 1,024 elements | 1,602.1 | 645.3 | 2.48× faster |
| Output reuse: sign | 8 × 3, float64 | 419.1 | 168.7 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,383.5 | 556.5 | 2.49× faster |
| result type | 3 elements | 183.5 | 73.8 | 2.49× faster |
| 2D vector component-wise division | pre-existing rows | 402.4 | 161.8 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,062.0 | 427.0 | 2.49× faster |
| logical not | 3 elements | 339.3 | 136.4 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,055.5 | 10,067.5 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,016.0 | 2,015.0 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,248.0 | 501.0 | 2.49× faster |
| integer operator.multiply | 3 elements, int64 | 411.2 | 164.8 | 2.50× faster |
| positive | 3 elements | 334.2 | 133.9 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,401.5 | 561.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,361.5 | 544.5 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,259.5 | 503.0 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 393.8 | 157.1 | 2.51× faster |
| unravel index | 3 elements | 787.3 | 314.0 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,919.0 | 1,563.0 | 2.51× faster |
| integer operator.power | 3 elements, int64 | 386.6 | 154.1 | 2.51× faster |
| integer minimum | 3 elements, int64 | 371.4 | 148.0 | 2.51× faster |
| isscalar | 3 elements | 684.5 | 272.7 | 2.51× faster |
| result type | 1,024 elements | 183.5 | 73.1 | 2.51× faster |
| log1p | 1,024 elements | 8,332.2 | 3,310.8 | 2.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,139.6 | 452.4 | 2.52× faster |
| Output reuse: ceil | 8 × 3, float64 | 392.8 | 155.9 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,074.0 | 426.0 | 2.52× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,867.8 | 740.7 | 2.52× faster |
| integer maximum | 3 elements, int64 | 372.2 | 147.6 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.5 | 1,150.0 | 2.52× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,034.0 | 6,749.5 | 2.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,042.5 | 6,741.0 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,875.0 | 741.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,405.5 | 2,136.0 | 2.53× faster |
| isscalar | 1,024 elements | 685.9 | 270.9 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,204.0 | 9,160.0 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 898.5 | 354.5 | 2.53× faster |
| Output reuse: rint | 8 × 3, float64 | 397.9 | 156.8 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,265.5 | 498.5 | 2.54× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.5 | 427.5 | 2.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 832.1 | 327.7 | 2.54× faster |
| where | 1,024 elements | 1,712.7 | 674.4 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,343.5 | 529.0 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,809.0 | 5,042.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,116.0 | 1,226.5 | 2.54× faster |
| operator.floordiv | 3 elements | 436.8 | 171.9 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,588.0 | 2,196.0 | 2.54× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,486.1 | 584.0 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,394.5 | 548.0 | 2.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,343.0 | 1,705.0 | 2.55× faster |
| Output reuse: round | 8 × 3, float64 | 940.1 | 369.0 | 2.55× faster |
| interp.unordered | 3 elements | 795.4 | 312.1 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.0 | 428.5 | 2.55× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 704.5 | 275.5 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 421.0 | 2.56× faster |
| reshape | 3 elements | 645.6 | 252.3 | 2.56× faster |
| integer operator.not equal | 1,024 elements, int64 | 679.4 | 265.4 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,108.5 | 1,214.0 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,364.0 | 532.5 | 2.56× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,375.5 | 536.5 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,520.5 | 9,164.0 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,658.5 | 2,203.5 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,325.5 | 515.5 | 2.57× faster |
| operator.right shift | 3 elements | 416.2 | 161.7 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,592.0 | 2,172.5 | 2.57× faster |
| matmul | 1,024 elements | 853.2 | 331.4 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,275.5 | 2,049.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.0 | 418.5 | 2.58× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 682.5 | 264.5 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,373.0 | 2,082.0 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,286.0 | 497.0 | 2.59× faster |
| vstack | 1,024 elements | 2,395.3 | 925.6 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,354.0 | 523.0 | 2.59× faster |
| interp | 3 elements | 793.5 | 305.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.5 | 2,040.5 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,554.0 | 9,064.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,173.5 | 1,221.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,097.0 | 1,191.0 | 2.60× faster |
| Output reuse: invert | 8 × 3, int64 | 383.7 | 147.5 | 2.60× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,988.1 | 3,454.5 | 2.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,336.5 | 513.5 | 2.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,021.0 | 6,534.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,473.0 | 564.0 | 2.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,630.0 | 2,155.5 | 2.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,389.5 | 531.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,376.0 | 2,052.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,339.0 | 511.0 | 2.62× faster |
| log2 | 1,024 elements | 7,392.7 | 2,819.9 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,748.0 | 2,192.5 | 2.62× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 846.1 | 322.6 | 2.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,125.5 | 6,910.0 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.5 | 538.0 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,092.5 | 6,503.5 | 2.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 551.5 | 2.63× faster |
| operator.left shift | 3 elements | 423.0 | 160.8 | 2.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,245.0 | 8,059.5 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,805.0 | 2,200.5 | 2.64× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.4 | 151.7 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.5 | 407.5 | 2.64× faster |
| Arguments: tobytes order | 8 × 3, float64 | 403.7 | 152.6 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,388.5 | 2,036.5 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.5 | 398.5 | 2.65× faster |
| integer operator.absolute | 1,024 elements, int64 | 677.0 | 255.8 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,337.0 | 504.5 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,534.0 | 6,993.5 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,308.0 | 9,546.0 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,188.0 | 448.0 | 2.65× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.5 | 533.0 | 2.65× faster |
| in-place mod | 3 elements | 897.0 | 337.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,832.0 | 8,565.0 | 2.67× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,069.5 | 1,150.9 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,316.5 | 493.5 | 2.67× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,009.7 | 752.8 | 2.67× faster |
| integer operator.bitwise and | 3 elements, int64 | 412.6 | 154.5 | 2.67× faster |
| maximum | 1,024 elements | 750.1 | 280.7 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,188.5 | 1,193.0 | 2.67× faster |
| integer operator.bitwise or | 3 elements, int64 | 411.6 | 154.0 | 2.67× faster |
| Output reuse: positive | 8 × 3, float64 | 394.3 | 147.5 | 2.67× faster |
| operator.xor | 3 elements | 413.8 | 154.7 | 2.67× faster |
| sign | 3 elements | 360.1 | 134.6 | 2.68× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,924.0 | 5,578.0 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,060.0 | 396.0 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 400.6 | 149.6 | 2.68× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,335.0 | 498.5 | 2.68× faster |
| in-place bitwise xor | 1,024 elements | 1,165.0 | 435.0 | 2.68× faster |
| squeeze | 1 × 3 | 287.4 | 107.3 | 2.68× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,053.0 | 393.0 | 2.68× faster |
| count nonzero | 3 elements | 269.0 | 100.2 | 2.68× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,056.9 | 1,883.0 | 2.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,901.5 | 9,270.0 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,361.0 | 506.5 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,393.0 | 518.0 | 2.69× faster |
| dot | 1,024 elements | 640.4 | 238.0 | 2.69× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,470.0 | 546.3 | 2.69× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,062.0 | 7,079.5 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,270.8 | 3,442.1 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 396.5 | 147.2 | 2.69× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 681.5 | 253.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,357.5 | 1,244.5 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 405.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,780.5 | 1,400.0 | 2.70× faster |
| Output reuse: abs | 8 × 3, float64 | 397.8 | 147.3 | 2.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,046.5 | 1,126.5 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,203.5 | 445.0 | 2.70× faster |
| arccos | 1,024 elements | 6,348.3 | 2,346.0 | 2.71× faster |
| integer operator.equal | 3 elements, int64 | 393.3 | 145.2 | 2.71× faster |
| eye | 2 × 2 | 985.8 | 363.4 | 2.71× faster |
| integer operator.less | 3 elements, int64 | 393.8 | 145.1 | 2.71× faster |
| Output reuse: negative | 8 × 3, float64 | 414.7 | 152.7 | 2.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,799.5 | 3,976.1 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 394.3 | 145.1 | 2.72× faster |
| Output reuse: isfinite | 8 × 3, float64 | 404.2 | 148.7 | 2.72× faster |
| Output reuse: fabs | 8 × 3, float64 | 404.9 | 148.7 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,405.5 | 516.0 | 2.72× faster |
| sqrt | 3 elements | 327.6 | 120.2 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.5 | 438.0 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,028.0 | 6,976.5 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,164.0 | 426.5 | 2.73× faster |
| integer operator.greater equal | 3 elements, int64 | 395.0 | 144.6 | 2.73× faster |
| integer operator.greater | 3 elements, int64 | 394.7 | 144.3 | 2.74× faster |
| array equiv | 1,024 elements | 1,924.4 | 703.5 | 2.74× faster |
| integer operator.not equal | 3 elements, int64 | 394.2 | 144.1 | 2.74× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,803.2 | 4,678.5 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,546.0 | 8,602.5 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,324.5 | 483.5 | 2.74× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,487.6 | 542.6 | 2.74× faster |
| diag | 3 elements | 975.1 | 355.4 | 2.74× faster |
| array equal | 1,024 elements | 1,654.2 | 602.2 | 2.75× faster |
| Arguments: unique equal nan | 512 elements | 10,902.9 | 3,968.7 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,341.0 | 488.0 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 391.5 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,833.6 | 4,669.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,185.0 | 1,522.5 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,099.0 | 1,490.0 | 2.75× faster |
| sort | 3 elements, non-monotonic | 832.5 | 301.9 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,362.0 | 1,580.0 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.5 | 400.0 | 2.76× faster |
| linspace: dtype=float64 | 512 samples | 5,548.9 | 2,009.4 | 2.76× faster |
| minimum | 1,024 elements | 767.2 | 277.7 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,555.5 | 1,647.5 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,376.5 | 2,305.0 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,162.4 | 419.2 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.5 | 399.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,470.0 | 2,332.5 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.5 | 389.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,388.5 | 1,218.5 | 2.78× faster |
| in-place floor divide | 3 elements | 933.0 | 335.5 | 2.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 701.0 | 252.0 | 2.78× faster |
| negative | 3 elements | 343.4 | 123.4 | 2.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,370.0 | 1,567.0 | 2.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,616.0 | 1,655.0 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.5 | 429.5 | 2.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,433.0 | 1,586.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,453.0 | 2,306.5 | 2.80× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,377.5 | 5,490.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,265.5 | 1,522.5 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,052.5 | 2,874.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,583.0 | 1,277.5 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,044.0 | 6,787.0 | 2.81× faster |
| left shift | 1,024 elements | 659.2 | 234.9 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,292.0 | 1,528.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,410.5 | 2,282.0 | 2.81× faster |
| argmin | 1,024 elements | 1,164.5 | 412.9 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,577.0 | 1,268.0 | 2.82× faster |
| linspace: dtype=bool | 512 samples | 6,252.5 | 2,215.8 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,403.0 | 496.5 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 716.5 | 253.5 | 2.83× faster |
| absolute | 3 elements | 343.0 | 121.3 | 2.83× faster |
| arange | 3 elements | 365.6 | 129.2 | 2.83× faster |
| random.randint | 1,024 elements | 11,589.8 | 4,092.7 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,336.0 | 1,177.5 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.5 | 423.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,323.0 | 1,525.5 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,442.5 | 1,567.0 | 2.84× faster |
| fliplr | 1,024 elements | 347.3 | 122.5 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.5 | 412.5 | 2.84× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,952.5 | 5,267.5 | 2.84× faster |
| 2D vector absolute value | pre-existing rows | 343.0 | 120.8 | 2.84× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,129.4 | 1,101.7 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,271.5 | 447.5 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,344.0 | 1,528.5 | 2.84× faster |
| diag | 32 elements | 1,265.0 | 445.1 | 2.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,090.5 | 1,087.0 | 2.84× faster |
| integer operator.invert | 3 elements, int64 | 370.3 | 130.2 | 2.84× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,020.1 | 358.6 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,845.0 | 4,514.0 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 384.5 | 2.85× faster |
| flatnonzero | 3 elements | 888.5 | 311.7 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,518.5 | 1,583.5 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,885.0 | 2,762.5 | 2.85× faster |
| abs | 3 elements | 346.3 | 121.3 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.5 | 1,602.5 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,405.0 | 492.0 | 2.86× faster |
| column stack | 3 elements | 1,618.1 | 566.5 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,416.0 | 1,195.5 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 346.9 | 121.4 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,478.0 | 1,564.0 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,601.5 | 1,257.5 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,835.0 | 1,339.0 | 2.86× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 726.5 | 253.5 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,406.0 | 490.5 | 2.87× faster |
| vstack | 3 elements | 1,828.9 | 637.3 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,377.5 | 1,524.5 | 2.87× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,375.6 | 3,264.3 | 2.87× faster |
| operator.right shift | 1,024 elements | 866.3 | 301.4 | 2.87× faster |
| Output reuse: sign | 512 × 3, float64 | 1,734.3 | 602.9 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,278.5 | 2,181.0 | 2.88× faster |
| Arguments: index range | 512 × 3, float64 | 26,990.9 | 9,375.3 | 2.88× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,451.7 | 503.9 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.5 | 441.5 | 2.88× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,911.6 | 663.0 | 2.88× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,551.1 | 3,309.3 | 2.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.5 | 394.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.0 | 1,529.0 | 2.89× faster |
| integer true divide | 3 elements, int64 | 837.4 | 289.9 | 2.89× faster |
| integer divide | 3 elements, int64 | 830.4 | 287.2 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.0 | 410.0 | 2.89× faster |
| diff | 1,024 elements | 2,315.0 | 800.0 | 2.89× faster |
| integer operator.positive | 3 elements, int64 | 367.4 | 126.9 | 2.90× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 744.0 | 256.5 | 2.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 859.7 | 296.3 | 2.90× faster |
| arange | 1,024 elements | 669.9 | 230.6 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,609.5 | 1,242.0 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,192.5 | 409.5 | 2.91× faster |
| fliplr | 3 elements | 355.1 | 121.9 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,379.5 | 473.0 | 2.92× faster |
| integer positive | 1,024 elements, int64 | 568.2 | 194.7 | 2.92× faster |
| linspace: dtype=int64 | 512 samples | 7,127.2 | 2,441.8 | 2.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,483.2 | 850.5 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,129.5 | 1,071.5 | 2.92× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,233.8 | 763.9 | 2.92× faster |
| integer operator.absolute | 3 elements, int64 | 374.9 | 128.2 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,680.5 | 1,258.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,616.0 | 2,260.0 | 2.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,422.0 | 485.1 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,464.0 | 1,522.5 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,450.0 | 1,516.0 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.5 | 415.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,677.0 | 1,252.0 | 2.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,865.8 | 634.6 | 2.94× faster |
| array equiv | 3 elements | 1,487.6 | 505.9 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.0 | 417.5 | 2.94× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 597.7 | 203.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,556.5 | 1,886.0 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.5 | 411.5 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,785.5 | 6,036.0 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,266.0 | 429.5 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.0 | 432.5 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,793.0 | 1,284.0 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,827.0 | 618.4 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,342.5 | 454.0 | 2.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,963.0 | 6,074.5 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,367.5 | 461.5 | 2.96× faster |
| in-place power | 3 elements | 443.0 | 149.5 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,247.0 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,521.5 | 1,523.5 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,780.0 | 1,273.5 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,699.5 | 1,246.0 | 2.97× faster |
| broadcast arrays | 3 elements | 1,049.4 | 353.3 | 2.97× faster |
| Arguments: take clip | 8 × 3, float64 | 964.5 | 324.7 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,255.5 | 422.5 | 2.97× faster |
| 2D vector unary plus | pre-existing rows | 377.2 | 126.9 | 2.97× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,410.0 | 1,818.0 | 2.98× faster |
| 3D vector unary plus | pre-existing rows | 378.1 | 126.9 | 2.98× faster |
| expm1 | 1,024 elements | 7,452.5 | 2,501.2 | 2.98× faster |
| integer operator.negative | 3 elements, int64 | 389.0 | 130.4 | 2.98× faster |
| vecdot | 1,024 elements | 827.9 | 277.1 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,020.5 | 5,023.5 | 2.99× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,450.5 | 5,159.5 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,873.5 | 1,292.5 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,376.0 | 1,789.5 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,376.5 | 458.0 | 3.01× faster |
| array equal | 3 elements | 1,287.8 | 428.0 | 3.01× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,799.0 | 1,593.0 | 3.01× faster |
| broadcast arrays | 1,024 elements | 1,063.3 | 352.9 | 3.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,467.9 | 818.9 | 3.01× faster |
| Arguments: take wrap | 8 × 3, float64 | 999.9 | 331.5 | 3.02× faster |
| operator.matmul | 1,024 elements | 895.8 | 296.9 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,435.5 | 475.5 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.0 | 444.5 | 3.02× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,160.5 | 715.0 | 3.02× faster |
| random.rand | 3 elements | 530.4 | 175.4 | 3.02× faster |
| stack | 1,024 elements | 2,633.2 | 870.6 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,324.0 | 1,426.5 | 3.03× faster |
| in-place left shift | 1,024 elements | 1,149.5 | 379.0 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,368.5 | 451.0 | 3.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,926.5 | 1,623.5 | 3.03× faster |
| operator.divmod | 1,024 elements | 10,150.9 | 3,343.0 | 3.04× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,092.5 | 688.0 | 3.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,355.0 | 1,757.0 | 3.05× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,413.5 | 463.5 | 3.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,284.0 | 421.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,234.0 | 732.1 | 3.05× faster |
| inner | 1,024 elements | 868.7 | 284.6 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,911.5 | 1,608.5 | 3.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,594.0 | 7,070.0 | 3.05× faster |
| bool | scalar 1,024 | 255.4 | 83.6 | 3.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.0 | 426.5 | 3.06× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,559.0 | 1,163.0 | 3.06× faster |
| integer divmod | 1,024 elements, int64 | 10,106.9 | 3,302.5 | 3.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,374.5 | 449.0 | 3.06× faster |
| interp.unordered | 1,024 elements | 61,939.8 | 20,229.9 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.0 | 420.5 | 3.06× faster |
| bool | scalar 3 | 255.8 | 83.5 | 3.06× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,605.5 | 1,175.5 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,779.0 | 1,232.0 | 3.07× faster |
| integer operator.true divide | 3 elements, int64 | 853.6 | 278.1 | 3.07× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,341.5 | 762.5 | 3.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,717.5 | 1,210.5 | 3.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,883.0 | 1,261.5 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,391.0 | 1,426.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,265.0 | 735.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,364.5 | 442.5 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.0 | 422.0 | 3.09× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,695.2 | 4,438.7 | 3.09× faster |
| isneginf | 1,024 elements | 1,776.8 | 574.9 | 3.09× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,581.0 | 1,158.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,855.0 | 1,246.0 | 3.09× faster |
| ix  | 1,024 elements | 1,859.5 | 600.7 | 3.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,136.5 | 367.0 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,648.5 | 6,983.0 | 3.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,632.5 | 1,171.5 | 3.10× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 752.0 | 242.0 | 3.11× faster |
| eye | 32 × 32 | 1,453.0 | 467.0 | 3.11× faster |
| integer floor divide | 1,024 elements, int64 | 8,298.6 | 2,666.2 | 3.11× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,937.8 | 2,228.5 | 3.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,391.0 | 446.5 | 3.12× faster |
| nanmin | 1,024 elements, finite/NaN | 2,790.1 | 894.9 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,991.0 | 1,278.5 | 3.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,924.3 | 936.5 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,576.5 | 1,464.5 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,623.5 | 1,479.5 | 3.13× faster |
| operator.floordiv | 1,024 elements | 8,311.2 | 2,659.3 | 3.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,434.0 | 6,853.0 | 3.13× faster |
| Output reuse: fmax | 8 × 3, float64 | 668.1 | 213.3 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.0 | 1,409.5 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,123.5 | 2,590.0 | 3.14× faster |
| ptp | 1,024 elements | 2,578.3 | 821.9 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,244.0 | 5,815.5 | 3.14× faster |
| linspace: retstep=True | 512 samples | 5,319.5 | 1,694.2 | 3.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,907.5 | 1,242.5 | 3.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,862.0 | 1,545.5 | 3.15× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.6 | 116.2 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,446.0 | 1,413.0 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,420.5 | 451.0 | 3.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,443.0 | 1,409.5 | 3.15× faster |
| squared length | 1,024 elements | 719.8 | 228.0 | 3.16× faster |
| cross | 1,024 × 3 | 22,385.9 | 7,089.8 | 3.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,865.0 | 1,222.5 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,230.0 | 389.0 | 3.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 668.3 | 211.3 | 3.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,321.5 | 5,786.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,768.5 | 1,190.0 | 3.17× faster |
| Array protocol: contains | 1,024 int64 elements | 1,744.9 | 549.9 | 3.17× faster |
| around.decimals | 3 elements | 3,125.0 | 983.2 | 3.18× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.5 | 412.5 | 3.18× faster |
| all | 1,024 elements | 2,024.0 | 635.1 | 3.19× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,899.6 | 595.4 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,357.5 | 425.0 | 3.19× faster |
| trace | 32 × 32 | 1,013.2 | 317.2 | 3.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,429.0 | 7,019.5 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,001.5 | 1,252.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,446.5 | 452.0 | 3.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,323.5 | 412.0 | 3.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,295.0 | 401.5 | 3.23× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,028.1 | 938.0 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 981.6 | 303.5 | 3.23× faster |
| ix  | 3 elements | 1,876.0 | 580.0 | 3.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,346.0 | 416.0 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,402.5 | 433.0 | 3.24× faster |
| Output reuse: fmin | 8 × 3, float64 | 681.0 | 210.2 | 3.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,791.5 | 552.5 | 3.24× faster |
| diff | 3 elements | 1,692.2 | 521.3 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,190.5 | 366.5 | 3.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.5 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,527.5 | 1,085.3 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,386.5 | 426.5 | 3.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,877.0 | 884.5 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,880.5 | 1,191.5 | 3.26× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,463.0 | 8,120.3 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,599.8 | 1,103.7 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,389.5 | 425.0 | 3.27× faster |
| log10 | 1,024 elements | 9,337.3 | 2,845.2 | 3.28× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,131.0 | 1,867.0 | 3.28× faster |
| in-place bitwise and | 1,024 elements | 1,113.5 | 339.0 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,414.5 | 1,340.0 | 3.29× faster |
| moveaxis | 16 × 64 | 2,075.9 | 630.0 | 3.30× faster |
| moveaxis | 1 × 3 | 2,083.6 | 631.9 | 3.30× faster |
| 2D vector negation | pre-existing rows | 384.7 | 116.6 | 3.30× faster |
| Array method: prod | 3 elements | 674.9 | 204.5 | 3.30× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,429.8 | 433.1 | 3.30× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,942.7 | 889.6 | 3.31× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,896.3 | 573.2 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,417.0 | 1,335.0 | 3.31× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,572.1 | 3,496.5 | 3.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,495.0 | 1,358.0 | 3.31× faster |
| sin | 1,024 elements | 6,817.4 | 2,056.7 | 3.31× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,043.0 | 314.5 | 3.32× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,429.8 | 431.1 | 3.32× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,495.0 | 5,560.5 | 3.33× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,414.8 | 424.8 | 3.33× faster |
| Array method: prod | 1,024 elements | 1,711.0 | 513.3 | 3.33× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 689.5 | 206.7 | 3.34× faster |
| cumsum | 1,024 elements | 3,899.6 | 1,167.5 | 3.34× faster |
| Output reuse: stack | 8 × 3, float64 | 2,257.7 | 675.4 | 3.34× faster |
| take | 3 elements | 841.3 | 251.2 | 3.35× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,154.0 | 641.7 | 3.36× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,419.1 | 422.5 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,143.0 | 1,826.0 | 3.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,112.5 | 1,221.5 | 3.37× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,070.0 | 317.0 | 3.38× faster |
| distance | 1,024 elements | 2,347.9 | 695.5 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 719.0 | 212.7 | 3.38× faster |
| Array method: max | 3 elements | 539.7 | 159.6 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 896.8 | 263.5 | 3.40× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,974.0 | 1,167.5 | 3.40× faster |
| in-place bitwise or | 1,024 elements | 1,171.5 | 344.0 | 3.41× faster |
| integer operator.positive | 1,024 elements, int64 | 651.2 | 191.2 | 3.41× faster |
| Output reuse: argmin | 8 × 3, float64 | 894.4 | 261.9 | 3.42× faster |
| isposinf | 1,024 elements | 2,191.1 | 640.5 | 3.42× faster |
| frombuffer.writable | 3 elements | 736.0 | 214.9 | 3.42× faster |
| trace | 1 × 3 | 990.1 | 289.0 | 3.43× faster |
| Array method: min | 3 elements | 549.8 | 160.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,648.0 | 1,350.0 | 3.44× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,529.5 | 1,025.0 | 3.44× faster |
| Arguments: index range | 8 × 3, float64 | 2,180.3 | 632.8 | 3.45× faster |
| 3D vector negation | pre-existing rows | 401.1 | 116.4 | 3.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,716.2 | 3,977.1 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,520.0 | 1,310.5 | 3.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 656.8 | 190.4 | 3.45× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,365.5 | 395.5 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,826.0 | 3,422.0 | 3.46× faster |
| stack | 3 elements | 1,774.0 | 513.1 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,441.5 | 1,284.5 | 3.46× faster |
| Array method: sum | 1,024 elements | 781.6 | 225.7 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 816.8 | 234.8 | 3.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,178.0 | 338.5 | 3.48× faster |
| hstack | 1,024 elements | 1,868.9 | 536.9 | 3.48× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,059.0 | 591.5 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,520.0 | 1,871.5 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,526.5 | 3,594.5 | 3.48× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,624.5 | 5,621.5 | 3.49× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,013.0 | 6,010.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,304.5 | 373.0 | 3.50× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 727.8 | 207.9 | 3.50× faster |
| nanmax | 1,024 elements, finite/NaN | 2,836.8 | 809.3 | 3.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,547.0 | 1,296.5 | 3.51× faster |
| operator.left shift | 1,024 elements | 763.9 | 217.6 | 3.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,609.5 | 1,311.5 | 3.51× faster |
| sin out | 512 elements | 4,014.9 | 1,141.0 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,297.0 | 1,786.5 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,226.2 | 915.1 | 3.53× faster |
| Arguments: fromiter count | 512 Python integers | 10,298.0 | 2,917.8 | 3.53× faster |
| rollaxis | 1 × 3 | 624.0 | 176.4 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,835.0 | 3,627.5 | 3.54× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,504.5 | 1,273.0 | 3.54× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,196.5 | 5,425.0 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,498.5 | 6,067.5 | 3.54× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,542.9 | 717.6 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,547.0 | 3,257.5 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,465.0 | 1,259.0 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,645.0 | 5,528.0 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 827.2 | 232.6 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,716.5 | 3,293.5 | 3.56× faster |
| identity | 2 × 2 | 1,442.5 | 405.4 | 3.56× faster |
| rollaxis | 16 × 64 | 631.4 | 177.3 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,165.4 | 327.2 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,371.0 | 3,192.0 | 3.56× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,956.5 | 5,602.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,391.5 | 390.5 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 848.0 | 237.9 | 3.56× faster |
| where(condition): 2d | 512 × 2 | 5,563.5 | 1,560.2 | 3.57× faster |
| 2D vector addition | indexed row, tuple as left operand | 869.8 | 243.9 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,920.0 | 1,376.0 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 864.9 | 241.8 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,410.0 | 3,464.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,540.0 | 3,499.0 | 3.58× faster |
| Output reuse: minimum | 8 × 3, float64 | 679.0 | 189.1 | 3.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,496.0 | 1,252.0 | 3.59× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,954.2 | 544.0 | 3.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,612.5 | 1,284.0 | 3.59× faster |
| Output reuse: cos | 512 × 3, float64 | 10,663.7 | 2,965.6 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,545.0 | 1,539.0 | 3.60× faster |
| 2D vector addition | existing row, tuple as right operand | 716.5 | 198.8 | 3.60× faster |
| Output reuse: sin | 512 × 3, float64 | 10,294.4 | 2,854.5 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,564.5 | 3,204.5 | 3.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,611.0 | 7,636.0 | 3.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,530.0 | 1,252.5 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,959.0 | 6,071.0 | 3.62× faster |
| Output reuse: maximum | 8 × 3, float64 | 679.9 | 187.8 | 3.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,580.0 | 1,540.5 | 3.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,536.5 | 1,251.5 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 826.2 | 227.0 | 3.64× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,768.0 | 5,973.5 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,228.5 | 3,077.5 | 3.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,649.3 | 997.0 | 3.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,546.0 | 1,241.0 | 3.66× faster |
| Array protocol: iter | 1,024 int64 elements | 29,144.2 | 7,938.6 | 3.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,186.5 | 322.6 | 3.68× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,184.5 | 321.9 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,613.0 | 1,524.0 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,647.0 | 1,532.5 | 3.68× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,406.7 | 652.8 | 3.69× faster |
| Array method: any | 3 elements | 1,351.5 | 365.4 | 3.70× faster |
| linspace: endpoint=False | 512 samples | 4,656.0 | 1,258.7 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 857.9 | 231.9 | 3.70× faster |
| fromiter | 1,024 elements | 19,905.7 | 5,376.1 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 837.7 | 226.2 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,890.5 | 1,319.5 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,612.5 | 1,243.5 | 3.71× faster |
| Output reuse: tan | 512 × 3, float64 | 11,191.5 | 3,016.9 | 3.71× faster |
| amin | 1,024 elements | 1,452.3 | 391.4 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,050.0 | 2,977.5 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,647.0 | 1,251.5 | 3.71× faster |
| Output reuse: positive | 512 × 3, float64 | 1,010.3 | 271.9 | 3.72× faster |
| linalg.norm | 1,024 elements | 1,172.5 | 314.5 | 3.73× faster |
| cos | 1,024 elements | 7,613.4 | 2,034.4 | 3.74× faster |
| around | 1,024 elements | 1,731.3 | 462.3 | 3.74× faster |
| expand dims | 1,024 elements | 1,273.5 | 338.8 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,550.5 | 1,208.0 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,458.5 | 3,571.0 | 3.77× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 704.9 | 186.7 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,485.0 | 1,185.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,040.0 | 1,067.0 | 3.79× faster |
| argwhere | 1,024 elements | 5,204.1 | 1,374.1 | 3.79× faster |
| identity | 32 × 32 | 1,933.5 | 510.1 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,047.0 | 3,177.5 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,753.0 | 1,253.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,039.0 | 2,908.5 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,502.0 | 658.5 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,840.0 | 5,220.0 | 3.80× faster |
| Output reuse: not equal | 8 × 3, float64 | 663.1 | 174.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,330.5 | 1,923.5 | 3.81× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,112.3 | 291.8 | 3.81× faster |
| Output reuse: less | 8 × 3, float64 | 658.5 | 172.5 | 3.82× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,202.5 | 576.5 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 866.9 | 226.6 | 3.83× faster |
| Output reuse: equal | 8 × 3, float64 | 655.1 | 171.2 | 3.83× faster |
| int64 | scalar 3 | 312.6 | 81.6 | 3.83× faster |
| int64 | scalar 1,024 | 312.9 | 81.6 | 3.83× faster |
| intp | scalar 3 | 311.4 | 81.1 | 3.84× faster |
| expand dims | 3 elements | 1,246.5 | 324.6 | 3.84× faster |
| intp | scalar 1,024 | 312.5 | 81.3 | 3.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,493.0 | 1,689.0 | 3.84× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,228.5 | 579.5 | 3.85× faster |
| full like | 3 elements | 846.6 | 220.1 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,863.0 | 3,081.0 | 3.85× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,484.5 | 385.5 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,151.5 | 3,154.5 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 907.2 | 235.2 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,990.5 | 1,034.5 | 3.86× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,617.3 | 419.1 | 3.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 663.1 | 171.7 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,359.5 | 3,456.0 | 3.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,586.0 | 1,444.0 | 3.87× faster |
| Output reuse: greater equal | 8 × 3, float64 | 657.8 | 169.5 | 3.88× faster |
| ravel multi index | 3 elements | 1,014.4 | 261.3 | 3.88× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,641.9 | 422.3 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,369.0 | 1,635.0 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,905.5 | 1,001.5 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,771.5 | 1,477.5 | 3.91× faster |
| Arguments: searchsorted right | 8 elements | 945.5 | 242.0 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,939.5 | 3,562.0 | 3.91× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,873.5 | 989.0 | 3.92× faster |
| outer | 1,024 elements | 12,216.0 | 3,112.6 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,806.5 | 1,478.5 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,133.5 | 543.0 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,460.0 | 3,422.5 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,168.0 | 551.0 | 3.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,636.5 | 1,431.5 | 3.94× faster |
| unique: return index | 512 elements | 14,438.0 | 3,665.9 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,073.5 | 2,805.0 | 3.95× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,244.5 | 568.5 | 3.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,973.0 | 1,258.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,317.0 | 2,861.5 | 3.95× faster |
| degrees | 1,024 elements | 1,756.1 | 443.6 | 3.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,742.5 | 1,450.5 | 3.96× faster |
| Output reuse: greater | 8 × 3, float64 | 667.3 | 168.4 | 3.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,350.0 | 593.0 | 3.96× faster |
| 3D vector addition | indexed row, tuple as right operand | 886.7 | 223.6 | 3.97× faster |
| rad2deg | 1,024 elements | 1,750.9 | 441.2 | 3.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,155.5 | 1,802.5 | 3.97× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,364.0 | 594.5 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,048.5 | 2,778.0 | 3.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,440.5 | 3,123.0 | 3.98× faster |
| tan | 1,024 elements | 8,168.3 | 2,048.9 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,035.0 | 1,258.5 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,301.0 | 575.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,434.5 | 608.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.5 | 574.5 | 4.00× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,502.0 | 374.5 | 4.01× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,444.0 | 608.5 | 4.02× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,320.5 | 576.0 | 4.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,160.3 | 287.9 | 4.03× faster |
| Output reuse: std | 512 × 3, float64 | 29,426.8 | 7,297.3 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,810.0 | 3,172.0 | 4.04× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,242.0 | 554.5 | 4.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,003.5 | 1,236.5 | 4.05× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,431.0 | 600.0 | 4.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,437.0 | 600.5 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,056.5 | 1,245.5 | 4.06× faster |
| Array protocol: iter | 3 int64 elements | 573.8 | 141.3 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,494.5 | 613.0 | 4.07× faster |
| broadcast shapes | 3 elements | 1,113.6 | 273.6 | 4.07× faster |
| clip | 1,024 elements | 2,273.4 | 558.1 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,275.0 | 312.5 | 4.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,338.0 | 573.0 | 4.08× faster |
| bincount | 1,024 elements | 1,282.3 | 314.2 | 4.08× faster |
| positive | 1,024 elements | 830.2 | 203.3 | 4.08× faster |
| Output reuse: var | 512 × 3, float64 | 28,376.4 | 6,943.0 | 4.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,401.0 | 586.5 | 4.09× faster |
| broadcast shapes | 1,024 elements | 1,122.7 | 274.1 | 4.10× faster |
| amax | 1,024 elements | 1,433.2 | 349.9 | 4.10× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,168.0 | 528.0 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,090.5 | 3,187.5 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,499.5 | 608.5 | 4.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,326.5 | 566.0 | 4.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,832.1 | 688.9 | 4.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,164.5 | 526.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,279.5 | 553.0 | 4.12× faster |
| linalg.det | 32 × 32 | 9,599.3 | 2,328.2 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,298.5 | 556.5 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,133.5 | 2,690.5 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,195.5 | 530.0 | 4.14× faster |
| full | 3 elements | 701.1 | 169.2 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,385.5 | 575.5 | 4.15× faster |
| round | 1,024 elements | 1,328.0 | 319.8 | 4.15× faster |
| ones | 1,024 elements | 1,059.8 | 255.1 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,303.5 | 553.5 | 4.16× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,403.5 | 577.5 | 4.16× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,800.4 | 2,353.4 | 4.16× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,233.5 | 536.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,417.5 | 579.5 | 4.17× faster |
| determinant | 32 × 32 | 9,580.6 | 2,296.2 | 4.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,527.0 | 605.5 | 4.17× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,826.2 | 2,353.5 | 4.18× faster |
| meshgrid | two 32-element vectors | 11,512.3 | 2,752.2 | 4.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,951.5 | 1,183.5 | 4.18× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,439.0 | 582.5 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,357.5 | 563.0 | 4.19× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,317.5 | 314.5 | 4.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,692.7 | 7,079.2 | 4.19× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,196.0 | 523.0 | 4.20× faster |
| Arguments: var correction | 512 × 3, float64 | 28,314.6 | 6,734.1 | 4.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,309.4 | 3,162.5 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,511.0 | 596.5 | 4.21× faster |
| Arguments: std correction | 512 × 3, float64 | 29,546.3 | 7,010.4 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,908.0 | 3,060.0 | 4.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,474.5 | 586.5 | 4.22× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 201.0 | 4.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,931.5 | 1,165.5 | 4.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,244.0 | 764.0 | 4.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,965.6 | 7,045.8 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,878.5 | 6,788.9 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 753.0 | 177.0 | 4.25× faster |
| fabs | 1,024 elements | 1,761.9 | 413.8 | 4.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,996.5 | 3,048.0 | 4.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 878.5 | 206.0 | 4.26× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,209.5 | 518.0 | 4.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,330.0 | 779.9 | 4.27× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,743.4 | 642.5 | 4.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,440.1 | 1,740.5 | 4.27× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,143.0 | 501.0 | 4.28× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,804.4 | 6,721.6 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,170.5 | 506.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,784.0 | 1,581.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,117.0 | 492.0 | 4.30× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,025.6 | 2,095.3 | 4.31× faster |
| Output reuse: sum | 512 × 3, float64 | 8,811.5 | 2,044.1 | 4.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,191.0 | 972.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,155.5 | 1,193.5 | 4.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,751.1 | 636.4 | 4.32× faster |
| Array method: any | 1,024 elements | 3,574.2 | 824.7 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,368.0 | 546.0 | 4.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,537.5 | 585.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,370.5 | 1,238.0 | 4.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,337.5 | 308.0 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,278.0 | 523.5 | 4.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,276.5 | 523.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,316.0 | 1,220.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,389.5 | 548.0 | 4.36× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,148.5 | 491.5 | 4.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,135.5 | 488.5 | 4.37× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,384.0 | 545.1 | 4.37× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 896.0 | 204.5 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,254.0 | 513.5 | 4.39× faster |
| repeat | 3 elements | 878.3 | 199.9 | 4.39× faster |
| 2D vector subtraction | existing row, tuple as left operand | 693.2 | 157.7 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,464.0 | 1,243.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,732.5 | 848.5 | 4.40× faster |
| 2D vector addition | existing row, tuple as left operand | 693.3 | 157.6 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,183.5 | 1,177.5 | 4.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,901.0 | 884.5 | 4.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,657.0 | 1,054.5 | 4.42× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 669.6 | 151.6 | 4.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,837.3 | 415.7 | 4.42× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,744.3 | 393.6 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,570.5 | 580.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,267.5 | 511.5 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,415.5 | 544.5 | 4.44× faster |
| interp | 1,024 elements | 7,300.2 | 1,643.9 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,382.5 | 1,212.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,802.0 | 856.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,243.5 | 505.0 | 4.44× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,851.9 | 416.6 | 4.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,727.0 | 838.0 | 4.45× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 916.7 | 205.6 | 4.46× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,482.0 | 556.5 | 4.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,645.0 | 1,263.0 | 4.47× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,438.5 | 545.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,400.5 | 1,207.5 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.5 | 246.0 | 4.47× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,321.5 | 518.5 | 4.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,623.0 | 1,252.5 | 4.49× faster |
| Output reuse: right shift | 8 × 3, int64 | 749.4 | 166.9 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 566.0 | 4.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,505.5 | 1,003.0 | 4.49× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 957.5 | 213.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,295.0 | 510.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,385.5 | 1,197.0 | 4.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,234.4 | 718.6 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,515.5 | 1,224.5 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,101.5 | 244.5 | 4.51× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,528.0 | 561.0 | 4.51× faster |
| 3D vector addition | existing row, tuple as left operand | 726.5 | 161.2 | 4.51× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,264.5 | 280.5 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,369.0 | 525.0 | 4.51× faster |
| broadcast to | 3 elements | 2,075.8 | 460.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,159.5 | 1,142.0 | 4.52× faster |
| broadcast to | 1,024 elements | 2,076.1 | 459.5 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,416.0 | 1,196.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,464.0 | 544.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,523.5 | 557.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,393.0 | 527.5 | 4.54× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,278.5 | 502.0 | 4.54× faster |
| matmul | 3 elements | 734.9 | 161.9 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,638.5 | 1,242.0 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,269.0 | 279.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,430.0 | 535.0 | 4.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,813.9 | 1,940.4 | 4.54× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,132.6 | 2,668.2 | 4.55× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 700.2 | 153.7 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,480.0 | 544.0 | 4.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,477.0 | 543.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,326.0 | 509.5 | 4.57× faster |
| ravel multi index | 1,024 elements | 5,790.7 | 1,267.3 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,182.5 | 477.5 | 4.57× faster |
| ones like | 1,024 elements | 1,355.5 | 296.2 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,201.5 | 1,135.5 | 4.58× faster |
| vecdot | 3 elements | 701.8 | 153.2 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,457.0 | 536.0 | 4.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,775.3 | 604.8 | 4.59× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,519.0 | 546.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,277.5 | 1,144.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,466.0 | 534.5 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,135.5 | 5,876.5 | 4.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,557.5 | 553.5 | 4.62× faster |
| zeros like: dtype=bool | 8 elements | 1,045.6 | 226.2 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,296.5 | 496.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,401.5 | 519.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,275.5 | 491.5 | 4.63× faster |
| 3D vector subtraction | existing row, tuple as left operand | 728.1 | 157.2 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,440.5 | 526.5 | 4.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,363.0 | 294.0 | 4.64× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 872.5 | 188.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,457.5 | 5,895.5 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,197.0 | 471.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,281.5 | 489.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,538.5 | 544.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,169.5 | 1,107.5 | 4.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,279.0 | 273.0 | 4.68× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,124.0 | 239.5 | 4.69× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,364.5 | 503.0 | 4.70× faster |
| Array protocol: repr | 1,024 int64 elements | 29,664.2 | 6,307.3 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,139.0 | 5,549.5 | 4.71× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,864.4 | 820.4 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,001.5 | 1,273.0 | 4.71× faster |
| Output reuse: left shift | 8 × 3, int64 | 759.6 | 161.1 | 4.72× faster |
| where | 3 elements | 813.6 | 172.5 | 4.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,328.5 | 493.5 | 4.72× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,574.0 | 545.0 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,457.0 | 520.0 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,124.0 | 237.0 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,176.0 | 5,519.0 | 4.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,219.0 | 889.5 | 4.74× faster |
| Output reuse: radians | 512 × 3, float64 | 2,430.4 | 512.4 | 4.74× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 728.7 | 153.6 | 4.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,296.5 | 483.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,190.0 | 1,092.5 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,333.0 | 491.0 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,169.5 | 246.0 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,699.0 | 1,408.5 | 4.76× faster |
| Output reuse: stack | 512 × 3, float64 | 6,992.0 | 1,469.8 | 4.76× faster |
| nonzero | 1,024 elements | 2,925.2 | 614.5 | 4.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,345.5 | 492.5 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,455.5 | 515.5 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,396.0 | 503.0 | 4.76× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,014.6 | 2,099.9 | 4.77× faster |
| count nonzero | 1,024 elements | 786.2 | 164.8 | 4.77× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,607.5 | 546.5 | 4.77× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,456.5 | 514.5 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,437.5 | 510.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,266.0 | 1,102.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,348.5 | 491.0 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,375.5 | 496.5 | 4.78× faster |
| flatnonzero | 1,024 elements | 3,362.8 | 702.8 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,297.0 | 480.0 | 4.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,379.9 | 705.8 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,402.5 | 500.0 | 4.80× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,148.5 | 239.0 | 4.81× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,995.7 | 829.6 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,137.5 | 236.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,491.0 | 515.5 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 693.2 | 143.4 | 4.83× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,184.5 | 451.6 | 4.84× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,227.0 | 253.5 | 4.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,637.0 | 544.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,351.5 | 485.5 | 4.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,435.5 | 501.5 | 4.86× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 919.0 | 189.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,351.0 | 483.0 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,160.0 | 238.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,489.5 | 510.5 | 4.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 705.5 | 144.4 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,158.0 | 236.5 | 4.90× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,382.9 | 3,754.1 | 4.90× faster |
| meshgrid | two 3-element vectors | 10,375.0 | 2,118.4 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,531.0 | 516.5 | 4.90× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,467.5 | 503.5 | 4.90× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,266.5 | 258.0 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,995.0 | 1,016.5 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,941.5 | 1,002.0 | 4.93× faster |
| 3D vector addition | existing row, tuple as right operand | 725.2 | 147.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,327.5 | 470.5 | 4.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,359.4 | 5,113.1 | 4.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,391.5 | 280.0 | 4.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,453.5 | 493.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,593.0 | 520.5 | 4.98× faster |
| zeros like: dtype=int | 8 elements | 1,042.3 | 209.0 | 4.99× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,425.1 | 1,887.6 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,446.0 | 489.5 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 724.9 | 144.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,427.5 | 484.0 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,498.0 | 497.0 | 5.03× faster |
| array split | 1,024 elements | 5,646.4 | 1,120.9 | 5.04× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,297.0 | 455.5 | 5.04× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,396.5 | 475.0 | 5.05× faster |
| zeros like: dtype=float | 8 elements | 1,040.9 | 206.1 | 5.05× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,105.6 | 416.4 | 5.06× faster |
| prod | 1,024 elements | 2,366.8 | 466.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,924.5 | 970.5 | 5.07× faster |
| outer | 3 elements | 1,764.8 | 347.0 | 5.09× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,388.5 | 469.0 | 5.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,448.0 | 1,266.0 | 5.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,424.5 | 279.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,032.0 | 985.5 | 5.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,849.0 | 1,145.0 | 5.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,471.0 | 483.5 | 5.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,750.5 | 927.0 | 5.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,307.0 | 449.0 | 5.14× faster |
| zeros like: dtype=bool | 512 elements | 1,126.6 | 219.2 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,567.5 | 499.5 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,503.0 | 486.5 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,510.5 | 486.5 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,275.0 | 440.5 | 5.16× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,933.9 | 761.3 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,930.0 | 1,144.5 | 5.18× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,366.0 | 456.5 | 5.18× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.0 | 463.0 | 5.18× faster |
| split | 1,024 elements | 6,377.1 | 1,227.3 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,304.0 | 442.5 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,563.5 | 492.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,437.0 | 467.5 | 5.21× faster |
| Array method: sum | 3 elements | 546.3 | 104.7 | 5.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,285.5 | 437.5 | 5.22× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,267.4 | 1,007.0 | 5.23× faster |
| Array method: mean | 1,024 elements | 2,279.6 | 435.2 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,415.0 | 461.0 | 5.24× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,365.5 | 451.5 | 5.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,914.5 | 1,127.0 | 5.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,368.5 | 451.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,469.5 | 470.0 | 5.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,533.5 | 482.0 | 5.26× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,309.0 | 1,009.2 | 5.26× faster |
| deg2rad | 1,024 elements | 1,752.4 | 332.5 | 5.27× faster |
| searchsorted | 3 elements | 880.1 | 166.8 | 5.28× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,293.5 | 244.6 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,451.0 | 462.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,269.5 | 427.5 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,899.0 | 1,110.5 | 5.31× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,388.0 | 449.5 | 5.31× faster |
| arctan2 | 1,024 elements | 16,678.9 | 3,137.4 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,243.5 | 422.0 | 5.32× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,654.7 | 499.3 | 5.32× faster |
| zeros like: dtype=float | 512 elements | 1,279.8 | 240.7 | 5.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,727.5 | 886.5 | 5.33× faster |
| radians | 1,024 elements | 1,773.2 | 332.1 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,473.0 | 461.5 | 5.36× faster |
| array split | 3 elements | 5,015.5 | 934.3 | 5.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,576.3 | 1,036.4 | 5.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,211.0 | 7,643.5 | 5.39× faster |
| split | 3 elements | 5,535.4 | 1,026.6 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,258.5 | 418.0 | 5.40× faster |
| zeros like: dtype=int | 512 elements | 1,300.6 | 240.4 | 5.41× faster |
| integer operator.matmul | 3 elements, int64 | 769.5 | 142.1 | 5.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,614.5 | 848.5 | 5.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,697.5 | 863.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,636.5 | 851.5 | 5.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,652.2 | 854.3 | 5.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,245.5 | 410.5 | 5.47× faster |
| sinh | 1,024 elements | 14,146.9 | 2,567.2 | 5.51× faster |
| array | 1,024 elements | 30,287.9 | 5,478.0 | 5.53× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,359.0 | 426.5 | 5.53× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,762.4 | 1,570.6 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,787.5 | 854.5 | 5.60× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,219.6 | 573.6 | 5.61× faster |
| Output reuse: mean | 512 × 3, float64 | 11,415.2 | 2,027.3 | 5.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,861.5 | 860.5 | 5.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,916.7 | 868.1 | 5.66× faster |
| Arguments: interp period | 8 elements | 9,163.6 | 1,616.4 | 5.67× faster |
| in-place bitwise or | 3 elements | 864.5 | 152.0 | 5.69× faster |
| argsort | 3 elements, non-monotonic | 1,156.8 | 203.3 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,894.5 | 860.0 | 5.69× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,286.5 | 399.5 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,659.0 | 814.0 | 5.72× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,656.1 | 3,940.3 | 5.75× faster |
| in-place bitwise xor | 3 elements | 862.5 | 150.0 | 5.75× faster |
| in-place bitwise and | 3 elements | 858.0 | 149.0 | 5.76× faster |
| Array method: all | 3 elements | 1,024.4 | 176.6 | 5.80× faster |
| in-place right shift | 3 elements | 884.0 | 152.0 | 5.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,150.0 | 1,055.5 | 5.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,327.5 | 1,079.0 | 5.86× faster |
| Output reuse: take | 512 × 3, float64 | 3,495.3 | 593.9 | 5.89× faster |
| in-place left shift | 3 elements | 890.0 | 151.0 | 5.89× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,421.3 | 410.3 | 5.90× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,893.0 | 490.2 | 5.90× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,085.5 | 3,571.5 | 5.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,574.1 | 11,368.5 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,121.0 | 1,354.5 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,357.5 | 1,391.0 | 6.01× faster |
| operator.matmul | 3 elements | 785.1 | 129.8 | 6.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,578.5 | 590.0 | 6.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,607.0 | 594.5 | 6.07× faster |
| argmax | 3 elements | 934.7 | 154.0 | 6.07× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,283.4 | 11,203.8 | 6.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,914.5 | 804.5 | 6.11× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,158.2 | 679.4 | 6.12× faster |
| inner | 3 elements | 732.4 | 119.3 | 6.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,103.5 | 1,318.5 | 6.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,271.5 | 1,345.0 | 6.15× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,630.9 | 427.6 | 6.15× faster |
| Array method: mean | 3 elements | 1,889.0 | 306.8 | 6.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,592.0 | 582.5 | 6.17× faster |
| argmin | 3 elements | 936.0 | 151.7 | 6.17× faster |
| isclose | 1,024 elements | 17,376.5 | 2,810.5 | 6.18× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,641.1 | 426.8 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,465.0 | 1,360.5 | 6.22× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,075.8 | 974.1 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,478.0 | 1,358.5 | 6.24× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,207.2 | 353.3 | 6.25× faster |
| hstack | 3 elements | 1,223.8 | 194.7 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,283.5 | 1,312.0 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,472.5 | 1,333.5 | 6.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,843.0 | 1,077.0 | 6.35× faster |
| 2D vector cross product | pre-existing rows | 447.0 | 70.0 | 6.39× faster |
| tile | 1,024 elements | 2,806.5 | 438.2 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,577.8 | 402.0 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,792.0 | 1,052.5 | 6.45× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,121.3 | 793.3 | 6.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,776.3 | 9,497.5 | 6.50× faster |
| sum | 1,024 elements | 1,540.3 | 234.9 | 6.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,305.0 | 350.5 | 6.58× faster |
| allclose | 1,024 elements | 19,100.4 | 2,894.1 | 6.60× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,784.7 | 5,543.7 | 6.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,352.5 | 353.5 | 6.65× faster |
| Output reuse: all | 512 × 3, float64 | 8,244.7 | 1,233.8 | 6.68× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,652.9 | 9,375.8 | 6.68× faster |
| ones like | 3 elements | 1,080.9 | 161.6 | 6.69× faster |
| round | 3 elements | 894.4 | 133.0 | 6.72× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,856.5 | 274.5 | 6.76× faster |
| Output reuse: sum | 8 × 3, float64 | 1,847.3 | 270.2 | 6.84× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,886.5 | 422.0 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,773.0 | 404.5 | 6.86× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,452.1 | 648.0 | 6.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,325.0 | 336.5 | 6.91× faster |
| linspace | 1,024 elements | 5,231.5 | 756.3 | 6.92× faster |
| ptp | 3 elements | 2,101.9 | 303.5 | 6.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 335.5 | 6.96× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,504.5 | 358.5 | 6.99× faster |
| zeros like | 1,024 elements | 1,253.0 | 178.8 | 7.01× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,257.0 | 321.0 | 7.03× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,145.4 | 4,558.9 | 7.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,056.6 | 1,283.6 | 7.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,438.3 | 203.6 | 7.06× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,236.4 | 596.3 | 7.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,363.5 | 1,595.5 | 7.12× faster |
| ones | 3 elements | 765.2 | 107.3 | 7.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,915.0 | 408.0 | 7.14× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,785.1 | 248.8 | 7.17× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,657.0 | 2,456.0 | 7.19× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 1,008.7 | 140.0 | 7.21× faster |
| Arguments: unique options | 512 elements | 32,236.0 | 4,465.4 | 7.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,657.1 | 644.4 | 7.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,259.0 | 312.5 | 7.23× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,352.9 | 602.0 | 7.23× faster |
| std | 1,024 elements | 11,156.9 | 1,541.6 | 7.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,606.0 | 357.0 | 7.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,606.5 | 357.0 | 7.30× faster |
| Output reuse: prod | 8 × 3, float64 | 1,818.4 | 248.6 | 7.31× faster |
| isneginf | 3 elements | 1,257.6 | 171.9 | 7.32× faster |
| Output reuse: take | 8 × 3, float64 | 1,472.4 | 201.1 | 7.32× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,652.9 | 224.6 | 7.36× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,258.5 | 306.5 | 7.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,248.0 | 304.0 | 7.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,514.5 | 339.0 | 7.42× faster |
| random.uniform | 3 elements | 1,661.3 | 223.7 | 7.43× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,573.8 | 479.0 | 7.46× faster |
| cumsum | 3 elements | 1,367.7 | 181.7 | 7.53× faster |
| Output reuse: amin | 8 × 3, float64 | 2,039.3 | 267.5 | 7.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,511.5 | 329.0 | 7.63× faster |
| indices | 2 × 2 | 2,427.9 | 316.1 | 7.68× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,378.5 | 308.0 | 7.72× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,674.1 | 1,638.6 | 7.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,308.0 | 298.0 | 7.74× faster |
| Output reuse: all | 8 × 3, float64 | 1,875.4 | 241.3 | 7.77× faster |
| Output reuse: amax | 8 × 3, float64 | 2,049.9 | 263.7 | 7.77× faster |
| clip | 3 elements | 1,729.2 | 222.0 | 7.79× faster |
| zeros like | 3 elements | 922.4 | 117.8 | 7.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,406.5 | 307.0 | 7.84× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,687.9 | 214.2 | 7.88× faster |
| diagflat | 32 elements | 4,146.5 | 526.2 | 7.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,335.0 | 296.0 | 7.89× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,752.0 | 2,732.5 | 7.96× faster |
| 2D vector dot product | pre-existing rows | 545.8 | 68.1 | 8.01× faster |
| dot | 3 elements | 547.5 | 68.3 | 8.02× faster |
| 3D vector dot product | pre-existing rows | 547.8 | 68.1 | 8.04× faster |
| Output reuse: any | 8 × 3, float64 | 1,873.7 | 232.7 | 8.05× faster |
| nansum | 1,024 elements, finite/NaN | 7,017.6 | 870.8 | 8.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,726.0 | 449.0 | 8.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,538.0 | 1,866.0 | 8.33× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,454.5 | 174.3 | 8.34× faster |
| Output reuse: amin | 512 × 3, float64 | 18,819.2 | 2,247.3 | 8.37× faster |
| diagflat | 3 elements | 3,654.2 | 435.5 | 8.39× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,657.3 | 196.7 | 8.43× faster |
| prod | 3 elements | 1,306.4 | 154.8 | 8.44× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,903.4 | 578.6 | 8.47× faster |
| linspace: dtype=int64 | 8 samples | 5,756.0 | 678.7 | 8.48× faster |
| any | 3 elements | 1,821.6 | 214.1 | 8.51× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,253.8 | 147.2 | 8.52× faster |
| mean | 1,024 elements | 2,676.5 | 313.5 | 8.54× faster |
| unique: return index | 8 elements | 4,749.8 | 554.2 | 8.57× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,400.0 | 2,367.1 | 8.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,015.9 | 2,321.4 | 8.62× faster |
| Output reuse: amax | 512 × 3, float64 | 18,834.5 | 2,176.7 | 8.65× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,882.3 | 563.1 | 8.67× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,764.2 | 547.0 | 8.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,948.0 | 453.0 | 8.72× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,280.0 | 1,752.0 | 8.72× faster |
| cumprod | 3 elements | 1,223.7 | 138.0 | 8.87× faster |
| linspace: dtype=float64 | 8 samples | 4,884.1 | 549.1 | 8.89× faster |
| determinant | 3 × 3 | 2,347.0 | 262.4 | 8.94× faster |
| linalg.det | 3 × 3 | 2,359.8 | 262.9 | 8.98× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,685.6 | 187.7 | 8.98× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,569.0 | 3,051.5 | 9.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,638.0 | 620.2 | 9.09× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,978.4 | 2,180.4 | 9.16× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,255.5 | 3,053.0 | 9.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,155.0 | 447.0 | 9.30× faster |
| squared length | 3 elements | 590.6 | 63.4 | 9.32× faster |
| 3D vector squared length | pre-existing rows | 591.7 | 63.5 | 9.32× faster |
| linspace: dtype=bool | 8 samples | 5,396.0 | 578.9 | 9.32× faster |
| 2D vector squared length | pre-existing rows | 591.4 | 63.4 | 9.33× faster |
| isposinf | 3 elements | 1,599.2 | 171.3 | 9.34× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,850.5 | 197.8 | 9.36× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,856.0 | 3,188.5 | 9.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,529.3 | 2,264.3 | 9.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,651.9 | 2,168.5 | 9.52× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,691.8 | 2,148.6 | 9.63× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,966.8 | 6,532.4 | 9.64× faster |
| Output reuse: prod | 512 × 3, float64 | 8,610.2 | 886.5 | 9.71× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,808.5 | 185.9 | 9.73× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,883.5 | 6,484.7 | 9.85× faster |
| linspace: endpoint=False | 8 samples | 3,883.5 | 389.2 | 9.98× faster |
| any | 1,024 elements | 2,158.1 | 213.9 | 10.09× faster |
| Output reuse: any | 512 × 3, float64 | 7,506.2 | 733.6 | 10.23× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,997.0 | 190.6 | 10.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,687.6 | 5,787.5 | 10.49× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,535.5 | 6,535.1 | 10.49× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,589.5 | 150.8 | 10.54× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,734.5 | 5,736.3 | 10.59× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,007.0 | 6,477.7 | 10.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,467.0 | 5,742.1 | 10.70× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,192.4 | 578.2 | 10.71× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,693.7 | 343.6 | 10.75× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 81,452.5 | 7,571.0 | 10.76× faster |
| linspace: retstep=True | 8 samples | 4,520.2 | 417.9 | 10.82× faster |
| interp.periodic | 3 elements | 22,277.3 | 2,058.3 | 10.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,093.3 | 5,820.4 | 10.84× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,661.3 | 336.4 | 10.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,296.3 | 5,809.9 | 10.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,641.9 | 5,800.9 | 10.97× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,870.8 | 258.8 | 11.09× faster |
| sum | 3 elements | 1,251.0 | 112.6 | 11.11× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,968.7 | 266.7 | 11.13× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,995.8 | 5,732.6 | 11.16× faster |
| amin | 3 elements | 1,228.9 | 109.8 | 11.19× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,991.8 | 267.1 | 11.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,301.0 | 1,366.0 | 11.20× faster |
| amax | 3 elements | 1,229.6 | 109.5 | 11.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,224.0 | 1,354.5 | 11.24× faster |
| nansum | 3 elements, finite/NaN | 3,304.7 | 290.8 | 11.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,293.0 | 1,057.5 | 11.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,671.0 | 1,056.5 | 11.99× faster |
| tile | 3 elements | 2,320.6 | 191.9 | 12.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,353.5 | 1,001.5 | 12.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,432.0 | 1,005.0 | 12.37× faster |
| mean | 3 elements | 2,331.4 | 186.6 | 12.49× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,637.1 | 5,713.5 | 12.71× faster |
| around | 3 elements | 2,321.8 | 182.4 | 12.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,125.0 | 1,030.5 | 12.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,280.5 | 1,034.0 | 12.84× faster |
| integer remainder | 1,024 elements, int64 | 8,409.0 | 652.6 | 12.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,685.2 | 1,212.7 | 12.93× faster |
| linalg.norm | 3 elements | 1,026.2 | 78.6 | 13.06× faster |
| integer mod | 1,024 elements, int64 | 8,449.2 | 646.8 | 13.06× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,097.0 | 2,225.0 | 13.08× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,431.0 | 640.5 | 13.16× faster |
| roll | 1,024 elements | 6,713.0 | 509.7 | 13.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,204.5 | 1,000.0 | 13.20× faster |
| unique: axis=0, return counts | 512 × 2 | 194,580.8 | 14,735.0 | 13.21× faster |
| argwhere | 3 elements | 1,964.1 | 146.1 | 13.44× faster |
| 3D vector length (norm) | pre-existing rows | 1,064.8 | 78.9 | 13.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,320.0 | 985.5 | 13.52× faster |
| 2D vector length (norm) | pre-existing rows | 1,049.9 | 77.5 | 13.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,784.5 | 349.5 | 13.69× faster |
| squared distance | 3 elements | 995.4 | 71.9 | 13.84× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,360.5 | 19,501.0 | 13.92× faster |
| all | 3 elements | 1,705.7 | 122.3 | 13.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,226.0 | 1,090.5 | 13.96× faster |
| 3D vector distance | pre-existing rows | 1,542.1 | 110.1 | 14.01× faster |
| distance | 3 elements | 1,546.7 | 110.2 | 14.04× faster |
| 3D vector squared distance | pre-existing rows | 1,021.5 | 72.7 | 14.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,551.5 | 323.5 | 14.07× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,236.5 | 1,935.0 | 14.08× faster |
| unique: axis=0, return index | 512 × 2 | 205,906.5 | 14,575.3 | 14.13× faster |
| 2D vector squared distance | pre-existing rows | 998.8 | 70.7 | 14.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,225.5 | 1,074.0 | 14.18× faster |
| random.seed | seed value | 1,387.4 | 97.1 | 14.29× faster |
| 2D vector distance | pre-existing rows | 1,577.8 | 109.7 | 14.38× faster |
| Output reuse: mean | 8 × 3, float64 | 3,956.7 | 273.1 | 14.49× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,403.8 | 165.8 | 14.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,958.8 | 203.3 | 14.55× faster |
| normalize | 3 elements | 1,725.0 | 118.2 | 14.59× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,427.7 | 15,172.1 | 15.12× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,794.5 | 1,901.5 | 15.14× faster |
| 2D vector normalization | pre-existing rows | 1,767.5 | 116.6 | 15.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,873.5 | 782.0 | 15.18× faster |
| random.randint | 3 elements | 4,249.5 | 278.7 | 15.25× faster |
| unravel index | 1,024 elements | 15,780.9 | 1,034.4 | 15.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,678.0 | 760.0 | 15.37× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,855.0 | 1,875.0 | 15.39× faster |
| 3D vector normalization | pre-existing rows | 1,825.5 | 117.6 | 15.52× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,045.3 | 187.6 | 16.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,837.5 | 725.0 | 16.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,874.0 | 726.5 | 16.34× faster |
| roll | 3 elements | 6,027.0 | 368.1 | 16.37× faster |
| linspace | 3 elements | 4,142.6 | 252.4 | 16.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,686.0 | 754.0 | 16.82× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,382.1 | 843.4 | 17.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,792.5 | 750.0 | 17.06× faster |
| Output reuse: std | 8 × 3, float64 | 10,354.2 | 605.2 | 17.11× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,243.2 | 3,573.7 | 17.14× faster |
| Output reuse: var | 8 × 3, float64 | 9,734.9 | 567.8 | 17.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,266.7 | 3,547.4 | 17.27× faster |
| unique | 1,024 elements | 10,125.0 | 583.6 | 17.35× faster |
| unique: return counts | 8 elements | 9,008.8 | 516.8 | 17.43× faster |
| nanmin | 3 elements, finite/NaN | 2,430.9 | 138.8 | 17.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,660.6 | 265.1 | 17.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,684.5 | 712.0 | 17.82× faster |
| nanmax | 3 elements, finite/NaN | 2,426.3 | 135.6 | 17.89× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,571.6 | 3,474.3 | 18.01× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,430.4 | 3,460.6 | 18.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,671.0 | 700.0 | 18.10× faster |
| Arguments: unique equal nan | 8 elements | 8,681.2 | 465.9 | 18.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,779.5 | 538.5 | 20.02× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,005.3 | 479.7 | 20.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,301.0 | 537.5 | 21.03× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,244.5 | 1,152.5 | 21.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,062.5 | 2,794.7 | 21.13× faster |
| Array protocol: contains | 3 int64 elements | 1,433.5 | 67.5 | 21.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,605.2 | 490.0 | 21.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,772.0 | 496.0 | 21.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,027.0 | 1,144.5 | 21.87× faster |
| Arguments: var correction | 8 × 3, float64 | 9,899.0 | 446.4 | 22.18× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,419.4 | 815.6 | 22.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,313.5 | 497.5 | 22.74× faster |
| Arguments: unique options | 8 elements | 18,463.6 | 785.7 | 23.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,041.2 | 424.2 | 23.67× faster |
| Arguments: std correction | 8 × 3, float64 | 10,617.1 | 444.3 | 23.90× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,497.6 | 433.2 | 24.23× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,616.5 | 504.5 | 25.01× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,928.0 | 503.0 | 25.70× faster |
| unique | 3 elements | 7,283.0 | 273.3 | 26.65× faster |
| isclose | 3 elements | 13,633.8 | 504.5 | 27.02× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,907.8 | 2,087.2 | 27.74× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,437.5 | 517.5 | 27.90× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,894.0 | 524.5 | 28.40× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,288.8 | 2,022.9 | 28.81× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,338.0 | 1,956.0 | 30.34× faster |
| std | 3 elements | 9,888.5 | 286.1 | 34.56× faster |
| allclose | 3 elements | 15,483.7 | 353.2 | 43.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,037.1 | 917.4 | 45.82× faster |
| unique: axis=0, return index | 8 × 2 | 32,535.6 | 645.4 | 50.41× faster |
| unique: axis=0, return counts | 8 × 2 | 38,406.9 | 658.1 | 58.36× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,693.3 | 874.2 | 59.13× faster |
| cross | 3 elements | 14,734.6 | 126.0 | 116.94× faster |
| 3D vector cross product | pre-existing rows | 14,930.5 | 126.1 | 118.40× faster |
| Array protocol: repr | 3 int64 elements | 19,424.2 | 102.2 | 190.06× faster |
| coplanar | 4 points | 19,669.5 | 68.2 | 288.41× faster |
| coplanar | 1,024 points | 1,094,948.1 | 2,325.6 | 470.82× faster |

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
