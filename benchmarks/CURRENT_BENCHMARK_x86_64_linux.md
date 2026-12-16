# nvarray full benchmark (x86_64, linux)

**2026-12-16 05:06 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.91× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.2 | 87.2 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.3 | 87.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 86.9 | 1.04× slower |
| divmod **NumPy wins** | 1,024 elements | 10,340.5 | 10,717.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.5 | 86.2 | 1.03× slower |
| Output reuse: power | 512 × 3, float64 | 25,082.0 | 24,807.9 | 1.01× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,643.3 | 57,974.7 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 49.2 | 47.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,405.2 | 67,229.3 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,055.0 | 60,190.9 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,616.2 | 21,325.8 | 1.06× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,799.6 | 3,536.7 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 216.8 | 201.0 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,786.9 | 12,775.0 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,069.7 | 16,734.8 | 1.08× faster |
| Array protocol: len | 3 int64 elements | 51.0 | 47.1 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,702.0 | 2,489.5 | 1.09× faster |
| in-place mod | 1,024 elements | 9,059.0 | 8,337.0 | 1.09× faster |
| Array method: tolist | 3 elements | 125.4 | 114.1 | 1.10× faster |
| fmin.different | 1,024 elements | 681.0 | 619.6 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 287.1 | 257.7 | 1.11× faster |
| pow | 3 elements | 417.0 | 373.6 | 1.12× faster |
| floor divide | 1,024 elements | 8,973.2 | 8,023.3 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.7 | 125.6 | 1.12× faster |
| power | 3 elements | 416.9 | 371.1 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 885.5 | 788.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 120.9 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.6 | 120.7 | 1.13× faster |
| fmax | 1,024 elements | 736.1 | 650.3 | 1.13× faster |
| mod | 1,024 elements | 8,042.1 | 7,074.5 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 139.3 | 122.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.0 | 122.1 | 1.14× faster |
| remainder | 1,024 elements | 8,044.1 | 7,060.1 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.3 | 156.2 | 1.14× faster |
| Array method: transpose | 3 elements | 236.1 | 206.6 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 866.5 | 758.0 | 1.14× faster |
| Array method: reshape | 1,024 elements | 206.2 | 179.9 | 1.15× faster |
| Array method: transpose | 1,024 elements | 237.2 | 206.0 | 1.15× faster |
| fmin | 1,024 elements | 759.1 | 647.9 | 1.17× faster |
| integer maximum | 1,024 elements, int64 | 750.1 | 631.5 | 1.19× faster |
| integer minimum | 1,024 elements, int64 | 752.4 | 631.0 | 1.19× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,027.6 | 855.6 | 1.20× faster |
| Output reuse: degrees | 8 × 3, float64 | 401.3 | 329.8 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,364.9 | 1,118.1 | 1.22× faster |
| Array method: tobytes | 3 elements | 107.4 | 87.7 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,579.3 | 1,289.5 | 1.22× faster |
| in-place power | 1,024 elements | 796.5 | 649.0 | 1.23× faster |
| isnan | 1,024 elements | 612.9 | 498.5 | 1.23× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,190.3 | 965.6 | 1.23× faster |
| trunc | 3 elements | 386.0 | 313.0 | 1.23× faster |
| add | 1,024 elements | 813.2 | 658.7 | 1.23× faster |
| around.decimals | 1,024 elements | 3,613.2 | 2,925.6 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,079.3 | 2,489.2 | 1.24× faster |
| Output reuse: invert | 512 × 3, int64 | 656.3 | 526.6 | 1.25× faster |
| Array method: astype | 1,024 elements | 819.2 | 657.3 | 1.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,294.6 | 1,036.5 | 1.25× faster |
| floor divide | 3 elements | 391.9 | 313.0 | 1.25× faster |
| round.decimals | 1,024 elements | 3,700.0 | 2,950.8 | 1.25× faster |
| square | 3 elements | 382.3 | 302.9 | 1.26× faster |
| logical not | 1,024 elements | 1,070.8 | 842.1 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,039.5 | 51,048.6 | 1.27× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 906.0 | 707.0 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,557.4 | 9,721.0 | 1.29× faster |
| Array method: reshape | 3 elements | 206.1 | 158.4 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,522.4 | 9,599.7 | 1.30× faster |
| Output reuse: ceil | 512 × 3, float64 | 742.8 | 564.7 | 1.32× faster |
| divide | 1,024 elements | 936.9 | 709.9 | 1.32× faster |
| Arguments: bincount weights | 512 elements | 1,048.8 | 793.9 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 385.9 | 291.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,661.0 | 1,251.5 | 1.33× faster |
| true divide | 1,024 elements | 943.4 | 709.8 | 1.33× faster |
| sign | 1,024 elements | 1,189.0 | 892.6 | 1.33× faster |
| square | 1,024 elements | 644.4 | 483.4 | 1.33× faster |
| sqrt | 1,024 elements | 1,147.7 | 860.7 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 744.0 | 554.6 | 1.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 387.2 | 288.0 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.5 | 116.8 | 1.35× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,586.5 | 1,172.5 | 1.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,446.4 | 1,068.3 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.8 | 115.6 | 1.36× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 941.0 | 692.5 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,424.8 | 1,048.4 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 768.2 | 563.5 | 1.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,846.5 | 3,543.0 | 1.37× faster |
| negative | 1,024 elements | 537.5 | 392.1 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 989.5 | 721.0 | 1.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,801.5 | 3,491.0 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,519.2 | 9,095.5 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 938.5 | 681.0 | 1.38× faster |
| multiply | 1,024 elements | 756.1 | 548.4 | 1.38× faster |
| Array method: ravel | 1,024 elements | 138.3 | 99.3 | 1.39× faster |
| floor | 1,024 elements | 602.3 | 430.9 | 1.40× faster |
| Array method: ravel | 3 elements | 138.4 | 98.8 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,075.0 | 765.5 | 1.40× faster |
| isfinite | 1,024 elements | 612.9 | 436.3 | 1.40× faster |
| hypot | 1,024 elements | 9,061.2 | 6,445.2 | 1.41× faster |
| ceil | 1,024 elements | 596.5 | 424.2 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 238.9 | 169.4 | 1.41× faster |
| frombuffer.writable | 3 elements | 239.5 | 168.8 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 527.3 | 370.8 | 1.42× faster |
| subtract | 1,024 elements | 776.4 | 544.3 | 1.43× faster |
| Array method: all | 1,024 elements | 1,319.0 | 921.6 | 1.43× faster |
| atleast 1d | 3 elements | 243.4 | 168.6 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 719.7 | 498.4 | 1.44× faster |
| Output reuse: cos | 8 × 3, float64 | 527.9 | 365.2 | 1.45× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,362.0 | 939.5 | 1.45× faster |
| float64 | scalar 3 | 132.0 | 91.0 | 1.45× faster |
| atleast 1d | 1,024 elements | 242.9 | 167.0 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 823.1 | 564.1 | 1.46× faster |
| float64 | scalar 1,024 | 132.3 | 90.6 | 1.46× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,279.5 | 870.0 | 1.47× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,677.8 | 2,500.4 | 1.47× faster |
| sqrt out | 512 elements | 776.1 | 523.2 | 1.48× faster |
| integer operator.add | 1,024 elements, int64 | 718.9 | 484.5 | 1.48× faster |
| iterable | 3 elements | 123.7 | 82.8 | 1.49× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 821.0 | 549.3 | 1.49× faster |
| integer true divide | 1,024 elements, int64 | 2,316.6 | 1,547.6 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 546.5 | 363.2 | 1.50× faster |
| Output reuse: power | 8 × 3, float64 | 1,027.4 | 681.7 | 1.51× faster |
| integer negative | 1,024 elements, int64 | 531.2 | 351.7 | 1.51× faster |
| iterable | 1,024 elements | 126.6 | 83.4 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 545.2 | 358.3 | 1.52× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,183.5 | 1,434.0 | 1.52× faster |
| normalize | 1,024 elements | 2,618.4 | 1,709.5 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.2 | 303.7 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,022.7 | 667.6 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 695.8 | 453.4 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,322.1 | 3,464.9 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,809.5 | 1,177.5 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.0 | 304.4 | 1.54× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,126.0 | 3,326.5 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,376.5 | 3,486.5 | 1.54× faster |
| not equal | 1,024 elements | 531.1 | 343.6 | 1.55× faster |
| where(condition): 1d | 8 elements | 375.4 | 240.4 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,511.0 | 3,525.5 | 1.56× faster |
| integer divide | 1,024 elements, int64 | 2,422.9 | 1,544.9 | 1.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,411.9 | 1,534.3 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.1 | 247.2 | 1.57× faster |
| integer operator.subtract | 1,024 elements, int64 | 698.2 | 441.8 | 1.58× faster |
| empty | 3 elements | 168.9 | 106.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,244.0 | 3,305.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,309.0 | 3,311.0 | 1.60× faster |
| flip | 1,024 elements | 411.9 | 256.7 | 1.60× faster |
| flip | 3 elements | 412.3 | 256.5 | 1.61× faster |
| Array method: min | 1,024 elements | 714.7 | 444.0 | 1.61× faster |
| nvarray | 3 elements | 169.5 | 104.8 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,234.0 | 762.5 | 1.62× faster |
| zeros | 3 elements | 171.0 | 105.5 | 1.62× faster |
| repeat | 1,024 elements | 2,875.1 | 1,764.8 | 1.63× faster |
| Output reuse: remainder | 8 × 3, float64 | 804.4 | 493.6 | 1.63× faster |
| var | 1,024 elements | 10,233.2 | 6,249.4 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,401.7 | 2,075.4 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 774.0 | 470.5 | 1.65× faster |
| log | 1,024 elements | 6,042.9 | 3,658.7 | 1.65× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,111.9 | 1,276.9 | 1.65× faster |
| Output reuse: isnan | 512 × 3, float64 | 633.8 | 382.2 | 1.66× faster |
| var | 3 elements | 8,404.8 | 5,050.4 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,833.0 | 5,307.2 | 1.66× faster |
| ndim | 1,024 elements | 178.8 | 107.3 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 933.5 | 559.5 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,266.0 | 757.5 | 1.67× faster |
| ndim | 3 elements | 179.4 | 107.1 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,135.5 | 10,138.0 | 1.69× faster |
| array | 3 elements | 318.9 | 188.5 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,583.5 | 932.0 | 1.70× faster |
| Arguments: take clip | 512 × 3, float64 | 2,456.5 | 1,445.5 | 1.70× faster |
| atleast 2d | 3 elements | 466.3 | 273.9 | 1.70× faster |
| less equal | 1,024 elements | 542.3 | 317.8 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,636.5 | 957.5 | 1.71× faster |
| atleast 2d | 1,024 elements | 467.6 | 273.4 | 1.71× faster |
| add | 3 elements | 370.0 | 215.5 | 1.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,204.5 | 700.5 | 1.72× faster |
| equal | 1,024 elements | 549.4 | 319.2 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,456.6 | 1,425.9 | 1.72× faster |
| Output reuse: trunc | 512 × 3, float64 | 761.6 | 441.6 | 1.72× faster |
| indices | 32 × 32 | 3,483.0 | 2,017.7 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,813.4 | 1,050.4 | 1.73× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,194.2 | 691.6 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,821.5 | 1,633.8 | 1.73× faster |
| greater | 1,024 elements | 548.1 | 317.1 | 1.73× faster |
| Output reuse: log | 8 × 3, float64 | 524.5 | 303.1 | 1.73× faster |
| in-place floor divide | 1,024 elements | 2,003.0 | 1,156.5 | 1.73× faster |
| random.rand | 1,024 elements | 6,199.3 | 3,567.6 | 1.74× faster |
| greater equal | 1,024 elements | 550.5 | 316.2 | 1.74× faster |
| zeros | 1,024 elements | 322.5 | 184.8 | 1.75× faster |
| integer operator.negative | 1,024 elements, int64 | 571.4 | 327.4 | 1.75× faster |
| nvarray | 1,024 elements | 294.8 | 168.9 | 1.75× faster |
| less | 1,024 elements | 550.7 | 315.2 | 1.75× faster |
| integer add | 1,024 elements, int64 | 692.4 | 395.5 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,332.5 | 1,901.5 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,224.5 | 698.0 | 1.75× faster |
| multiply | 3 elements | 369.2 | 210.3 | 1.76× faster |
| isinf | 1,024 elements | 599.4 | 341.3 | 1.76× faster |
| size | 3 elements | 215.1 | 122.1 | 1.76× faster |
| bincount | 3 elements | 350.8 | 198.9 | 1.76× faster |
| Array method: max | 1,024 elements | 713.0 | 403.3 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,665.0 | 941.0 | 1.77× faster |
| Output reuse: exp | 8 × 3, float64 | 524.0 | 295.9 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,228.0 | 1,822.0 | 1.77× faster |
| exp | 1,024 elements | 6,045.2 | 3,405.3 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,222.5 | 688.5 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 599.0 | 337.2 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 8,657.1 | 4,872.9 | 1.78× faster |
| empty | 1,024 elements | 218.4 | 122.7 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,936.0 | 9,508.5 | 1.78× faster |
| empty like | 3 elements | 279.6 | 156.9 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,664.5 | 931.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,484.5 | 830.0 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,012.5 | 565.0 | 1.79× faster |
| fromiter | 3 elements | 529.9 | 295.6 | 1.79× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 453.4 | 252.9 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,739.5 | 11,551.5 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,744.5 | 11,551.5 | 1.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,736.5 | 1,523.5 | 1.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 932.5 | 517.6 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,931.0 | 11,581.5 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,099.1 | 607.6 | 1.81× faster |
| trunc | 1,024 elements | 659.7 | 364.3 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,249.0 | 1,791.5 | 1.81× faster |
| Output reuse: add | 512 × 3, float64 | 1,023.1 | 563.3 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 766.0 | 421.7 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,163.5 | 1,189.5 | 1.82× faster |
| logical xor | 3 elements | 369.8 | 202.9 | 1.82× faster |
| subtract | 3 elements | 368.1 | 201.8 | 1.82× faster |
| Array method: copy | 3 elements | 241.2 | 132.1 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.9 | 206.4 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,517.5 | 829.5 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.1 | 278.7 | 1.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,088.5 | 594.5 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,437.5 | 784.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,054.0 | 2,754.5 | 1.83× faster |
| logical or | 3 elements | 373.9 | 203.5 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,276.0 | 691.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,045.5 | 2,731.0 | 1.85× faster |
| Output reuse: isinf | 512 × 3, float64 | 664.5 | 359.6 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,448.0 | 783.0 | 1.85× faster |
| column stack | 1,024 elements | 2,646.1 | 1,428.8 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 552.8 | 297.6 | 1.86× faster |
| Array method: flatten | 3 elements | 246.7 | 132.8 | 1.86× faster |
| size | 1,024 elements | 227.0 | 122.1 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 476.2 | 256.1 | 1.86× faster |
| rint | 1,024 elements | 629.9 | 338.7 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,500.5 | 12,093.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,445.0 | 775.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,464.0 | 785.0 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,845.0 | 989.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,991.5 | 4,818.0 | 1.87× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 24,993.0 | 13,387.2 | 1.87× faster |
| concatenate | 1,024 elements | 1,032.0 | 552.7 | 1.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,086.7 | 13,418.1 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,479.0 | 9,338.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,130.5 | 4,877.5 | 1.87× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 988.5 | 527.5 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,663.0 | 11,534.0 | 1.88× faster |
| searchsorted | 1,024 elements | 13,553.3 | 7,214.8 | 1.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,211.5 | 1,177.0 | 1.88× faster |
| Arguments: fromiter count | 8 Python integers | 685.4 | 364.5 | 1.88× faster |
| signbit | 1,024 elements | 570.1 | 303.0 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,605.4 | 13,597.9 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,093.5 | 580.5 | 1.88× faster |
| Arguments: empty like shape | 512 × 3, float64 | 457.7 | 242.5 | 1.89× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,030.5 | 545.8 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,651.0 | 11,994.5 | 1.89× faster |
| abs | 1,024 elements | 579.8 | 307.0 | 1.89× faster |
| fabs | 3 elements | 374.0 | 197.9 | 1.89× faster |
| squeeze | 1 × 16 × 64 | 284.9 | 150.6 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,477.5 | 781.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,305.5 | 690.0 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,242.5 | 655.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,578.5 | 832.0 | 1.90× faster |
| Output reuse: isfinite | 512 × 3, float64 | 691.3 | 364.3 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,100.0 | 11,115.5 | 1.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,421.5 | 13,918.6 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 421.5 | 222.0 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 566.7 | 298.1 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,387.0 | 10,723.0 | 1.90× faster |
| sinh | 3 elements | 410.0 | 215.5 | 1.90× faster |
| fmax | 3 elements | 445.2 | 233.7 | 1.91× faster |
| fmin | 3 elements | 441.1 | 231.5 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,243.0 | 651.5 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,810.5 | 1,995.5 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,886.5 | 1,510.0 | 1.91× faster |
| where | 1,024 elements | 1,673.8 | 875.5 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,493.5 | 780.5 | 1.91× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,007.0 | 526.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,570.0 | 820.0 | 1.91× faster |
| where(condition): 2d | 8 × 2 | 667.9 | 348.5 | 1.92× faster |
| arcsinh | 3 elements | 414.6 | 216.2 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,559.5 | 2,377.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,845.5 | 2,002.0 | 1.92× faster |
| rad2deg | 3 elements | 328.6 | 171.0 | 1.92× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,257.0 | 1,173.0 | 1.92× faster |
| degrees | 3 elements | 327.9 | 170.3 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,650.0 | 2,414.3 | 1.93× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,312.5 | 680.0 | 1.93× faster |
| Arguments: bincount weights | 8 elements | 544.1 | 281.4 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,496.0 | 2,320.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,910.5 | 1,501.0 | 1.94× faster |
| operator.divmod | 3 elements | 976.8 | 503.4 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,784.0 | 1,950.0 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,488.5 | 767.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,363.0 | 10,999.0 | 1.94× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 992.5 | 511.0 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,248.0 | 642.0 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 975.7 | 501.9 | 1.94× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,489.5 | 765.0 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,258.0 | 646.0 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.7 | 402.4 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 541.4 | 277.7 | 1.95× faster |
| rint | 3 elements | 371.4 | 190.5 | 1.95× faster |
| absolute | 1,024 elements | 596.7 | 305.7 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,477.0 | 756.5 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,188.3 | 1,119.3 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,484.0 | 759.0 | 1.96× faster |
| radians | 3 elements | 329.8 | 168.4 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,149.0 | 1,605.5 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,041.0 | 11,235.0 | 1.96× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 715.5 | 364.5 | 1.96× faster |
| Output reuse: rint | 512 × 3, float64 | 760.8 | 387.3 | 1.96× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,529.5 | 778.5 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,273.5 | 648.0 | 1.97× faster |
| integer add | 3 elements, int64 | 363.0 | 184.7 | 1.97× faster |
| deg2rad | 3 elements | 331.1 | 168.3 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,997.5 | 11,161.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,043.0 | 10,650.0 | 1.98× faster |
| integer less equal | 1,024 elements, int64 | 653.9 | 330.9 | 1.98× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 488.7 | 247.2 | 1.98× faster |
| sin out | 8 elements | 428.4 | 216.6 | 1.98× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.6 | 276.6 | 1.98× faster |
| arctan2 | 3 elements | 402.6 | 203.2 | 1.98× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 399.5 | 201.5 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,715.5 | 2,378.0 | 1.98× faster |
| integer less | 1,024 elements, int64 | 653.9 | 329.7 | 1.98× faster |
| integer greater | 1,024 elements, int64 | 654.1 | 329.7 | 1.98× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 527.7 | 265.9 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,732.5 | 3,388.5 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.3 | 200.7 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,697.5 | 2,360.5 | 1.99× faster |
| Output reuse: greater equal | 512 × 3, float64 | 801.2 | 402.4 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,388.5 | 1,701.5 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,153.0 | 1,580.5 | 1.99× faster |
| 3D vector addition | pre-existing rows | 399.4 | 200.2 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,351.5 | 677.0 | 2.00× faster |
| empty like | 1,024 elements | 311.3 | 155.9 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,104.0 | 2,052.5 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.8 | 199.4 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,753.0 | 3,376.0 | 2.00× faster |
| 2D vector addition | pre-existing rows | 398.5 | 199.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,390.5 | 694.3 | 2.00× faster |
| integer greater equal | 1,024 elements, int64 | 658.2 | 328.1 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,119.5 | 2,052.0 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,345.0 | 669.5 | 2.01× faster |
| interp.periodic | 1,024 elements | 37,779.7 | 18,796.2 | 2.01× faster |
| Output reuse: radians | 8 × 3, float64 | 399.9 | 198.8 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,376.0 | 1,675.0 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 702.5 | 348.0 | 2.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,987.0 | 1,476.5 | 2.02× faster |
| invert | 1,024 elements | 556.7 | 274.9 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,336.5 | 10,527.5 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,892.5 | 1,426.0 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,381.0 | 680.0 | 2.03× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,099.4 | 541.0 | 2.03× faster |
| expm1 | 3 elements | 391.2 | 192.0 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 396.6 | 194.6 | 2.04× faster |
| cumprod | 1,024 elements | 5,180.0 | 2,538.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,973.5 | 1,457.0 | 2.04× faster |
| log1p | 3 elements | 392.9 | 192.5 | 2.04× faster |
| integer divmod | 3 elements, int64 | 922.5 | 451.7 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,497.0 | 1,711.5 | 2.04× faster |
| log10 | 3 elements | 396.6 | 194.0 | 2.04× faster |
| Array method: copy | 1,024 elements | 414.5 | 202.6 | 2.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,135.5 | 2,020.5 | 2.05× faster |
| integer mod | 3 elements, int64 | 388.7 | 189.8 | 2.05× faster |
| 2D vector subtraction | pre-existing rows | 395.9 | 193.2 | 2.05× faster |
| divide | 3 elements | 357.5 | 174.4 | 2.05× faster |
| true divide | 3 elements | 356.9 | 174.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,921.5 | 10,687.0 | 2.05× faster |
| Output reuse: divide | 8 × 3, float64 | 627.0 | 304.9 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,261.5 | 1,586.0 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,964.0 | 1,925.5 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,888.0 | 3,344.5 | 2.06× faster |
| integer remainder | 3 elements, int64 | 388.2 | 188.4 | 2.06× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,537.5 | 745.0 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 831.4 | 401.4 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,067.0 | 1,479.5 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 627.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,110.0 | 4,391.5 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,935.5 | 4,306.0 | 2.08× faster |
| integer multiply | 3 elements, int64 | 371.4 | 178.9 | 2.08× faster |
| Array method: astype | 3 elements | 308.4 | 148.5 | 2.08× faster |
| Output reuse: concatenate | 8 × 3, float64 | 794.6 | 382.2 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,133.0 | 1,987.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,722.5 | 827.5 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,671.5 | 1,763.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,541.5 | 2,180.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,375.8 | 660.3 | 2.08× faster |
| arctan | 3 elements | 389.2 | 186.7 | 2.08× faster |
| fmin.different | 3 elements | 406.0 | 194.7 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,039.5 | 1,936.0 | 2.09× faster |
| exp | 3 elements | 386.8 | 185.3 | 2.09× faster |
| integer operator.less | 1,024 elements, int64 | 679.5 | 325.5 | 2.09× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 429.0 | 205.5 | 2.09× faster |
| log | 3 elements | 384.8 | 184.1 | 2.09× faster |
| log2 | 3 elements | 389.0 | 186.0 | 2.09× faster |
| arcsin | 3 elements | 387.7 | 185.3 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,637.5 | 2,214.5 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,912.0 | 1,389.5 | 2.10× faster |
| squared distance | 1,024 elements | 1,455.6 | 693.5 | 2.10× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,943.0 | 925.5 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,265.5 | 601.0 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 725.5 | 344.5 | 2.11× faster |
| frombuffer | 3 elements | 249.6 | 118.5 | 2.11× faster |
| frombuffer | 1,024 elements | 249.6 | 118.4 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,320.5 | 1,575.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,341.5 | 636.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,223.0 | 1,528.0 | 2.11× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 409.5 | 194.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,406.5 | 2,087.0 | 2.11× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,096.1 | 1,465.7 | 2.11× faster |
| Output reuse: add | 8 × 3, float64 | 634.6 | 299.4 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,562.0 | 1,680.0 | 2.12× faster |
| right shift | 3 elements | 366.3 | 172.7 | 2.12× faster |
| Arguments: astype dtype | 8 × 3, float64 | 347.0 | 163.6 | 2.12× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 420.5 | 198.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,283.5 | 1,546.0 | 2.12× faster |
| take | 1,024 elements | 2,266.6 | 1,065.4 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,562.5 | 1,673.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,507.0 | 2,115.0 | 2.13× faster |
| bitwise invert | 1,024 elements | 573.6 | 269.1 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 385.6 | 180.9 | 2.13× faster |
| copy | 3 elements | 427.9 | 200.7 | 2.13× faster |
| random.uniform | 1,024 elements | 7,839.3 | 3,675.9 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,306.0 | 1,547.5 | 2.14× faster |
| Array method: flatten | 1,024 elements | 424.3 | 198.6 | 2.14× faster |
| integer equal | 1,024 elements, int64 | 577.7 | 270.4 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 632.5 | 296.0 | 2.14× faster |
| power | 1,024 elements | 16,677.0 | 7,803.4 | 2.14× faster |
| bitwise not | 1,024 elements | 575.6 | 269.0 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,885.5 | 881.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,222.5 | 571.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 565.0 | 2.14× faster |
| pow | 1,024 elements | 16,709.0 | 7,793.3 | 2.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,663.5 | 1,708.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,299.0 | 1,537.5 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,224.0 | 569.5 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,229.5 | 1,499.0 | 2.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 614.3 | 284.9 | 2.16× faster |
| where(condition): 1d | 512 elements | 1,457.7 | 675.8 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,262.0 | 585.0 | 2.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,309.0 | 606.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,722.0 | 1,722.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,676.5 | 2,160.0 | 2.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 431.0 | 199.0 | 2.17× faster |
| integer subtract | 3 elements, int64 | 369.9 | 170.5 | 2.17× faster |
| Output reuse: subtract | 8 × 3, float64 | 641.8 | 295.4 | 2.17× faster |
| left shift | 3 elements | 372.3 | 171.3 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,738.5 | 2,180.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,236.0 | 568.5 | 2.17× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,837.1 | 5,440.2 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,572.5 | 2,099.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,155.0 | 7,866.0 | 2.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,962.0 | 1,358.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,145.5 | 1,440.0 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,054.1 | 482.4 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,049.0 | 3,683.5 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.5 | 581.0 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 709.2 | 324.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,518.5 | 2,062.5 | 2.19× faster |
| Arguments: interp period | 512 elements | 16,423.8 | 7,494.3 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.0 | 563.5 | 2.19× faster |
| ceil | 3 elements | 338.2 | 154.2 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,387.5 | 632.5 | 2.19× faster |
| arcsinh | 1,024 elements | 16,982.2 | 7,740.6 | 2.19× faster |
| integer operator.less equal | 1,024 elements, int64 | 713.8 | 325.3 | 2.19× faster |
| integer abs | 1,024 elements, int64 | 595.3 | 271.2 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,749.5 | 797.0 | 2.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,198.0 | 1,911.5 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 636.8 | 289.9 | 2.20× faster |
| integer absolute | 1,024 elements, int64 | 596.3 | 271.4 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,787.0 | 812.0 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,355.5 | 1,523.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 739.5 | 335.5 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,403.6 | 2,450.0 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,133.5 | 22,702.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,717.5 | 2,134.5 | 2.21× faster |
| floor | 3 elements | 338.6 | 153.2 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.5 | 568.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,225.0 | 8,233.5 | 2.21× faster |
| integer operator.greater equal | 1,024 elements, int64 | 713.4 | 322.2 | 2.21× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 805.3 | 363.7 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,350.0 | 7,835.5 | 2.21× faster |
| argmax | 1,024 elements | 1,152.0 | 519.9 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,320.0 | 595.5 | 2.22× faster |
| integer operator.invert | 1,024 elements, int64 | 575.3 | 259.5 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,369.5 | 617.5 | 2.22× faster |
| Output reuse: equal | 512 × 3, float64 | 795.1 | 358.4 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,739.0 | 1,234.0 | 2.22× faster |
| integer not equal | 1,024 elements, int64 | 604.8 | 272.2 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,246.0 | 1,910.5 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,637.5 | 1,186.5 | 2.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,252.0 | 563.0 | 2.22× faster |
| bitwise and | 3 elements | 364.2 | 163.7 | 2.22× faster |
| isfinite | 3 elements | 390.5 | 175.5 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,767.5 | 2,139.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,446.0 | 22,623.0 | 2.23× faster |
| hypot | 3 elements | 376.8 | 168.8 | 2.23× faster |
| bitwise or | 3 elements | 364.2 | 162.9 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,638.0 | 1,626.5 | 2.24× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,401.4 | 5,541.3 | 2.24× faster |
| sin | 3 elements | 341.6 | 152.6 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,843.5 | 2,163.5 | 2.24× faster |
| Output reuse: not equal | 512 × 3, float64 | 798.4 | 356.2 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,152.0 | 1,403.5 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,239.0 | 551.5 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,577.5 | 701.5 | 2.25× faster |
| bitwise and | 1,024 elements | 667.7 | 296.9 | 2.25× faster |
| bitwise xor | 3 elements | 367.9 | 163.5 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 724.0 | 321.5 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,153.5 | 8,502.0 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,783.0 | 1,234.0 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,828.0 | 1,251.5 | 2.26× faster |
| Output reuse: less equal | 512 × 3, float64 | 805.4 | 356.4 | 2.26× faster |
| Output reuse: less | 512 × 3, float64 | 805.7 | 356.2 | 2.26× faster |
| signbit | 3 elements | 402.3 | 177.7 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,349.0 | 595.5 | 2.27× faster |
| bitwise xor | 1,024 elements | 671.0 | 296.2 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,758.5 | 7,838.5 | 2.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.5 | 570.0 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,716.0 | 8,247.0 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 409.7 | 180.5 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,291.0 | 568.5 | 2.27× faster |
| integer pow | 3 elements, int64 | 365.4 | 160.8 | 2.27× faster |
| integer power | 3 elements, int64 | 365.3 | 160.7 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,286.0 | 565.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,221.5 | 8,444.5 | 2.28× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 557.9 | 245.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 861.0 | 378.0 | 2.28× faster |
| copy | 1,024 elements | 631.3 | 276.7 | 2.28× faster |
| integer positive | 3 elements, int64 | 331.8 | 145.3 | 2.28× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.0 | 561.5 | 2.29× faster |
| cos | 3 elements | 342.7 | 149.7 | 2.29× faster |
| concatenate | 3 elements | 603.0 | 263.3 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,532.0 | 1,978.5 | 2.29× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 655.9 | 286.3 | 2.29× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,581.4 | 2,434.1 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 4,187.2 | 1,825.0 | 2.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,216.0 | 1,400.6 | 2.30× faster |
| divmod | 3 elements | 919.0 | 400.1 | 2.30× faster |
| bitwise or | 1,024 elements | 661.2 | 287.7 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.5 | 571.5 | 2.30× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,953.6 | 1,719.9 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,542.0 | 1,975.5 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,332.5 | 1,449.0 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.0 | 577.5 | 2.30× faster |
| arccos | 3 elements | 337.4 | 146.6 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,329.5 | 577.5 | 2.30× faster |
| positive | 3 elements | 334.5 | 145.2 | 2.30× faster |
| tan | 3 elements | 341.8 | 148.3 | 2.30× faster |
| all | 1,024 elements | 2,016.8 | 874.3 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,388.0 | 1,901.0 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.5 | 569.0 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 856.5 | 371.0 | 2.31× faster |
| sqrt out | 8 elements | 369.3 | 159.8 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,794.5 | 2,069.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,402.5 | 7,508.0 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,139.5 | 1,783.0 | 2.32× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.0 | 473.5 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 655.0 | 281.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 859.5 | 368.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 871.0 | 373.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,794.0 | 10,616.5 | 2.34× faster |
| isinf | 3 elements | 412.3 | 176.5 | 2.34× faster |
| operator.left shift | 3 elements | 400.7 | 171.5 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,029.5 | 7,715.0 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,776.0 | 1,187.5 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,131.5 | 1,765.5 | 2.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,243.2 | 531.2 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,757.5 | 1,176.0 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,613.6 | 11,349.7 | 2.34× faster |
| integer operator.add | 3 elements, int64 | 396.0 | 168.8 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,141.0 | 486.0 | 2.35× faster |
| bitwise not | 3 elements | 333.4 | 142.0 | 2.35× faster |
| unique: return counts | 512 elements | 12,136.8 | 5,168.7 | 2.35× faster |
| invert | 3 elements | 333.7 | 142.1 | 2.35× faster |
| integer multiply | 1,024 elements, int64 | 781.3 | 332.6 | 2.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 407.9 | 173.6 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 658.0 | 280.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,306.0 | 1,832.0 | 2.35× faster |
| transpose | 16 × 64 | 358.8 | 152.5 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,789.0 | 2,034.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,291.5 | 548.5 | 2.35× faster |
| bitwise invert | 3 elements | 333.7 | 141.7 | 2.35× faster |
| Output reuse: vecdot | 8 × 3, float64 | 934.4 | 396.7 | 2.36× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 653.3 | 277.3 | 2.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,764.0 | 2,021.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 818.0 | 347.0 | 2.36× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.0 | 546.0 | 2.36× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 892.3 | 378.1 | 2.36× faster |
| nonzero | 3 elements | 504.4 | 213.7 | 2.36× faster |
| isnan | 3 elements | 439.2 | 186.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,379.5 | 11,163.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,274.0 | 6,884.5 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 386.3 | 163.4 | 2.36× faster |
| integer operator.absolute | 1,024 elements, int64 | 623.7 | 263.8 | 2.36× faster |
| logical and | 3 elements | 373.4 | 157.9 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,329.0 | 1,830.5 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 625.0 | 264.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,706.0 | 7,051.0 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.0 | 551.5 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,808.5 | 762.5 | 2.37× faster |
| transpose | 1 × 3 | 360.5 | 151.9 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,177.0 | 10,605.5 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,883.5 | 1,214.5 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,812.0 | 1,182.5 | 2.38× faster |
| integer operator.multiply | 3 elements, int64 | 401.5 | 168.8 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,187.0 | 11,008.5 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,676.0 | 5,328.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,878.0 | 1,208.5 | 2.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,316.5 | 552.5 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 385.8 | 161.8 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 818.0 | 343.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,286.0 | 539.0 | 2.39× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 643.0 | 269.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,848.5 | 2,028.0 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,260.0 | 527.0 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,270.7 | 949.4 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 867.0 | 362.0 | 2.40× faster |
| isscalar | 1,024 elements | 684.8 | 285.9 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,793.5 | 7,424.5 | 2.40× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,060.9 | 859.7 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,372.5 | 572.5 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,289.0 | 537.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,076.0 | 1,698.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 830.0 | 345.5 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,674.5 | 2,359.0 | 2.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,789.5 | 743.5 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,290.5 | 536.0 | 2.41× faster |
| integer not equal | 3 elements, int64 | 365.5 | 151.7 | 2.41× faster |
| integer operator.equal | 1,024 elements, int64 | 641.8 | 266.3 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,717.5 | 3,201.5 | 2.41× faster |
| operator.floordiv | 3 elements | 412.6 | 171.1 | 2.41× faster |
| integer abs | 3 elements, int64 | 330.3 | 136.9 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,745.0 | 3,208.5 | 2.41× faster |
| logical not | 3 elements | 343.5 | 142.3 | 2.41× faster |
| operator.right shift | 3 elements | 395.4 | 163.7 | 2.42× faster |
| integer negative | 3 elements, int64 | 337.4 | 139.6 | 2.42× faster |
| diff | 1,024 elements | 2,366.1 | 978.8 | 2.42× faster |
| integer less equal | 3 elements, int64 | 367.0 | 151.8 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 825.0 | 341.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,054.0 | 7,460.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,378.0 | 8,006.5 | 2.42× faster |
| reshape | 1,024 elements | 662.8 | 273.8 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,198.0 | 1,321.0 | 2.42× faster |
| operator.xor | 1,024 elements | 699.1 | 288.7 | 2.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,916.0 | 1,204.0 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,397.7 | 989.9 | 2.42× faster |
| integer greater | 3 elements, int64 | 367.7 | 151.8 | 2.42× faster |
| isscalar | 3 elements | 682.1 | 281.3 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,390.5 | 9,634.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,604.0 | 10,123.5 | 2.43× faster |
| integer equal | 3 elements, int64 | 366.1 | 150.6 | 2.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 638.5 | 262.5 | 2.43× faster |
| shape | 1,024 elements | 203.0 | 83.4 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,449.5 | 1,417.0 | 2.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,523.9 | 1,036.7 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,287.5 | 7,913.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,001.0 | 3,282.0 | 2.44× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 370.9 | 152.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,453.0 | 7,561.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,265.5 | 518.0 | 2.44× faster |
| vstack | 1,024 elements | 2,302.5 | 941.7 | 2.45× faster |
| shape | 3 elements | 203.2 | 83.1 | 2.45× faster |
| integer greater equal | 3 elements, int64 | 367.9 | 150.4 | 2.45× faster |
| copysign | 3 elements | 412.6 | 168.5 | 2.45× faster |
| integer absolute | 3 elements, int64 | 333.0 | 135.9 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 880.0 | 358.5 | 2.45× faster |
| Output reuse: sign | 8 × 3, float64 | 404.7 | 164.8 | 2.46× faster |
| integer operator.subtract | 3 elements, int64 | 400.6 | 162.8 | 2.46× faster |
| Output reuse: ceil | 8 × 3, float64 | 387.4 | 157.3 | 2.46× faster |
| sign | 3 elements | 341.4 | 138.4 | 2.47× faster |
| integer less | 3 elements, int64 | 370.4 | 150.0 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,599.5 | 2.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 378.1 | 153.1 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,251.0 | 3,339.0 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,881.0 | 1,569.0 | 2.47× faster |
| arctan | 1,024 elements | 6,193.6 | 2,496.2 | 2.48× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,691.5 | 681.0 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,371.5 | 552.0 | 2.48× faster |
| not equal | 3 elements | 376.4 | 151.4 | 2.49× faster |
| maximum | 1,024 elements | 663.7 | 266.7 | 2.49× faster |
| Output reuse: floor | 8 × 3, float64 | 386.8 | 155.4 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,991.0 | 2,003.5 | 2.49× faster |
| integer operator.not equal | 1,024 elements, int64 | 660.4 | 265.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,799.0 | 7,537.5 | 2.49× faster |
| logical and | 1,024 elements | 1,606.1 | 643.6 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 754.0 | 302.0 | 2.50× faster |
| result type | 1,024 elements | 183.9 | 73.6 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 840.0 | 336.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,821.5 | 1,528.5 | 2.50× faster |
| integer minimum | 3 elements, int64 | 372.3 | 148.9 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 529.0 | 2.50× faster |
| equal | 3 elements | 380.4 | 152.0 | 2.50× faster |
| less equal | 3 elements | 378.3 | 151.0 | 2.51× faster |
| log1p | 1,024 elements | 8,361.7 | 3,335.1 | 2.51× faster |
| interp.unordered | 3 elements | 786.8 | 313.6 | 2.51× faster |
| Arguments: tobytes order | 8 × 3, float64 | 381.8 | 152.1 | 2.51× faster |
| minimum | 1,024 elements | 670.7 | 267.1 | 2.51× faster |
| integer maximum | 3 elements, int64 | 372.4 | 148.3 | 2.51× faster |
| result type | 3 elements | 184.2 | 73.3 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,022.5 | 1,998.5 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.5 | 423.5 | 2.52× faster |
| greater equal | 3 elements | 378.5 | 150.3 | 2.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,286.5 | 1,701.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,281.5 | 2,095.5 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,260.0 | 499.5 | 2.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,089.5 | 6,763.0 | 2.53× faster |
| diagonal | 32 × 32 | 615.7 | 243.6 | 2.53× faster |
| copysign | 1,024 elements | 1,261.1 | 498.8 | 2.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,936.0 | 1,556.5 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,380.5 | 545.5 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,399.0 | 9,638.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,081.0 | 427.0 | 2.53× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,044.0 | 6,730.5 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.6 | 155.7 | 2.53× faster |
| diagonal | 1 × 3 | 617.2 | 243.5 | 2.53× faster |
| logical xor | 1,024 elements | 1,589.3 | 626.9 | 2.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,103.5 | 8,321.0 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,907.3 | 3,510.5 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 385.5 | 151.8 | 2.54× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 436.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,243.5 | 2,062.5 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,999.0 | 10,222.5 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.4 | 155.0 | 2.54× faster |
| integer operator.positive | 3 elements, int64 | 352.2 | 138.4 | 2.54× faster |
| matmul | 1,024 elements | 837.5 | 329.1 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,126.5 | 1,228.0 | 2.55× faster |
| greater | 3 elements | 384.5 | 151.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,153.0 | 1,237.5 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,347.5 | 1,705.5 | 2.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.7 | 149.3 | 2.55× faster |
| less | 3 elements | 382.6 | 149.9 | 2.55× faster |
| 2D vector unary plus | pre-existing rows | 353.9 | 138.6 | 2.55× faster |
| 3D vector unary plus | pre-existing rows | 354.7 | 138.9 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,526.0 | 2,163.0 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,347.0 | 527.0 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,330.0 | 520.0 | 2.56× faster |
| arcsin | 1,024 elements | 6,206.5 | 2,426.1 | 2.56× faster |
| minimum | 3 elements | 381.0 | 148.9 | 2.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,966.5 | 7,018.0 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.5 | 425.5 | 2.56× faster |
| integer operator.multiply | 1,024 elements, int64 | 821.9 | 320.8 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,308.0 | 510.5 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.5 | 425.0 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,557.5 | 2,164.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,295.0 | 2,061.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,245.5 | 484.5 | 2.57× faster |
| operator.xor | 3 elements | 398.5 | 155.0 | 2.57× faster |
| maximum | 3 elements | 380.4 | 147.9 | 2.57× faster |
| Output reuse: invert | 8 × 3, int64 | 380.4 | 147.9 | 2.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,758.5 | 6,509.0 | 2.57× faster |
| frombuffer.offset | 3 elements | 474.6 | 184.1 | 2.58× faster |
| interp | 3 elements | 784.5 | 304.3 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.5 | 429.5 | 2.58× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,320.5 | 511.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.0 | 508.5 | 2.59× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,101.5 | 425.5 | 2.59× faster |
| Output reuse: rint | 8 × 3, float64 | 394.8 | 152.5 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,767.5 | 7,241.5 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,332.5 | 1,671.5 | 2.59× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,816.5 | 4,169.9 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,238.0 | 477.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,441.5 | 9,799.0 | 2.60× faster |
| Output reuse: abs | 8 × 3, float64 | 387.9 | 149.3 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,129.0 | 1,202.5 | 2.60× faster |
| unravel index | 3 elements | 816.8 | 313.8 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,325.0 | 9,728.5 | 2.60× faster |
| Output reuse: positive | 8 × 3, float64 | 387.2 | 148.6 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,372.5 | 2,061.5 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,801.5 | 9,123.5 | 2.61× faster |
| in-place right shift | 1,024 elements | 1,339.5 | 513.0 | 2.61× faster |
| log2 | 1,024 elements | 7,404.7 | 2,830.1 | 2.62× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,379.5 | 527.0 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,005.5 | 6,491.5 | 2.62× faster |
| squeeze | 1 × 3 | 282.1 | 107.6 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,384.0 | 2,051.5 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.7 | 151.9 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,600.5 | 8,588.0 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,684.5 | 2,159.0 | 2.63× faster |
| integer operator.invert | 3 elements, int64 | 353.2 | 134.0 | 2.64× faster |
| dot | 1,024 elements | 618.8 | 234.7 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,238.5 | 9,572.0 | 2.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 500.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,929.0 | 9,061.5 | 2.64× faster |
| around.decimals | 3 elements | 2,293.8 | 867.6 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,393.5 | 2,039.0 | 2.65× faster |
| frombuffer.offset | 1,024 elements | 480.7 | 181.7 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,952.0 | 9,427.0 | 2.65× faster |
| sqrt | 3 elements | 327.7 | 123.7 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.5 | 430.5 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,912.0 | 1,476.0 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.5 | 426.5 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,741.0 | 2,162.0 | 2.66× faster |
| round.decimals | 3 elements | 2,378.3 | 893.4 | 2.66× faster |
| Output reuse: isnan | 8 × 3, float64 | 394.8 | 148.3 | 2.66× faster |
| linspace: dtype=float64 | 512 samples | 5,285.8 | 1,985.5 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.5 | 428.5 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,221.8 | 3,458.4 | 2.67× faster |
| linspace: dtype=bool | 512 samples | 5,896.7 | 2,211.3 | 2.67× faster |
| integer operator.negative | 3 elements, int64 | 357.9 | 134.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 681.5 | 255.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.5 | 401.0 | 2.67× faster |
| arange | 3 elements | 355.5 | 132.9 | 2.67× faster |
| integer operator.absolute | 3 elements, int64 | 350.5 | 130.9 | 2.68× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 691.0 | 258.0 | 2.68× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,831.4 | 4,790.0 | 2.68× faster |
| remainder | 3 elements | 392.8 | 146.5 | 2.68× faster |
| mod | 3 elements | 392.7 | 146.4 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,313.0 | 1,234.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,157.5 | 2,291.5 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 399.1 | 148.5 | 2.69× faster |
| reshape | 3 elements | 676.6 | 251.4 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,813.5 | 1,416.5 | 2.69× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,404.5 | 521.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.5 | 1,188.0 | 2.69× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,051.5 | 7,071.0 | 2.69× faster |
| Output reuse: hypot | 8 × 3, float64 | 806.8 | 298.8 | 2.70× faster |
| integer positive | 1,024 elements, int64 | 575.8 | 213.2 | 2.70× faster |
| linspace: dtype=int64 | 512 samples | 6,525.3 | 2,415.9 | 2.70× faster |
| right shift | 1,024 elements | 753.9 | 279.1 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,244.0 | 460.5 | 2.70× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 677.0 | 250.5 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,620.0 | 6,869.0 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,069.0 | 394.0 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,096.5 | 404.0 | 2.71× faster |
| negative | 3 elements | 344.1 | 126.7 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,280.0 | 2,311.5 | 2.72× faster |
| fliplr | 3 elements | 345.9 | 127.3 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 393.5 | 144.8 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,444.0 | 531.0 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,260.5 | 1,564.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 397.0 | 2.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 395.7 | 145.1 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,301.5 | 2,310.5 | 2.73× faster |
| Output reuse: isfinite | 8 × 3, float64 | 404.6 | 148.3 | 2.73× faster |
| count nonzero | 3 elements | 272.4 | 99.6 | 2.73× faster |
| array equiv | 1,024 elements | 1,913.1 | 699.5 | 2.73× faster |
| integer operator.equal | 3 elements, int64 | 394.5 | 144.2 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 407.0 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.0 | 413.0 | 2.75× faster |
| integer operator.greater | 3 elements, int64 | 394.7 | 143.7 | 2.75× faster |
| integer operator.greater equal | 3 elements, int64 | 395.3 | 143.9 | 2.75× faster |
| argmin | 1,024 elements | 1,132.4 | 412.2 | 2.75× faster |
| Output reuse: negative | 8 × 3, float64 | 411.1 | 149.6 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,408.5 | 1,240.0 | 2.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,097.0 | 399.0 | 2.75× faster |
| arccos | 1,024 elements | 6,324.5 | 2,300.3 | 2.75× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,475.0 | 5,627.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,208.0 | 1,530.0 | 2.75× faster |
| moveaxis | 1 × 3 | 2,056.6 | 747.7 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,326.0 | 482.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.0 | 459.0 | 2.75× faster |
| fliplr | 1,024 elements | 346.4 | 125.8 | 2.75× faster |
| in-place mod | 3 elements | 877.0 | 318.0 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,321.5 | 479.0 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,385.5 | 502.0 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.5 | 470.0 | 2.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,843.5 | 1,392.0 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,305.5 | 472.5 | 2.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.0 | 394.0 | 2.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,424.5 | 5,580.5 | 2.76× faster |
| absolute | 3 elements | 341.4 | 123.5 | 2.76× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,055.1 | 743.3 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,403.5 | 2,315.5 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,331.5 | 481.0 | 2.77× faster |
| vecdot | 1,024 elements | 777.9 | 280.7 | 2.77× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,972.0 | 5,395.5 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,331.0 | 1,560.5 | 2.78× faster |
| moveaxis | 16 × 64 | 2,078.1 | 748.6 | 2.78× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,966.5 | 707.5 | 2.78× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,789.0 | 5,320.5 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,232.5 | 443.0 | 2.78× faster |
| integer operator.less | 3 elements, int64 | 397.1 | 142.7 | 2.78× faster |
| abs | 3 elements | 343.8 | 123.4 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,316.0 | 1,549.0 | 2.79× faster |
| left shift | 1,024 elements | 697.4 | 250.1 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,862.5 | 8,554.5 | 2.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,046.0 | 6,827.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,365.0 | 489.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,815.0 | 8,170.5 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.0 | 459.5 | 2.79× faster |
| column stack | 3 elements | 1,657.5 | 592.1 | 2.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,426.8 | 509.3 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,540.0 | 1,263.5 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.5 | 443.0 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,462.0 | 1,587.5 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,264.5 | 1,516.0 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 342.7 | 121.7 | 2.82× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 570.0 | 202.3 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,418.0 | 503.0 | 2.82× faster |
| Output reuse: sign | 512 × 3, float64 | 1,715.4 | 608.1 | 2.82× faster |
| sort | 3 elements, non-monotonic | 796.2 | 282.2 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,399.5 | 1,558.5 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 404.9 | 143.3 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,571.5 | 1,617.5 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,405.5 | 497.0 | 2.83× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,119.0 | 748.5 | 2.83× faster |
| random.randint | 1,024 elements | 11,562.5 | 4,082.1 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,373.5 | 1,191.0 | 2.83× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,544.7 | 3,367.1 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 342.2 | 120.7 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,382.5 | 1,544.0 | 2.84× faster |
| vstack | 3 elements | 1,830.9 | 645.0 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,224.5 | 4,656.5 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.5 | 472.5 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,964.0 | 1,393.5 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,399.0 | 491.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,463.5 | 1,215.0 | 2.85× faster |
| diag | 3 elements | 999.5 | 350.4 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,294.0 | 453.0 | 2.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,895.0 | 663.0 | 2.86× faster |
| linspace: retstep=True | 512 samples | 4,893.4 | 1,706.3 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.0 | 428.5 | 2.87× faster |
| integer divide | 3 elements, int64 | 829.0 | 288.7 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,451.5 | 4,684.0 | 2.87× faster |
| integer true divide | 3 elements, int64 | 830.8 | 288.8 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,206.0 | 1,461.5 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,443.0 | 1,543.0 | 2.88× faster |
| array equal | 1,024 elements | 1,601.0 | 555.6 | 2.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,363.5 | 473.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,067.0 | 1,063.5 | 2.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,650.5 | 1,265.5 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,584.5 | 1,588.5 | 2.89× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,661.1 | 4,384.0 | 2.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,609.5 | 1,596.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,317.5 | 456.0 | 2.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.0 | 378.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,472.5 | 2,239.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,694.0 | 1,276.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,497.5 | 1,206.5 | 2.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,037.0 | 357.5 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,635.0 | 1,597.5 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,387.0 | 478.0 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,215.0 | 418.5 | 2.90× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 734.0 | 252.5 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,105.5 | 1,068.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,533.0 | 8,090.5 | 2.91× faster |
| ptp | 1,024 elements | 2,412.6 | 829.3 | 2.91× faster |
| inner | 1,024 elements | 827.4 | 284.4 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,596.5 | 1,579.5 | 2.91× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,213.4 | 416.9 | 2.91× faster |
| Arguments: unique equal nan | 512 elements | 11,124.3 | 3,819.9 | 2.91× faster |
| random.rand | 3 elements | 517.5 | 177.5 | 2.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,123.8 | 1,757.1 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,221.0 | 1,447.0 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,685.0 | 1,263.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,355.0 | 2,177.5 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.0 | 1,899.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,446.0 | 1,179.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,200.0 | 2,803.0 | 2.93× faster |
| operator.right shift | 1,024 elements | 803.0 | 273.9 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,663.5 | 1,931.0 | 2.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,475.9 | 503.1 | 2.93× faster |
| array equiv | 3 elements | 1,501.9 | 511.6 | 2.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,637.5 | 1,919.0 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.5 | 425.0 | 2.94× faster |
| Arguments: take wrap | 8 × 3, float64 | 994.2 | 338.1 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,656.5 | 1,243.0 | 2.94× faster |
| arange | 1,024 elements | 686.5 | 233.3 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,050.5 | 2,735.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,397.5 | 474.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 1,250.5 | 2.95× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,163.9 | 733.6 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.5 | 429.0 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,901.5 | 6,066.5 | 2.95× faster |
| isposinf | 1,024 elements | 2,264.5 | 767.2 | 2.95× faster |
| flatnonzero | 3 elements | 887.7 | 300.5 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,746.0 | 1,267.0 | 2.96× faster |
| in-place floor divide | 3 elements | 897.5 | 303.5 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,701.0 | 1,251.5 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.5 | 423.5 | 2.96× faster |
| operator.left shift | 1,024 elements | 703.4 | 237.8 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 415.0 | 2.96× faster |
| Arguments: index range | 512 × 3, float64 | 26,672.0 | 9,004.5 | 2.96× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,492.7 | 3,202.9 | 2.96× faster |
| Array method: prod | 3 elements | 619.0 | 208.7 | 2.97× faster |
| eye | 2 × 2 | 980.4 | 330.2 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.0 | 414.5 | 2.97× faster |
| Arguments: take clip | 8 × 3, float64 | 984.0 | 331.2 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,761.5 | 1,264.5 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,763.0 | 1,265.0 | 2.97× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,180.5 | 731.3 | 2.98× faster |
| broadcast arrays | 3 elements | 1,047.8 | 351.3 | 2.98× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,037.0 | 1,353.0 | 2.98× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,006.0 | 6,033.0 | 2.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,217.8 | 742.9 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,535.0 | 1,516.5 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.0 | 437.0 | 2.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,039.5 | 1,346.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,890.0 | 1,296.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,323.5 | 440.5 | 3.00× faster |
| in-place left shift | 1,024 elements | 1,205.0 | 401.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,366.0 | 454.5 | 3.01× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,908.5 | 1,299.5 | 3.01× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,974.5 | 1,313.5 | 3.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,922.5 | 1,295.5 | 3.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,350.5 | 446.0 | 3.03× faster |
| diag | 32 elements | 1,363.5 | 450.2 | 3.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,369.0 | 452.0 | 3.03× faster |
| integer operator.positive | 1,024 elements, int64 | 600.9 | 198.3 | 3.03× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,925.2 | 4,912.5 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,512.0 | 3.04× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,508.7 | 822.5 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,380.0 | 452.0 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,414.0 | 1,443.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,319.5 | 430.5 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,625.0 | 4,442.6 | 3.07× faster |
| stack | 1,024 elements | 2,610.4 | 849.9 | 3.07× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.0 | 425.5 | 3.07× faster |
| expm1 | 1,024 elements | 7,495.9 | 2,436.7 | 3.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,391.0 | 1,752.0 | 3.08× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,157.5 | 376.0 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,316.5 | 427.5 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 651.0 | 211.3 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,888.5 | 1,261.0 | 3.08× faster |
| Output reuse: clip | 8 × 3, float64 | 1,826.3 | 591.2 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,365.0 | 1,734.5 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,844.0 | 1,242.5 | 3.09× faster |
| integer operator.true divide | 3 elements, int64 | 855.1 | 276.3 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,610.5 | 6,982.0 | 3.10× faster |
| Arguments: searchsorted right | 512 elements | 947.8 | 306.1 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,844.5 | 1,564.0 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.0 | 427.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,338.5 | 431.5 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,875.5 | 1,246.5 | 3.11× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,038.7 | 333.7 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,419.5 | 456.0 | 3.11× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,038.3 | 2,257.3 | 3.12× faster |
| bool | scalar 3 | 258.9 | 83.0 | 3.12× faster |
| Array method: sum | 1,024 elements | 761.3 | 244.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.5 | 1,746.5 | 3.12× faster |
| Array method: prod | 1,024 elements | 1,685.5 | 540.0 | 3.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,494.5 | 1,119.5 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 662.7 | 212.2 | 3.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,967.0 | 1,270.0 | 3.12× faster |
| squared length | 1,024 elements | 714.4 | 228.7 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,428.5 | 6,856.5 | 3.13× faster |
| operator.matmul | 1,024 elements | 924.0 | 295.3 | 3.13× faster |
| bool | scalar 1,024 | 258.8 | 82.7 | 3.13× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,045.6 | 334.0 | 3.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,860.4 | 593.9 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,185.0 | 377.5 | 3.14× faster |
| 3D vector negation | pre-existing rows | 363.3 | 115.7 | 3.14× faster |
| broadcast arrays | 1,024 elements | 1,101.9 | 350.8 | 3.14× faster |
| operator.floordiv | 1,024 elements | 8,358.0 | 2,660.6 | 3.14× faster |
| integer floor divide | 1,024 elements, int64 | 8,385.9 | 2,669.1 | 3.14× faster |
| nanmax | 1,024 elements, finite/NaN | 2,808.3 | 893.3 | 3.14× faster |
| distance | 1,024 elements | 2,200.9 | 699.4 | 3.15× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 651.5 | 206.9 | 3.15× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.0 | 427.0 | 3.16× faster |
| isneginf | 1,024 elements | 1,820.1 | 576.3 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,744.5 | 1,502.0 | 3.16× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,056.8 | 334.5 | 3.16× faster |
| 2D vector negation | pre-existing rows | 363.0 | 114.8 | 3.16× faster |
| ix  | 1,024 elements | 1,917.3 | 606.1 | 3.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,356.5 | 7,064.0 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,108.0 | 1,611.5 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,322.0 | 5,779.5 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,838.0 | 1,210.5 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,465.5 | 1,093.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,301.5 | 5,767.5 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.0 | 417.5 | 3.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,959.9 | 931.6 | 3.18× faster |
| Array protocol: contains | 1,024 int64 elements | 1,815.9 | 570.8 | 3.18× faster |
| full | 1,024 elements | 965.8 | 303.4 | 3.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,315.5 | 413.0 | 3.19× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.0 | 419.0 | 3.19× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,548.0 | 1,112.0 | 3.19× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,790.1 | 561.0 | 3.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 655.3 | 205.2 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,996.0 | 1,563.5 | 3.20× faster |
| ix  | 3 elements | 1,899.8 | 593.4 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,764.0 | 1,169.0 | 3.22× faster |
| nanmin | 1,024 elements, finite/NaN | 2,803.9 | 869.0 | 3.23× faster |
| full like | 1,024 elements | 1,134.8 | 351.7 | 3.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 681.8 | 211.3 | 3.23× faster |
| diff | 3 elements | 1,691.8 | 523.9 | 3.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,324.0 | 410.0 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 2,052.8 | 633.2 | 3.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,479.6 | 456.3 | 3.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,463.0 | 450.6 | 3.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,731.5 | 6,996.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,855.5 | 1,186.5 | 3.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,250.5 | 384.5 | 3.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,481.5 | 452.6 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,868.5 | 1,487.0 | 3.27× faster |
| trace | 32 × 32 | 1,005.5 | 307.1 | 3.27× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 763.0 | 232.5 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,834.0 | 1,165.0 | 3.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,068.0 | 626.0 | 3.30× faster |
| log10 | 1,024 elements | 9,347.6 | 2,828.5 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,119.5 | 3.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,162.0 | 1,258.5 | 3.31× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,022.5 | 308.5 | 3.31× faster |
| eye | 32 × 32 | 1,424.8 | 429.5 | 3.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,890.0 | 1,172.5 | 3.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,070.5 | 1,225.5 | 3.32× faster |
| Output reuse: stack | 8 × 3, float64 | 2,186.0 | 657.8 | 3.32× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,041.0 | 1,814.5 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,427.5 | 428.5 | 3.33× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,148.4 | 944.8 | 3.33× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,540.0 | 5,559.5 | 3.33× faster |
| Array method: min | 3 elements | 539.6 | 161.8 | 3.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,064.0 | 1,817.5 | 3.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,910.1 | 572.3 | 3.34× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,016.5 | 304.5 | 3.34× faster |
| Array method: max | 3 elements | 537.9 | 161.0 | 3.34× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,567.3 | 3,461.5 | 3.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,890.0 | 1,163.0 | 3.34× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,999.0 | 1,194.5 | 3.35× faster |
| Output reuse: copysign | 8 × 3, float64 | 627.6 | 186.7 | 3.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,939.2 | 874.2 | 3.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,960.7 | 878.5 | 3.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,492.2 | 442.1 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,804.0 | 1,423.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,861.0 | 1,437.5 | 3.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,345.0 | 397.5 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,676.7 | 4,036.3 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,978.5 | 1,468.5 | 3.39× faster |
| array equal | 3 elements | 1,290.3 | 379.9 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,206.5 | 354.5 | 3.40× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,411.7 | 7,759.1 | 3.40× faster |
| take | 3 elements | 853.3 | 250.6 | 3.41× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,293.0 | 379.0 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,629.0 | 1,356.5 | 3.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,817.0 | 1,407.0 | 3.42× faster |
| Array method: any | 3 elements | 1,105.8 | 322.6 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,548.5 | 1,326.5 | 3.43× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,377.3 | 401.5 | 3.43× faster |
| Output reuse: argmin | 8 × 3, float64 | 904.3 | 262.6 | 3.44× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,217.5 | 353.5 | 3.44× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,584.0 | 5,682.5 | 3.45× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,446.0 | 709.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,802.0 | 1,386.5 | 3.46× faster |
| where(condition): 2d | 512 × 2 | 5,492.2 | 1,585.7 | 3.46× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,140.3 | 906.1 | 3.47× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,502.6 | 721.9 | 3.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,799.5 | 1,383.5 | 3.47× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,396.6 | 402.5 | 3.47× faster |
| in-place power | 3 elements | 478.0 | 137.5 | 3.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,059.5 | 1,454.0 | 3.48× faster |
| ravel multi index | 3 elements | 970.3 | 278.3 | 3.49× faster |
| trace | 1 × 3 | 1,000.2 | 286.3 | 3.49× faster |
| Output reuse: argmax | 8 × 3, float64 | 917.0 | 262.3 | 3.50× faster |
| expand dims | 3 elements | 1,238.9 | 354.1 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,371.5 | 3,243.5 | 3.51× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,458.0 | 415.5 | 3.51× faster |
| Output reuse: maximum | 8 × 3, float64 | 652.3 | 185.8 | 3.51× faster |
| Arguments: fromiter count | 512 Python integers | 10,393.1 | 2,960.2 | 3.51× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,183.5 | 337.0 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,559.0 | 6,138.5 | 3.51× faster |
| Output reuse: round | 512 × 3, float64 | 1,384.6 | 394.0 | 3.51× faster |
| logical or | 1,024 elements | 1,605.7 | 456.8 | 3.52× faster |
| rollaxis | 1 × 3 | 612.7 | 174.2 | 3.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,055.0 | 5,985.0 | 3.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,672.3 | 1,042.6 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,941.5 | 5,653.5 | 3.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,596.6 | 1,019.5 | 3.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 656.3 | 186.0 | 3.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,141.0 | 5,420.0 | 3.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,369.4 | 387.4 | 3.53× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,960.0 | 6,186.5 | 3.55× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,379.8 | 387.9 | 3.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,640.5 | 1,304.0 | 3.56× faster |
| expand dims | 1,024 elements | 1,259.5 | 353.8 | 3.56× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,036.0 | 1,412.0 | 3.57× faster |
| sin out | 512 elements | 4,019.9 | 1,126.6 | 3.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,701.0 | 5,518.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,163.0 | 605.0 | 3.58× faster |
| int64 | scalar 3 | 291.1 | 81.4 | 3.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,859.4 | 519.3 | 3.58× faster |
| fromiter | 1,024 elements | 19,730.3 | 5,506.4 | 3.58× faster |
| intp | scalar 3 | 290.7 | 81.1 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,490.0 | 1,530.5 | 3.59× faster |
| linspace: endpoint=False | 512 samples | 4,592.5 | 1,280.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,609.5 | 3,513.5 | 3.59× faster |
| sin | 1,024 elements | 6,791.4 | 1,892.0 | 3.59× faster |
| hstack | 1,024 elements | 1,954.6 | 544.5 | 3.59× faster |
| cross | 1,024 × 3 | 22,900.9 | 6,377.6 | 3.59× faster |
| Output reuse: cos | 512 × 3, float64 | 10,695.2 | 2,978.0 | 3.59× faster |
| stack | 3 elements | 1,758.6 | 489.2 | 3.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,535.0 | 1,260.5 | 3.60× faster |
| intp | scalar 1,024 | 291.1 | 80.9 | 3.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,493.0 | 1,526.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,574.5 | 1,269.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,603.5 | 1,276.0 | 3.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,052.5 | 1,400.0 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,553.0 | 3,475.5 | 3.61× faster |
| int64 | scalar 1,024 | 290.8 | 80.5 | 3.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,602.5 | 1,269.5 | 3.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,579.0 | 1,538.5 | 3.63× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,592.5 | 1,263.5 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,487.0 | 1,784.5 | 3.64× faster |
| rollaxis | 16 × 64 | 631.9 | 173.8 | 3.64× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,682.0 | 5,957.0 | 3.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,620.0 | 1,268.5 | 3.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,593.5 | 1,261.0 | 3.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,791.0 | 7,629.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,706.5 | 3,211.5 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,633.5 | 1,270.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,456.5 | 3,412.5 | 3.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,649.0 | 1,547.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,476.0 | 3,138.5 | 3.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,671.0 | 1,550.5 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,404.5 | 3,116.5 | 3.66× faster |
| amin | 1,024 elements | 1,437.8 | 392.9 | 3.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,568.0 | 1,521.5 | 3.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,608.0 | 1,258.5 | 3.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,599.0 | 1,252.5 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,830.5 | 1,041.5 | 3.68× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,509.5 | 1,225.0 | 3.68× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,405.1 | 652.7 | 3.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,807.0 | 1,032.0 | 3.69× faster |
| Output reuse: positive | 512 × 3, float64 | 1,006.4 | 272.6 | 3.69× faster |
| Output reuse: not equal | 8 × 3, float64 | 632.3 | 171.2 | 3.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,290.5 | 620.1 | 3.69× faster |
| Output reuse: sin | 512 × 3, float64 | 10,258.3 | 2,771.2 | 3.70× faster |
| cos | 1,024 elements | 7,553.1 | 2,038.9 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,504.0 | 1,215.5 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,987.0 | 1,343.0 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,540.5 | 1,221.0 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,263.0 | 1,684.0 | 3.72× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,200.6 | 322.8 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,998.5 | 1,075.0 | 3.72× faster |
| Output reuse: less | 8 × 3, float64 | 631.8 | 169.8 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,573.5 | 3,377.0 | 3.72× faster |
| argwhere | 1,024 elements | 5,125.3 | 1,373.8 | 3.73× faster |
| cumsum | 1,024 elements | 4,599.5 | 1,232.6 | 3.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,673.4 | 984.3 | 3.73× faster |
| Arguments: searchsorted right | 8 elements | 913.5 | 244.7 | 3.73× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,199.0 | 320.9 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,471.0 | 3,068.5 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,716.5 | 1,527.5 | 3.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,624.5 | 1,235.5 | 3.74× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,458.5 | 389.5 | 3.74× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,411.0 | 1,174.5 | 3.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 633.4 | 168.6 | 3.76× faster |
| Output reuse: equal | 8 × 3, float64 | 632.5 | 168.3 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,040.5 | 1,071.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,068.0 | 2,931.5 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,934.0 | 3,160.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,771.0 | 2,846.5 | 3.78× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,938.6 | 511.2 | 3.79× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,453.2 | 910.1 | 3.79× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,546.5 | 1,197.5 | 3.80× faster |
| degrees | 1,024 elements | 1,722.1 | 453.0 | 3.80× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,588.1 | 417.5 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,865.5 | 5,213.0 | 3.81× faster |
| rad2deg | 1,024 elements | 1,727.6 | 451.7 | 3.82× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,602.2 | 418.7 | 3.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,560.0 | 1,452.5 | 3.83× faster |
| Array protocol: iter | 1,024 int64 elements | 29,122.5 | 7,599.9 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,715.0 | 1,491.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,060.5 | 3,143.5 | 3.84× faster |
| positive | 1,024 elements | 804.8 | 209.6 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,044.0 | 1,313.0 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,497.0 | 2,992.5 | 3.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,336.5 | 1,128.0 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,990.0 | 3,116.0 | 3.85× faster |
| linalg.norm | 1,024 elements | 1,212.2 | 314.6 | 3.85× faster |
| Output reuse: greater equal | 8 × 3, float64 | 635.2 | 164.8 | 3.85× faster |
| identity | 2 × 2 | 1,376.7 | 356.8 | 3.86× faster |
| Output reuse: tan | 512 × 3, float64 | 11,170.1 | 2,891.6 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 836.1 | 215.1 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,452.0 | 3,459.5 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 860.9 | 221.2 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,899.0 | 2,799.0 | 3.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,106.5 | 540.5 | 3.90× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,281.7 | 2,373.6 | 3.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,780.9 | 965.0 | 3.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,056.5 | 1,288.5 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,346.0 | 3,393.5 | 3.93× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,397.0 | 355.0 | 3.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 859.1 | 218.3 | 3.94× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,283.0 | 326.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,447.0 | 3,416.5 | 3.94× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,408.4 | 2,389.3 | 3.94× faster |
| full like | 3 elements | 866.1 | 219.7 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,578.5 | 3,432.5 | 3.96× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,291.0 | 579.0 | 3.96× faster |
| where | 3 elements | 799.9 | 201.9 | 3.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,829.0 | 1,470.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,075.5 | 2,789.0 | 3.97× faster |
| Output reuse: greater | 8 × 3, float64 | 659.3 | 165.9 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,140.5 | 3,051.0 | 3.98× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,786.0 | 950.5 | 3.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,241.5 | 562.5 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 868.0 | 217.6 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,306.5 | 327.5 | 3.99× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,037.0 | 2,766.0 | 3.99× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,017.0 | 1,255.5 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,426.5 | 606.0 | 4.00× faster |
| outer | 1,024 elements | 12,363.9 | 3,087.6 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,153.0 | 537.5 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 848.4 | 211.8 | 4.01× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,172.0 | 1,286.5 | 4.02× faster |
| 2D vector addition | indexed row, tuple as right operand | 867.4 | 215.6 | 4.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,759.0 | 1,430.0 | 4.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,996.5 | 1,240.5 | 4.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,594.0 | 1,634.5 | 4.03× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,397.5 | 594.0 | 4.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,833.0 | 2,679.5 | 4.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,014.0 | 992.6 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 875.8 | 216.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,006.5 | 1,237.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,065.0 | 1,250.5 | 4.05× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 889.8 | 219.3 | 4.06× faster |
| unique: return index | 512 elements | 14,281.8 | 3,517.4 | 4.06× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,171.8 | 288.3 | 4.06× faster |
| radians | 1,024 elements | 1,725.8 | 424.4 | 4.07× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,166.3 | 286.7 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,690.5 | 3,118.5 | 4.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 896.8 | 220.3 | 4.07× faster |
| bincount | 1,024 elements | 1,270.9 | 312.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,939.5 | 1,212.5 | 4.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,674.5 | 1,392.0 | 4.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,101.0 | 760.5 | 4.08× faster |
| deg2rad | 1,024 elements | 1,728.6 | 423.4 | 4.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,191.5 | 536.5 | 4.08× faster |
| ones | 1,024 elements | 1,079.0 | 264.1 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,484.5 | 1,586.5 | 4.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,104.0 | 1,247.5 | 4.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,023.0 | 1,227.5 | 4.09× faster |
| identity | 32 × 32 | 1,838.8 | 449.2 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,430.5 | 1,811.5 | 4.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,218.0 | 540.0 | 4.11× faster |
| tan | 1,024 elements | 8,080.9 | 1,967.0 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 889.1 | 216.3 | 4.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,181.0 | 530.5 | 4.11× faster |
| determinant | 32 × 32 | 9,621.4 | 2,337.6 | 4.12× faster |
| clip | 1,024 elements | 2,304.5 | 559.5 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,171.0 | 284.2 | 4.12× faster |
| broadcast shapes | 1,024 elements | 1,125.8 | 273.1 | 4.12× faster |
| Output reuse: radians | 512 × 3, float64 | 2,420.8 | 586.8 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,014.5 | 3,153.5 | 4.13× faster |
| broadcast to | 1,024 elements | 2,061.7 | 499.4 | 4.13× faster |
| full | 3 elements | 698.3 | 168.9 | 4.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.5 | 265.5 | 4.15× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,468.9 | 595.2 | 4.15× faster |
| 3D vector addition | indexed row, tuple as right operand | 900.7 | 217.0 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 903.7 | 217.6 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,482.5 | 597.0 | 4.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,197.0 | 527.5 | 4.16× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,648.1 | 2,075.4 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 885.7 | 212.2 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.0 | 337.0 | 4.18× faster |
| Array protocol: iter | 3 int64 elements | 582.3 | 139.4 | 4.18× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 739.5 | 177.0 | 4.18× faster |
| linalg.det | 32 × 32 | 9,627.4 | 2,303.3 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,844.0 | 3,070.5 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,247.5 | 1,730.5 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 920.8 | 219.8 | 4.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,467.5 | 589.0 | 4.19× faster |
| amax | 1,024 elements | 1,475.2 | 352.1 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 900.5 | 214.6 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,532.5 | 603.5 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,364.0 | 562.0 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 915.8 | 217.7 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,341.5 | 556.5 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,405.5 | 571.5 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,416.0 | 572.5 | 4.22× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,155.5 | 510.5 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,030.5 | 3,083.0 | 4.23× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 938.8 | 222.1 | 4.23× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,467.5 | 583.5 | 4.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,457.0 | 580.5 | 4.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,689.5 | 870.5 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,497.0 | 589.0 | 4.24× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,408.5 | 568.0 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,429.5 | 572.0 | 4.25× faster |
| Output reuse: right shift | 8 × 3, int64 | 725.1 | 170.7 | 4.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,226.0 | 1,228.5 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,287.0 | 302.5 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,532.0 | 594.5 | 4.26× faster |
| fabs | 1,024 elements | 1,773.9 | 416.4 | 4.26× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,407.5 | 329.5 | 4.27× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,990.5 | 699.2 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,089.5 | 488.5 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,415.0 | 564.5 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,492.5 | 582.5 | 4.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,286.5 | 1,001.0 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,459.0 | 574.0 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,221.0 | 518.0 | 4.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,435.0 | 334.5 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,397.0 | 558.0 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,387.0 | 322.5 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,404.0 | 326.0 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,444.0 | 567.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,363.0 | 548.0 | 4.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,562.0 | 361.5 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.0 | 329.5 | 4.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.5 | 256.5 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,095.0 | 483.0 | 4.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,466.5 | 1,951.6 | 4.34× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,388.5 | 550.0 | 4.34× faster |
| broadcast to | 3 elements | 2,078.8 | 477.6 | 4.35× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.5 | 255.5 | 4.35× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,106.1 | 482.6 | 4.36× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,336.5 | 534.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,355.0 | 538.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,348.5 | 308.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,528.0 | 576.5 | 4.39× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,539.5 | 351.0 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,837.0 | 874.0 | 4.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,681.0 | 610.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,363.0 | 1,220.5 | 4.39× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 732.1 | 166.0 | 4.41× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,743.4 | 395.3 | 4.41× faster |
| in-place bitwise and | 1,024 elements | 1,153.5 | 261.5 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,430.0 | 550.5 | 4.41× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.0 | 321.5 | 4.42× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 722.5 | 163.5 | 4.42× faster |
| round | 1,024 elements | 1,241.0 | 280.5 | 4.42× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,245.0 | 281.0 | 4.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,629.0 | 818.0 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,574.0 | 1,031.0 | 4.44× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 918.5 | 207.0 | 4.44× faster |
| Output reuse: std | 512 × 3, float64 | 29,389.9 | 6,621.3 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,439.0 | 548.5 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,292.5 | 515.5 | 4.45× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,805.7 | 630.8 | 4.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,674.0 | 1,050.5 | 4.45× faster |
| Output reuse: left shift | 8 × 3, int64 | 727.8 | 163.5 | 4.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,473.5 | 331.0 | 4.45× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,875.5 | 419.7 | 4.47× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 885.0 | 198.0 | 4.47× faster |
| ones like | 1,024 elements | 1,316.0 | 294.3 | 4.47× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,875.8 | 419.2 | 4.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,788.5 | 845.5 | 4.48× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,376.0 | 529.5 | 4.49× faster |
| meshgrid | two 32-element vectors | 11,918.2 | 2,655.4 | 4.49× faster |
| interp | 1,024 elements | 7,335.2 | 1,633.2 | 4.49× faster |
| matmul | 3 elements | 728.7 | 162.2 | 4.49× faster |
| in-place bitwise xor | 1,024 elements | 1,146.0 | 255.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,386.5 | 531.0 | 4.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,642.5 | 1,255.0 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 654.2 | 145.5 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,020.5 | 6,005.0 | 4.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,356.5 | 745.9 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,308.5 | 513.0 | 4.50× faster |
| around | 1,024 elements | 1,440.7 | 320.0 | 4.50× faster |
| Array method: any | 1,024 elements | 1,424.1 | 316.2 | 4.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,099.2 | 2,684.0 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,175.5 | 482.5 | 4.51× faster |
| broadcast shapes | 3 elements | 1,231.0 | 273.0 | 4.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,346.5 | 298.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,326.5 | 514.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,280.5 | 503.5 | 4.53× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 739.2 | 163.2 | 4.53× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 895.0 | 197.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,237.5 | 1,155.5 | 4.53× faster |
| in-place bitwise or | 1,024 elements | 1,160.0 | 255.5 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,753.5 | 1,267.0 | 4.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,589.0 | 349.5 | 4.55× faster |
| 2D vector addition | existing row, tuple as left operand | 672.1 | 147.8 | 4.55× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 957.5 | 210.5 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,466.5 | 6,035.0 | 4.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,532.5 | 556.0 | 4.55× faster |
| repeat | 3 elements | 892.3 | 195.8 | 4.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,132.0 | 906.5 | 4.56× faster |
| ravel multi index | 1,024 elements | 5,780.5 | 1,268.0 | 4.56× faster |
| 2D vector subtraction | existing row, tuple as left operand | 670.3 | 147.0 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,116.0 | 244.5 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,488.5 | 1,202.0 | 4.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,472.3 | 760.3 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,462.5 | 1,196.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,821.5 | 1,492.5 | 4.57× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,218.5 | 6,388.4 | 4.57× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,161.5 | 2,876.1 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,204.0 | 481.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,242.0 | 1,144.0 | 4.58× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,518.5 | 549.5 | 4.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,899.0 | 632.3 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,278.0 | 278.5 | 4.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,797.0 | 826.5 | 4.59× faster |
| 2D vector addition | existing row, tuple as right operand | 671.4 | 146.1 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,200.5 | 478.0 | 4.60× faster |
| integer pow | 1,024 elements, int64 | 2,367.6 | 514.2 | 4.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,527.5 | 548.5 | 4.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 673.5 | 146.0 | 4.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.5 | 248.5 | 4.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 672.5 | 145.7 | 4.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,426.5 | 309.0 | 4.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.0 | 241.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,406.5 | 520.5 | 4.62× faster |
| integer power | 1,024 elements, int64 | 2,367.1 | 511.6 | 4.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 239.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,574.0 | 1,202.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,644.5 | 570.5 | 4.64× faster |
| vecdot | 3 elements | 705.1 | 152.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,514.5 | 1,188.5 | 4.64× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,410.0 | 518.5 | 4.65× faster |
| 2D vector subtraction | existing row, tuple as right operand | 666.0 | 143.1 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,469.0 | 528.0 | 4.68× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 685.5 | 146.4 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 919.0 | 196.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,517.0 | 536.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,372.5 | 1,142.5 | 4.70× faster |
| integer operator.power | 1,024 elements, int64 | 2,387.4 | 506.9 | 4.71× faster |
| count nonzero | 1,024 elements | 788.5 | 167.4 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,421.5 | 514.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,403.5 | 509.5 | 4.72× faster |
| Arguments: std correction | 512 × 3, float64 | 29,175.5 | 6,182.7 | 4.72× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,553.5 | 541.0 | 4.72× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,603.5 | 551.5 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,983.0 | 1,267.0 | 4.72× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 656.0 | 138.9 | 4.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,337.0 | 283.0 | 4.72× faster |
| 3D vector addition | existing row, tuple as left operand | 706.6 | 149.5 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,498.0 | 528.5 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,336.5 | 493.5 | 4.73× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,562.0 | 541.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,386.5 | 1,136.5 | 4.74× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,538.5 | 535.5 | 4.74× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,539.1 | 6,228.8 | 4.74× faster |
| 3D vector subtraction | existing row, tuple as left operand | 702.4 | 148.1 | 4.74× faster |
| prod | 1,024 elements | 2,339.6 | 492.4 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,487.5 | 523.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,637.0 | 554.5 | 4.76× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,478.0 | 519.5 | 4.77× faster |
| roll | 1,024 elements | 6,597.8 | 1,382.7 | 4.77× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,441.0 | 511.5 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,597.0 | 962.0 | 4.78× faster |
| 3D vector addition | existing row, tuple as right operand | 704.2 | 147.3 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,304.5 | 481.5 | 4.79× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,516.5 | 525.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,585.0 | 1,166.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,609.5 | 1,170.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,383.0 | 497.0 | 4.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 706.3 | 147.2 | 4.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,123.5 | 1,067.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,319.0 | 1,108.0 | 4.80× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,135.5 | 236.0 | 4.81× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,247.0 | 259.0 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,130.0 | 234.5 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,597.0 | 1,161.0 | 4.82× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,489.5 | 516.0 | 4.82× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,615.5 | 542.0 | 4.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 706.0 | 146.3 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,473.5 | 512.5 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,173.0 | 243.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,609.5 | 540.5 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,519.5 | 521.0 | 4.84× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,387.0 | 493.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,713.5 | 560.5 | 4.84× faster |
| Output reuse: var | 512 × 3, float64 | 28,217.5 | 5,820.4 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,336.5 | 481.0 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as right operand | 701.2 | 144.1 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,601.5 | 534.5 | 4.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,509.4 | 719.1 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,516.5 | 515.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,485.0 | 509.0 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,160.0 | 237.5 | 4.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,976.0 | 1,017.5 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,154.5 | 236.0 | 4.89× faster |
| split | 1,024 elements | 6,207.2 | 1,267.9 | 4.90× faster |
| Output reuse: sum | 512 × 3, float64 | 8,938.7 | 1,825.6 | 4.90× faster |
| array split | 1,024 elements | 5,689.6 | 1,161.8 | 4.90× faster |
| Output reuse: stack | 512 × 3, float64 | 7,133.6 | 1,455.4 | 4.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,992.1 | 814.1 | 4.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,396.0 | 1,098.5 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,425.0 | 493.5 | 4.91× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,284.0 | 260.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,548.5 | 516.0 | 4.94× faster |
| interp.unordered | 1,024 elements | 61,630.6 | 12,472.2 | 4.94× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,407.0 | 487.0 | 4.94× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 691.8 | 139.8 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,441.0 | 1,096.5 | 4.96× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,442.0 | 492.0 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,166.5 | 235.0 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,534.0 | 510.0 | 4.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,164.0 | 837.0 | 4.97× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,465.5 | 495.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,674.5 | 537.5 | 4.98× faster |
| Arguments: var correction | 512 × 3, float64 | 27,833.3 | 5,589.1 | 4.98× faster |
| integer operator.matmul | 3 elements, int64 | 698.9 | 140.2 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,552.5 | 511.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,619.0 | 524.0 | 5.00× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,023.7 | 1,004.3 | 5.00× faster |
| array split | 3 elements | 4,879.9 | 973.6 | 5.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,517.7 | 700.5 | 5.02× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,442.5 | 486.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,492.0 | 1,090.5 | 5.04× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,517.5 | 499.5 | 5.04× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,562.5 | 507.0 | 5.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,774.6 | 5,092.2 | 5.06× faster |
| outer | 3 elements | 1,739.9 | 342.8 | 5.08× faster |
| zeros like: dtype=bool | 8 elements | 1,051.8 | 207.2 | 5.08× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,406.1 | 5,588.2 | 5.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,417.5 | 1,262.0 | 5.09× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,243.0 | 244.0 | 5.09× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,540.5 | 498.5 | 5.10× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,386.6 | 1,837.5 | 5.11× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,734.6 | 5,624.4 | 5.11× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,856.1 | 558.7 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,186.5 | 232.0 | 5.11× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 961.5 | 188.0 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,181.5 | 231.0 | 5.11× faster |
| split | 3 elements | 5,483.7 | 1,072.1 | 5.11× faster |
| Array method: sum | 3 elements | 530.2 | 103.6 | 5.12× faster |
| flatnonzero | 1,024 elements | 3,404.6 | 663.9 | 5.13× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,120.7 | 997.5 | 5.13× faster |
| nonzero | 1,024 elements | 2,953.5 | 573.1 | 5.15× faster |
| searchsorted | 3 elements | 870.9 | 168.7 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,554.0 | 494.5 | 5.16× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,313.6 | 1,412.0 | 5.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,434.5 | 1,239.0 | 5.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,517.5 | 867.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,363.5 | 453.5 | 5.21× faster |
| Array method: mean | 1,024 elements | 2,264.6 | 434.4 | 5.21× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,484.5 | 476.0 | 5.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,856.5 | 1,117.0 | 5.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,723.5 | 900.5 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,596.5 | 494.5 | 5.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,404.5 | 457.5 | 5.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,867.5 | 1,115.0 | 5.26× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,537.5 | 481.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,640.5 | 500.5 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,588.5 | 490.5 | 5.28× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,191.0 | 7,782.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,475.0 | 467.0 | 5.30× faster |
| arctan2 | 1,024 elements | 16,641.1 | 3,131.1 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,871.5 | 1,104.0 | 5.32× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,473.0 | 463.5 | 5.34× faster |
| Array protocol: repr | 1,024 int64 elements | 29,164.2 | 5,465.0 | 5.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,755.0 | 889.5 | 5.35× faster |
| zeros like: dtype=bool | 512 elements | 1,089.3 | 203.3 | 5.36× faster |
| meshgrid | two 3-element vectors | 10,661.8 | 1,988.7 | 5.36× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,296.1 | 427.5 | 5.37× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,414.2 | 1,563.6 | 5.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,447.0 | 454.5 | 5.38× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,301.5 | 241.5 | 5.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,748.0 | 878.5 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,357.0 | 435.5 | 5.41× faster |
| array | 1,024 elements | 30,343.9 | 5,605.7 | 5.41× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,317.5 | 428.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,636.0 | 486.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,449.5 | 450.5 | 5.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,427.0 | 446.0 | 5.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,915.5 | 1,086.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,913.5 | 902.0 | 5.45× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,515.0 | 461.0 | 5.46× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,470.0 | 452.5 | 5.46× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,370.5 | 434.0 | 5.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 441.5 | 5.47× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,719.4 | 496.3 | 5.48× faster |
| sinh | 1,024 elements | 14,216.4 | 2,593.8 | 5.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,613.0 | 840.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,483.5 | 451.5 | 5.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,537.9 | 1,004.4 | 5.51× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,795.0 | 7,383.5 | 5.53× faster |
| Arguments: interp period | 8 elements | 9,030.9 | 1,632.9 | 5.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,079.0 | 917.5 | 5.54× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 428.5 | 5.54× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,143.7 | 747.6 | 5.54× faster |
| zeros like: dtype=float | 8 elements | 1,052.2 | 189.5 | 5.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,429.5 | 436.5 | 5.57× faster |
| argsort | 3 elements, non-monotonic | 1,128.0 | 202.3 | 5.58× faster |
| zeros like: dtype=int | 8 elements | 1,054.1 | 188.7 | 5.59× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,335.0 | 417.5 | 5.59× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,410.5 | 429.0 | 5.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,592.0 | 817.0 | 5.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,372.5 | 422.0 | 5.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,563.0 | 454.5 | 5.64× faster |
| interp.periodic | 3 elements | 8,584.3 | 1,519.6 | 5.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,771.5 | 843.5 | 5.66× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,936.1 | 870.6 | 5.67× faster |
| zeros like: dtype=int | 512 elements | 1,253.8 | 221.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,250.5 | 396.0 | 5.68× faster |
| around | 3 elements | 994.8 | 175.0 | 5.68× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,438.5 | 427.0 | 5.71× faster |
| zeros like: dtype=float | 512 elements | 1,259.5 | 220.4 | 5.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,824.5 | 843.0 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,803.0 | 837.5 | 5.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,629.5 | 632.5 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,380.0 | 414.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,715.5 | 820.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,356.5 | 409.5 | 5.75× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,141.2 | 3,667.8 | 5.76× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,419.3 | 419.7 | 5.76× faster |
| Array method: all | 3 elements | 986.4 | 170.8 | 5.78× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,733.0 | 3,923.2 | 5.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,252.5 | 388.5 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,901.5 | 845.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,359.5 | 406.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,299.5 | 393.5 | 5.84× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,361.5 | 403.0 | 5.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,347.5 | 400.0 | 5.87× faster |
| Output reuse: round | 8 × 3, float64 | 940.9 | 159.9 | 5.88× faster |
| in-place bitwise or | 3 elements | 852.0 | 144.5 | 5.90× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,448.0 | 415.0 | 5.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,542.7 | 11,436.3 | 5.91× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,332.5 | 394.5 | 5.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,368.5 | 1,074.0 | 5.93× faster |
| isclose | 1,024 elements | 16,801.6 | 2,811.6 | 5.98× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,451.0 | 408.5 | 6.00× faster |
| sum | 1,024 elements | 1,518.4 | 252.7 | 6.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,324.0 | 385.5 | 6.03× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,353.0 | 390.0 | 6.03× faster |
| argmax | 3 elements | 916.9 | 151.9 | 6.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,273.0 | 1,038.0 | 6.04× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,194.9 | 11,263.5 | 6.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,603.8 | 428.1 | 6.08× faster |
| argmin | 3 elements | 911.8 | 149.9 | 6.08× faster |
| in-place left shift | 3 elements | 872.0 | 143.0 | 6.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,753.5 | 615.0 | 6.10× faster |
| in-place bitwise xor | 3 elements | 867.0 | 142.0 | 6.11× faster |
| in-place right shift | 3 elements | 892.0 | 146.0 | 6.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,615.8 | 428.1 | 6.11× faster |
| in-place bitwise and | 3 elements | 871.0 | 142.0 | 6.13× faster |
| inner | 3 elements | 732.6 | 119.4 | 6.14× faster |
| hstack | 3 elements | 1,201.8 | 195.1 | 6.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,987.0 | 4,217.5 | 6.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,187.0 | 4,241.5 | 6.17× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,340.6 | 540.9 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,347.5 | 1,349.0 | 6.19× faster |
| Output reuse: mean | 512 × 3, float64 | 11,371.1 | 1,837.0 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,102.0 | 1,302.0 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,504.0 | 1,363.0 | 6.24× faster |
| operator.matmul | 3 elements | 795.6 | 127.5 | 6.24× faster |
| Output reuse: take | 512 × 3, float64 | 3,510.5 | 562.1 | 6.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,191.0 | 350.5 | 6.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,746.5 | 597.5 | 6.27× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,784.3 | 763.0 | 6.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,080.4 | 3,185.1 | 6.30× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,294.6 | 2,900.8 | 6.31× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,932.2 | 2,049.7 | 6.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,001.7 | 472.8 | 6.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,982.5 | 1,096.0 | 6.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,320.0 | 364.0 | 6.37× faster |
| 2D vector cross product | pre-existing rows | 453.2 | 71.0 | 6.38× faster |
| ones like | 3 elements | 1,037.7 | 162.4 | 6.39× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,739.3 | 271.2 | 6.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,294.0 | 1,291.5 | 6.42× faster |
| std | 1,024 elements | 10,879.8 | 1,688.8 | 6.44× faster |
| round | 3 elements | 877.4 | 135.9 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,416.5 | 1,303.5 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,527.0 | 1,310.5 | 6.51× faster |
| Array method: mean | 3 elements | 1,894.9 | 290.5 | 6.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,127.7 | 631.3 | 6.54× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,007.5 | 1,527.4 | 6.55× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,809.8 | 9,419.4 | 6.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,349.0 | 357.5 | 6.57× faster |
| allclose | 1,024 elements | 18,763.8 | 2,852.9 | 6.58× faster |
| ptp | 3 elements | 1,985.4 | 301.8 | 6.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,746.5 | 1,324.5 | 6.60× faster |
| tile | 1,024 elements | 2,816.3 | 426.2 | 6.61× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,790.0 | 5,566.0 | 6.61× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,659.6 | 401.3 | 6.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,008.5 | 1,056.5 | 6.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,319.0 | 1,252.5 | 6.64× faster |
| linspace | 1,024 elements | 5,023.6 | 753.4 | 6.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,669.5 | 399.0 | 6.69× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,040.2 | 9,413.8 | 6.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,323.8 | 939.0 | 6.73× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,225.1 | 775.5 | 6.74× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,592.2 | 525.6 | 6.83× faster |
| zeros like | 1,024 elements | 1,228.7 | 179.7 | 6.84× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,428.8 | 206.3 | 6.93× faster |
| clip | 3 elements | 1,727.5 | 248.7 | 6.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,986.5 | 428.5 | 6.97× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,294.9 | 615.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,368.0 | 337.5 | 7.02× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,436.5 | 344.5 | 7.07× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,465.6 | 4,437.2 | 7.09× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,753.8 | 247.0 | 7.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,529.5 | 356.0 | 7.11× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,134.6 | 1,284.5 | 7.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,247.0 | 314.0 | 7.16× faster |
| Arguments: unique options | 512 elements | 30,890.4 | 4,310.1 | 7.17× faster |
| ones | 3 elements | 796.2 | 110.6 | 7.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,903.1 | 263.9 | 7.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,305.0 | 318.5 | 7.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,629.5 | 1,591.0 | 7.31× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,377.7 | 598.3 | 7.32× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,331.5 | 318.0 | 7.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,870.5 | 391.5 | 7.33× faster |
| Output reuse: amin | 512 × 3, float64 | 18,865.5 | 2,553.6 | 7.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,587.0 | 349.0 | 7.41× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,691.0 | 2,385.5 | 7.42× faster |
| dot | 3 elements | 521.6 | 70.2 | 7.43× faster |
| isneginf | 3 elements | 1,281.3 | 171.5 | 7.47× faster |
| unique: return index | 8 elements | 4,424.2 | 587.5 | 7.53× faster |
| Output reuse: take | 8 × 3, float64 | 1,499.1 | 199.0 | 7.53× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,482.0 | 325.5 | 7.63× faster |
| 3D vector dot product | pre-existing rows | 533.8 | 70.0 | 7.63× faster |
| 2D vector dot product | pre-existing rows | 535.6 | 70.1 | 7.64× faster |
| random.uniform | 3 elements | 1,689.0 | 221.0 | 7.64× faster |
| Output reuse: prod | 8 × 3, float64 | 1,837.1 | 239.0 | 7.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,441.0 | 317.0 | 7.70× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,295.8 | 557.2 | 7.71× faster |
| mean | 1,024 elements | 2,546.2 | 326.9 | 7.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,431.5 | 310.0 | 7.84× faster |
| linspace: dtype=int64 | 8 samples | 5,317.3 | 677.6 | 7.85× faster |
| nansum | 1,024 elements, finite/NaN | 6,999.9 | 888.2 | 7.88× faster |
| indices | 2 × 2 | 2,451.7 | 310.8 | 7.89× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,711.4 | 214.9 | 7.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,586.0 | 324.5 | 7.97× faster |
| diagflat | 32 elements | 4,274.8 | 536.3 | 7.97× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,735.4 | 593.0 | 7.99× faster |
| zeros like | 3 elements | 933.9 | 116.5 | 8.02× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,367.5 | 295.0 | 8.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,671.0 | 2,695.5 | 8.04× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,558.3 | 192.0 | 8.12× faster |
| Output reuse: amax | 8 × 3, float64 | 2,127.5 | 261.9 | 8.12× faster |
| Output reuse: all | 8 × 3, float64 | 1,974.7 | 242.2 | 8.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,502.2 | 184.0 | 8.16× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,727.8 | 211.4 | 8.17× faster |
| operator.divmod | 1,024 elements | 10,141.7 | 1,240.5 | 8.18× faster |
| Output reuse: amin | 8 × 3, float64 | 2,165.5 | 264.8 | 8.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,479.5 | 301.0 | 8.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,311.0 | 280.0 | 8.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,289.0 | 277.0 | 8.26× faster |
| prod | 3 elements | 1,260.0 | 152.3 | 8.27× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,433.2 | 172.1 | 8.33× faster |
| integer divmod | 1,024 elements, int64 | 10,072.1 | 1,208.4 | 8.34× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,907.0 | 3,435.5 | 8.41× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,243.7 | 147.8 | 8.41× faster |
| Output reuse: any | 8 × 3, float64 | 1,945.3 | 230.9 | 8.42× faster |
| diagflat | 3 elements | 3,671.0 | 432.3 | 8.49× faster |
| any | 3 elements | 1,771.7 | 208.6 | 8.49× faster |
| linspace: dtype=float64 | 8 samples | 4,475.3 | 524.4 | 8.53× faster |
| Output reuse: amax | 512 × 3, float64 | 18,829.4 | 2,189.0 | 8.60× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,821.5 | 556.4 | 8.67× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,889.6 | 555.8 | 8.80× faster |
| linspace: dtype=bool | 8 samples | 4,909.0 | 558.0 | 8.80× faster |
| squared length | 3 elements | 584.1 | 66.3 | 8.81× faster |
| 2D vector squared length | pre-existing rows | 584.8 | 64.7 | 9.04× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,541.4 | 2,160.0 | 9.05× faster |
| 3D vector squared length | pre-existing rows | 584.6 | 64.6 | 9.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,482.6 | 2,151.4 | 9.06× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,349.4 | 2,236.6 | 9.10× faster |
| determinant | 3 × 3 | 2,361.8 | 259.1 | 9.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,554.5 | 1,699.0 | 9.16× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,793.1 | 517.1 | 9.27× faster |
| cumprod | 3 elements | 1,281.0 | 137.2 | 9.34× faster |
| linspace: endpoint=False | 8 samples | 3,833.1 | 409.9 | 9.35× faster |
| linalg.det | 3 × 3 | 2,422.5 | 258.6 | 9.37× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,870.5 | 2,846.5 | 9.44× faster |
| isposinf | 3 elements | 1,619.6 | 170.7 | 9.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,930.5 | 1,569.5 | 9.51× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,650.2 | 593.9 | 9.51× faster |
| Output reuse: all | 512 × 3, float64 | 8,433.2 | 885.1 | 9.53× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,234.0 | 2,953.5 | 9.56× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,906.8 | 2,070.3 | 9.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,311.0 | 1,578.0 | 9.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,366.5 | 1,575.0 | 9.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,306.0 | 1,558.0 | 9.82× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,750.8 | 177.6 | 9.86× faster |
| Output reuse: prod | 512 × 3, float64 | 8,656.7 | 874.8 | 9.90× faster |
| linspace: retstep=True | 8 samples | 4,170.8 | 420.8 | 9.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,330.5 | 1,537.5 | 9.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,947.1 | 195.2 | 9.97× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,871.5 | 1,985.1 | 10.01× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,580.9 | 345.4 | 10.37× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,603.7 | 154.2 | 10.40× faster |
| any | 1,024 elements | 2,181.7 | 209.2 | 10.43× faster |
| cumsum | 3 elements | 2,274.3 | 214.1 | 10.62× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,653.9 | 342.1 | 10.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,096.0 | 195.7 | 10.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,906.3 | 269.9 | 10.77× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,912.9 | 267.7 | 10.88× faster |
| sum | 3 elements | 1,241.7 | 111.9 | 11.10× faster |
| amax | 3 elements | 1,238.4 | 111.3 | 11.13× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,903.1 | 260.8 | 11.13× faster |
| unravel index | 1,024 elements | 15,425.9 | 1,355.7 | 11.38× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,325.3 | 552.1 | 11.46× faster |
| amin | 3 elements | 1,266.9 | 109.9 | 11.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,406.5 | 1,064.5 | 11.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,151.5 | 1,023.5 | 11.87× faster |
| nansum | 3 elements, finite/NaN | 3,506.0 | 293.2 | 11.96× faster |
| tile | 3 elements | 2,339.5 | 193.0 | 12.12× faster |
| mean | 3 elements | 2,212.6 | 180.9 | 12.23× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,594.3 | 22,177.8 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,421.0 | 999.0 | 12.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,288.0 | 978.5 | 12.56× faster |
| integer mod | 1,024 elements, int64 | 8,452.4 | 668.9 | 12.64× faster |
| integer remainder | 1,024 elements, int64 | 8,453.4 | 665.0 | 12.71× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,388.4 | 656.8 | 12.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,666.3 | 1,224.8 | 12.79× faster |
| argwhere | 3 elements | 1,873.6 | 145.8 | 12.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,353.5 | 1,037.5 | 12.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,354.0 | 1,037.0 | 12.88× faster |
| distance | 3 elements | 1,539.5 | 118.7 | 12.97× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,622.3 | 4,640.6 | 13.06× faster |
| 3D vector length (norm) | pre-existing rows | 1,027.4 | 78.1 | 13.15× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,733.3 | 4,606.7 | 13.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,634.7 | 4,604.6 | 13.39× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,084.0 | 2,097.0 | 13.39× faster |
| 2D vector length (norm) | pre-existing rows | 1,039.6 | 77.5 | 13.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,308.0 | 989.5 | 13.45× faster |
| Output reuse: any | 512 × 3, float64 | 7,579.6 | 563.0 | 13.46× faster |
| random.seed | seed value | 1,382.9 | 102.7 | 13.47× faster |
| 2D vector distance | pre-existing rows | 1,519.4 | 112.6 | 13.49× faster |
| 3D vector distance | pre-existing rows | 1,535.9 | 113.7 | 13.51× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,257.6 | 4,677.8 | 13.52× faster |
| 2D vector squared distance | pre-existing rows | 966.3 | 71.3 | 13.55× faster |
| all | 3 elements | 1,676.4 | 123.5 | 13.57× faster |
| 3D vector squared distance | pre-existing rows | 977.4 | 72.0 | 13.57× faster |
| linalg.norm | 3 elements | 1,059.6 | 77.9 | 13.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,354.5 | 1,936.5 | 13.61× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,443.2 | 4,640.9 | 13.67× faster |
| squared distance | 3 elements | 988.9 | 72.0 | 13.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,860.8 | 4,644.7 | 13.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,606.0 | 987.0 | 13.79× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,870.0 | 4,600.4 | 13.88× faster |
| unique: axis=0, return counts | 512 × 2 | 195,273.0 | 14,028.1 | 13.92× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,156.4 | 4,483.3 | 14.09× faster |
| normalize | 3 elements | 1,714.2 | 119.0 | 14.41× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,318.3 | 4,445.7 | 14.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,885.0 | 333.5 | 14.65× faster |
| 3D vector normalization | pre-existing rows | 1,757.3 | 118.8 | 14.79× faster |
| unique: axis=0, return index | 512 × 2 | 205,910.8 | 13,892.5 | 14.82× faster |
| Output reuse: mean | 8 × 3, float64 | 3,994.0 | 268.3 | 14.89× faster |
| 2D vector normalization | pre-existing rows | 1,746.4 | 116.7 | 14.96× faster |
| roll | 3 elements | 5,797.3 | 384.7 | 15.07× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,977.9 | 196.7 | 15.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,285.5 | 4,568.3 | 15.17× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,659.5 | 1,887.0 | 15.19× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,903.7 | 4,501.4 | 15.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,682.5 | 304.5 | 15.38× faster |
| random.randint | 3 elements | 4,186.5 | 272.2 | 15.38× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,698.5 | 1,856.5 | 15.46× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,566.6 | 164.8 | 15.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,864.5 | 756.5 | 15.68× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,496.1 | 14,533.5 | 15.72× faster |
| linspace | 3 elements | 3,956.8 | 250.8 | 15.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,793.0 | 739.5 | 15.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,697.5 | 720.0 | 16.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,575.0 | 4,562.1 | 16.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,843.0 | 234.0 | 16.42× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,108.2 | 188.2 | 16.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,544.2 | 3,719.8 | 16.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,540.0 | 693.0 | 16.65× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,287.6 | 853.2 | 16.75× faster |
| Output reuse: std | 8 × 3, float64 | 10,313.6 | 615.0 | 16.77× faster |
| unique | 1,024 elements | 10,038.1 | 595.2 | 16.87× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,058.6 | 3,674.4 | 16.89× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,634.8 | 3,648.1 | 16.90× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,009.0 | 233.0 | 17.21× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,952.5 | 3,584.7 | 17.28× faster |
| Output reuse: var | 8 × 3, float64 | 9,594.6 | 548.1 | 17.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,866.5 | 734.0 | 17.53× faster |
| unique: return counts | 8 elements | 8,719.8 | 495.7 | 17.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,664.5 | 706.5 | 17.93× faster |
| nanmax | 3 elements, finite/NaN | 2,430.5 | 135.2 | 17.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,773.5 | 710.5 | 17.98× faster |
| Arguments: unique equal nan | 8 elements | 8,431.3 | 467.1 | 18.05× faster |
| nanmin | 3 elements, finite/NaN | 2,444.2 | 135.3 | 18.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,781.2 | 263.9 | 18.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,236.0 | 229.5 | 18.46× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,479.7 | 3,120.0 | 18.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,936.0 | 681.0 | 19.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,660.0 | 502.0 | 21.24× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,258.5 | 1,138.5 | 21.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,145.5 | 521.0 | 21.39× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,852.9 | 832.4 | 21.45× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,050.2 | 464.8 | 21.62× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,850.0 | 1,137.5 | 21.85× faster |
| Array protocol: contains | 3 int64 elements | 1,488.6 | 67.6 | 22.02× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,583.2 | 476.0 | 22.23× faster |
| Arguments: unique options | 8 elements | 17,239.3 | 771.5 | 22.35× faster |
| Arguments: var correction | 8 × 3, float64 | 9,759.5 | 434.2 | 22.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,735.0 | 473.0 | 22.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,337.0 | 481.5 | 23.55× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,799.6 | 408.9 | 23.97× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,341.5 | 514.5 | 23.99× faster |
| Arguments: std correction | 8 × 3, float64 | 10,349.1 | 428.5 | 24.15× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,258.0 | 503.5 | 24.35× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,390.5 | 425.5 | 24.42× faster |
| unique | 3 elements | 7,203.0 | 273.0 | 26.38× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,484.5 | 2,175.6 | 26.42× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,729.5 | 519.0 | 26.45× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,074.0 | 532.0 | 26.45× faster |
| isclose | 3 elements | 13,386.2 | 501.5 | 26.69× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,964.0 | 2,144.4 | 27.03× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,230.0 | 2,100.2 | 28.20× faster |
| std | 3 elements | 9,207.4 | 290.3 | 31.72× faster |
| allclose | 3 elements | 15,273.0 | 367.4 | 41.57× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,420.2 | 867.7 | 47.74× faster |
| unique: axis=0, return index | 8 × 2 | 32,110.0 | 649.4 | 49.45× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,460.6 | 894.4 | 56.42× faster |
| unique: axis=0, return counts | 8 × 2 | 38,101.2 | 665.1 | 57.29× faster |
| cross | 3 elements | 14,740.1 | 128.4 | 114.80× faster |
| 3D vector cross product | pre-existing rows | 14,678.6 | 126.5 | 116.04× faster |
| Array protocol: repr | 3 int64 elements | 18,814.8 | 105.9 | 177.67× faster |
| coplanar | 4 points | 20,004.5 | 66.4 | 301.27× faster |
| coplanar | 1,024 points | 1,104,575.7 | 2,325.2 | 475.05× faster |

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
