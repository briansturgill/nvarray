# nvarray full benchmark (x86_64, linux)

**2026-12-16 14:21 MST** · **4006 benchmark measurements** · **2003 NumPy comparisons**

nvarray faster than NumPy: **1996/2003**
Median nvarray vs NumPy: **3.32× faster** · Average nvarray vs NumPy: **5.39× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 83.2 | 86.8 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 84.1 | 86.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.1 | 86.8 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.9 | 48.1 | 1.03× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 24,212.5 | 24,817.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 84.5 | 85.7 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.9 | 47.0 | 1.00× slower |
| Arguments: bincount weights | 512 elements | 1,041.8 | 1,014.7 | 1.03× faster |
| divmod | 1,024 elements | 10,503.5 | 10,218.8 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,675.6 | 21,532.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,971.9 | 59,676.2 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,557.4 | 66,752.4 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 223.4 | 209.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,782.7 | 12,865.6 | 1.07× faster |
| Array method: tolist | 3 elements | 124.9 | 112.8 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,696.9 | 2,380.3 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.1 | 123.9 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 284.1 | 248.6 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.6 | 119.3 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.8 | 121.8 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.0 | 118.9 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.9 | 151.7 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 140.8 | 120.1 | 1.17× faster |
| Array method: reshape | 1,024 elements | 211.2 | 177.7 | 1.19× faster |
| Array method: transpose | 3 elements | 251.8 | 208.3 | 1.21× faster |
| subtract | 1,024 elements | 640.6 | 523.5 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,578.7 | 1,282.1 | 1.23× faster |
| Array method: transpose | 1,024 elements | 254.9 | 203.5 | 1.25× faster |
| Array method: tobytes | 3 elements | 109.4 | 86.6 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,845.1 | 46,368.9 | 1.27× faster |
| Output reuse: floor | 512 × 3, float64 | 762.9 | 601.0 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,512.5 | 51,590.3 | 1.27× faster |
| Output reuse: ceil | 512 × 3, float64 | 765.3 | 601.4 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,138.8 | 2,466.1 | 1.27× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,218.5 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,691.4 | 9,617.4 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 384.6 | 290.6 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,595.4 | 9,448.9 | 1.33× faster |
| sqrt | 1,024 elements | 1,146.4 | 857.4 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.3 | 116.6 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.9 | 117.0 | 1.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 387.5 | 288.0 | 1.35× faster |
| Array method: reshape | 3 elements | 209.1 | 154.4 | 1.35× faster |
| floor | 1,024 elements | 582.1 | 423.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,230.0 | 884.0 | 1.39× faster |
| ceil | 1,024 elements | 597.7 | 425.0 | 1.41× faster |
| Output reuse: log | 512 × 3, float64 | 8,839.5 | 6,282.9 | 1.41× faster |
| Array method: ravel | 1,024 elements | 140.0 | 99.5 | 1.41× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,164.5 | 12,162.0 | 1.41× faster |
| Array method: ravel | 3 elements | 139.9 | 99.0 | 1.41× faster |
| log | 1,024 elements | 6,163.1 | 4,353.4 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,495.0 | 1,054.3 | 1.42× faster |
| Output reuse: abs | 512 × 3, float64 | 759.8 | 531.2 | 1.43× faster |
| Output reuse: arccos | 8 × 3, float64 | 529.1 | 365.5 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 523.8 | 361.5 | 1.45× faster |
| float64 | scalar 1,024 | 132.1 | 91.1 | 1.45× faster |
| isfinite | 1,024 elements | 641.8 | 442.1 | 1.45× faster |
| Output reuse: sinh | 8 × 3, float64 | 724.0 | 498.4 | 1.45× faster |
| Output reuse: exp | 512 × 3, float64 | 8,661.5 | 5,949.5 | 1.46× faster |
| float64 | scalar 3 | 132.0 | 90.3 | 1.46× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,953.5 | 11,556.5 | 1.47× faster |
| exp | 1,024 elements | 6,096.9 | 4,139.9 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,384.5 | 939.0 | 1.47× faster |
| square | 3 elements | 418.4 | 283.5 | 1.48× faster |
| iterable | 3 elements | 127.6 | 85.8 | 1.49× faster |
| sqrt out | 512 elements | 784.1 | 524.8 | 1.49× faster |
| absolute | 1,024 elements | 593.5 | 397.0 | 1.49× faster |
| Output reuse: negative | 512 × 3, float64 | 707.6 | 472.8 | 1.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,456.0 | 11,651.0 | 1.50× faster |
| abs | 1,024 elements | 597.2 | 397.5 | 1.50× faster |
| iterable | 1,024 elements | 128.0 | 85.1 | 1.50× faster |
| true divide | 1,024 elements | 935.8 | 621.2 | 1.51× faster |
| integer divide | 1,024 elements, int64 | 2,364.3 | 1,566.2 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,351.9 | 894.1 | 1.51× faster |
| divide | 1,024 elements | 936.4 | 618.8 | 1.51× faster |
| integer subtract | 1,024 elements, int64 | 624.0 | 406.5 | 1.54× faster |
| Output reuse: sin | 8 × 3, float64 | 548.1 | 356.0 | 1.54× faster |
| Output reuse: isinf | 512 × 3, float64 | 669.8 | 434.1 | 1.54× faster |
| Output reuse: floor divide | 8 × 3, float64 | 851.0 | 549.7 | 1.55× faster |
| Output reuse: power | 8 × 3, float64 | 1,056.1 | 681.9 | 1.55× faster |
| zeros | 3 elements | 169.7 | 107.7 | 1.58× faster |
| normalize | 1,024 elements | 2,692.0 | 1,707.5 | 1.58× faster |
| less | 1,024 elements | 541.8 | 343.2 | 1.58× faster |
| Output reuse: isfinite | 512 × 3, float64 | 684.8 | 433.1 | 1.58× faster |
| greater equal | 1,024 elements | 541.9 | 342.2 | 1.58× faster |
| integer true divide | 1,024 elements, int64 | 2,483.5 | 1,565.4 | 1.59× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,825.0 | 1,146.0 | 1.59× faster |
| nvarray | 3 elements | 169.6 | 106.3 | 1.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 859.6 | 536.5 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 574.9 | 357.5 | 1.61× faster |
| empty | 3 elements | 167.5 | 104.0 | 1.61× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,420.1 | 2,111.3 | 1.62× faster |
| Array method: min | 1,024 elements | 725.2 | 447.4 | 1.62× faster |
| random.rand | 1,024 elements | 6,229.6 | 3,815.5 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 393.1 | 240.3 | 1.64× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,257.3 | 766.9 | 1.64× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,268.5 | 772.5 | 1.64× faster |
| greater | 1,024 elements | 562.6 | 342.4 | 1.64× faster |
| add | 3 elements | 370.2 | 224.6 | 1.65× faster |
| in-place floor divide | 1,024 elements | 2,040.0 | 1,235.5 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 531.1 | 321.6 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 519.8 | 313.3 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,536.5 | 926.0 | 1.66× faster |
| empty | 1,024 elements | 198.0 | 119.3 | 1.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,086.9 | 650.5 | 1.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 832.2 | 497.9 | 1.67× faster |
| ndim | 1,024 elements | 179.6 | 107.3 | 1.67× faster |
| less equal | 1,024 elements | 530.3 | 316.8 | 1.67× faster |
| ndim | 3 elements | 179.6 | 107.1 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,566.0 | 925.5 | 1.69× faster |
| zeros | 1,024 elements | 323.3 | 190.4 | 1.70× faster |
| 3D vector subtraction | pre-existing rows | 416.6 | 245.1 | 1.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,229.5 | 1,898.5 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 882.0 | 518.0 | 1.70× faster |
| Output reuse: trunc | 512 × 3, float64 | 769.8 | 451.9 | 1.70× faster |
| array | 3 elements | 319.1 | 186.3 | 1.71× faster |
| multiply | 3 elements | 369.6 | 213.8 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,520.7 | 1,457.6 | 1.73× faster |
| not equal | 1,024 elements | 547.4 | 315.8 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,761.6 | 1,583.5 | 1.74× faster |
| Arguments: empty like shape | 512 × 3, float64 | 423.8 | 242.3 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,634.5 | 932.5 | 1.75× faster |
| 3D vector component-wise multiplication | pre-existing rows | 419.0 | 238.6 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,429.0 | 812.5 | 1.76× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 890.5 | 504.5 | 1.77× faster |
| Array method: astype | 1,024 elements | 825.3 | 467.4 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,630.0 | 922.5 | 1.77× faster |
| integer add | 1,024 elements, int64 | 621.5 | 351.6 | 1.77× faster |
| empty like | 3 elements | 280.6 | 158.4 | 1.77× faster |
| Output reuse: signbit | 512 × 3, float64 | 597.9 | 337.0 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,348.5 | 760.0 | 1.77× faster |
| integer negative | 1,024 elements, int64 | 579.3 | 326.3 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,439.5 | 809.5 | 1.78× faster |
| 2D vector component-wise division | pre-existing rows | 396.4 | 222.5 | 1.78× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,203.8 | 1,236.9 | 1.78× faster |
| equal | 1,024 elements | 563.4 | 315.8 | 1.78× faster |
| Array method: max | 1,024 elements | 721.7 | 403.1 | 1.79× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,765.4 | 2,100.8 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,230.5 | 1,244.0 | 1.79× faster |
| size | 3 elements | 223.1 | 124.0 | 1.80× faster |
| Output reuse: rint | 512 × 3, float64 | 779.9 | 433.4 | 1.80× faster |
| column stack | 1,024 elements | 2,570.6 | 1,426.6 | 1.80× faster |
| subtract | 3 elements | 368.2 | 204.3 | 1.80× faster |
| Arguments: take clip | 512 × 3, float64 | 2,434.6 | 1,348.6 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 939.5 | 519.5 | 1.81× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,252.7 | 691.8 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,375.6 | 756.2 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,389.0 | 763.0 | 1.82× faster |
| Output reuse: arctan | 8 × 3, float64 | 512.0 | 280.6 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,719.5 | 4,772.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.0 | 775.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,492.5 | 813.5 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,178.0 | 1,187.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,905.5 | 4,842.5 | 1.84× faster |
| size | 1,024 elements | 224.6 | 121.8 | 1.84× faster |
| integer operator.true divide | 3 elements, int64 | 826.8 | 446.8 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.0 | 762.0 | 1.87× faster |
| fromiter | 3 elements | 546.1 | 291.4 | 1.87× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.5 | 283.0 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,674.7 | 2,490.3 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,537.0 | 818.5 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,446.5 | 768.5 | 1.88× faster |
| frombuffer.writable | 3 elements | 235.2 | 124.8 | 1.88× faster |
| searchsorted | 1,024 elements | 13,652.6 | 7,229.4 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 236.8 | 125.3 | 1.89× faster |
| trunc | 1,024 elements | 707.0 | 373.9 | 1.89× faster |
| negative | 1,024 elements | 562.2 | 296.6 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,472.0 | 776.5 | 1.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,541.6 | 13,429.6 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.3 | 299.5 | 1.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,490.3 | 13,355.2 | 1.91× faster |
| integer maximum | 1,024 elements, int64 | 699.3 | 365.0 | 1.92× faster |
| Output reuse: log2 | 8 × 3, float64 | 550.0 | 286.7 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,476.5 | 769.0 | 1.92× faster |
| 2D vector addition | pre-existing rows | 418.8 | 218.1 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,197.5 | 623.5 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,838.5 | 1,998.5 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,477.5 | 766.0 | 1.93× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.8 | 404.8 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,240.5 | 1,160.0 | 1.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,166.8 | 13,531.9 | 1.93× faster |
| isinf | 1,024 elements | 624.5 | 321.6 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,403.5 | 722.5 | 1.94× faster |
| Array method: all | 1,024 elements | 1,320.1 | 679.3 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,879.5 | 1,996.0 | 1.94× faster |
| Arguments: tobytes order | 512 × 3, float64 | 914.2 | 469.5 | 1.95× faster |
| 3D vector addition | pre-existing rows | 420.7 | 216.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 510.8 | 261.9 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 706.4 | 362.1 | 1.95× faster |
| concatenate | 1,024 elements | 1,052.9 | 538.0 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,007.5 | 2,046.5 | 1.96× faster |
| nvarray | 1,024 elements | 328.4 | 167.6 | 1.96× faster |
| Output reuse: add | 512 × 3, float64 | 1,102.1 | 562.4 | 1.96× faster |
| Output reuse: expm1 | 8 × 3, float64 | 548.2 | 279.7 | 1.96× faster |
| logical xor | 3 elements | 370.9 | 189.2 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,314.5 | 670.5 | 1.96× faster |
| integer less equal | 1,024 elements, int64 | 652.3 | 331.6 | 1.97× faster |
| integer greater | 1,024 elements, int64 | 649.3 | 329.7 | 1.97× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 997.5 | 504.5 | 1.98× faster |
| integer operator.add | 1,024 elements, int64 | 781.2 | 394.6 | 1.98× faster |
| integer add | 3 elements, int64 | 364.5 | 184.0 | 1.98× faster |
| integer less | 1,024 elements, int64 | 654.6 | 330.4 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,176.0 | 1,602.5 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 292.4 | 147.1 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 739.7 | 372.1 | 1.99× faster |
| Output reuse: degrees | 8 × 3, float64 | 406.4 | 204.3 | 1.99× faster |
| sin out | 8 elements | 436.6 | 219.4 | 1.99× faster |
| where | 1,024 elements | 1,725.8 | 866.7 | 1.99× faster |
| integer greater equal | 1,024 elements, int64 | 657.0 | 329.7 | 1.99× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,237.3 | 1,122.3 | 1.99× faster |
| empty like | 1,024 elements | 312.4 | 156.5 | 2.00× faster |
| Array method: copy | 3 elements | 243.0 | 121.6 | 2.00× faster |
| Array method: flatten | 3 elements | 248.3 | 124.2 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,124.0 | 1,561.5 | 2.00× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,100.0 | 549.8 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,553.5 | 775.0 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 529.9 | 264.2 | 2.01× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,034.5 | 1,013.5 | 2.01× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 443.8 | 221.0 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,097.0 | 2,039.0 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,549.0 | 769.0 | 2.01× faster |
| where(condition): 1d | 512 elements | 1,487.2 | 737.2 | 2.02× faster |
| random.uniform | 1,024 elements | 7,941.9 | 3,934.7 | 2.02× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,173.0 | 580.0 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,410.6 | 697.2 | 2.02× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,112.8 | 550.0 | 2.02× faster |
| cumprod | 1,024 elements | 5,135.7 | 2,538.0 | 2.02× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,160.0 | 573.0 | 2.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 418.2 | 206.5 | 2.03× faster |
| logical or | 3 elements | 382.1 | 187.7 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 440.2 | 216.0 | 2.04× faster |
| signbit | 1,024 elements | 582.5 | 284.9 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,033.1 | 505.2 | 2.04× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,833.7 | 896.2 | 2.05× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,582.0 | 772.5 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,175.0 | 570.5 | 2.06× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 992.0 | 481.0 | 2.06× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,168.5 | 565.5 | 2.07× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,137.5 | 550.0 | 2.07× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,129.5 | 546.0 | 2.07× faster |
| Output reuse: radians | 8 × 3, float64 | 406.4 | 196.1 | 2.07× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,180.5 | 569.5 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,159.5 | 558.5 | 2.08× faster |
| deg2rad | 3 elements | 330.1 | 159.0 | 2.08× faster |
| arctan2 | 3 elements | 422.7 | 203.5 | 2.08× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,184.5 | 570.0 | 2.08× faster |
| Output reuse: greater equal | 512 × 3, float64 | 843.5 | 405.9 | 2.08× faster |
| arcsinh | 3 elements | 446.9 | 214.6 | 2.08× faster |
| interp.periodic | 1,024 elements | 38,501.6 | 18,483.8 | 2.08× faster |
| radians | 3 elements | 331.7 | 159.2 | 2.08× faster |
| fabs | 3 elements | 408.0 | 195.6 | 2.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 765.1 | 366.2 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 405.3 | 193.9 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 385.4 | 184.2 | 2.09× faster |
| integer multiply | 3 elements, int64 | 370.9 | 177.1 | 2.09× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,961.3 | 4,278.1 | 2.09× faster |
| sinh | 3 elements | 446.4 | 212.9 | 2.10× faster |
| Output reuse: square | 512 × 3, float64 | 753.3 | 359.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,790.5 | 1,329.5 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 840.5 | 400.0 | 2.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,110.5 | 528.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,791.5 | 851.5 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,225.0 | 1,531.0 | 2.11× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,149.5 | 545.4 | 2.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,307.0 | 620.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,215.5 | 1,524.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,332.5 | 631.0 | 2.11× faster |
| where(condition): 1d | 8 elements | 375.0 | 177.5 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,171.5 | 554.0 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,402.7 | 663.1 | 2.12× faster |
| Array method: astype | 3 elements | 308.7 | 145.9 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,308.5 | 1,563.0 | 2.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 938.5 | 443.0 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 577.6 | 272.6 | 2.12× faster |
| Output reuse: concatenate | 8 × 3, float64 | 804.7 | 379.7 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,312.0 | 1,561.5 | 2.12× faster |
| integer divmod | 3 elements, int64 | 958.7 | 451.6 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,003.5 | 472.5 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 612.3 | 288.2 | 2.12× faster |
| operator.divmod | 3 elements | 1,007.3 | 474.1 | 2.12× faster |
| integer remainder | 3 elements, int64 | 391.8 | 184.4 | 2.12× faster |
| right shift | 3 elements | 363.0 | 170.4 | 2.13× faster |
| integer operator.negative | 1,024 elements, int64 | 681.5 | 319.4 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,793.0 | 1,774.0 | 2.14× faster |
| 2D vector subtraction | pre-existing rows | 415.3 | 193.9 | 2.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,735.5 | 1,744.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,729.5 | 1,741.0 | 2.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,082.5 | 505.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,244.0 | 580.0 | 2.14× faster |
| integer mod | 3 elements, int64 | 395.6 | 184.4 | 2.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,091.5 | 507.5 | 2.15× faster |
| frombuffer | 3 elements | 249.8 | 116.1 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 700.6 | 325.4 | 2.15× faster |
| frombuffer | 1,024 elements | 249.9 | 116.0 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 666.0 | 309.0 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,285.0 | 1,524.0 | 2.16× faster |
| pow | 1,024 elements | 16,689.9 | 7,741.0 | 2.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,478.0 | 685.5 | 2.16× faster |
| power | 1,024 elements | 16,697.2 | 7,732.1 | 2.16× faster |
| Output reuse: greater | 512 × 3, float64 | 864.0 | 399.9 | 2.16× faster |
| Output reuse: divide | 8 × 3, float64 | 656.7 | 303.8 | 2.16× faster |
| concatenate | 3 elements | 576.1 | 266.3 | 2.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 946.5 | 437.5 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,231.5 | 568.5 | 2.17× faster |
| integer operator.less | 1,024 elements, int64 | 705.6 | 325.7 | 2.17× faster |
| log10 | 3 elements | 432.9 | 199.5 | 2.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 705.5 | 324.8 | 2.17× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,078.6 | 496.5 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,146.5 | 1,907.5 | 2.17× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,338.5 | 2,455.4 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,236.0 | 568.0 | 2.18× faster |
| rint | 1,024 elements | 668.4 | 306.2 | 2.18× faster |
| argmax | 1,024 elements | 1,129.6 | 516.4 | 2.19× faster |
| Array protocol: pickle | 3 int64 elements | 4,070.6 | 1,858.8 | 2.19× faster |
| integer minimum | 1,024 elements, int64 | 761.8 | 347.8 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.0 | 551.5 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,232.0 | 562.0 | 2.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,343.0 | 612.5 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,767.5 | 1,716.5 | 2.19× faster |
| integer subtract | 3 elements, int64 | 370.8 | 168.9 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 858.5 | 391.0 | 2.20× faster |
| rad2deg | 3 elements | 330.4 | 150.4 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,370.0 | 1,533.0 | 2.20× faster |
| fmax | 1,024 elements | 817.7 | 371.5 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,087.1 | 1,402.5 | 2.20× faster |
| squared distance | 1,024 elements | 1,596.0 | 724.0 | 2.20× faster |
| integer not equal | 1,024 elements, int64 | 602.6 | 273.2 | 2.21× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.5 | 580.5 | 2.21× faster |
| expm1 | 3 elements | 422.8 | 191.5 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.0 | 570.5 | 2.21× faster |
| arcsinh | 1,024 elements | 17,077.0 | 7,730.3 | 2.21× faster |
| integer pow | 3 elements, int64 | 363.6 | 164.4 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,420.0 | 642.0 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,061.5 | 22,623.0 | 2.21× faster |
| integer power | 3 elements, int64 | 363.9 | 164.4 | 2.21× faster |
| bitwise xor | 1,024 elements | 677.5 | 305.8 | 2.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.6 | 169.9 | 2.22× faster |
| copy | 3 elements | 426.7 | 192.5 | 2.22× faster |
| hypot | 3 elements | 376.5 | 169.8 | 2.22× faster |
| left shift | 3 elements | 368.6 | 165.9 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 668.3 | 300.3 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,414.0 | 1,983.0 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,277.5 | 573.5 | 2.23× faster |
| diff | 1,024 elements | 2,399.3 | 1,077.1 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,442.5 | 1,994.0 | 2.23× faster |
| Arguments: interp period | 512 elements | 16,397.5 | 7,359.9 | 2.23× faster |
| degrees | 3 elements | 336.1 | 150.8 | 2.23× faster |
| Arguments: transpose axes | 8 × 3, float64 | 481.0 | 215.7 | 2.23× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,333.5 | 1,046.0 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,187.0 | 1,428.5 | 2.23× faster |
| integer operator.multiply | 1,024 elements, int64 | 816.1 | 365.5 | 2.23× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,337.0 | 598.0 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,376.5 | 615.0 | 2.24× faster |
| fmin | 1,024 elements | 822.3 | 367.3 | 2.24× faster |
| log1p | 3 elements | 428.5 | 191.2 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,459.5 | 22,489.0 | 2.24× faster |
| Array method: flatten | 1,024 elements | 420.9 | 187.5 | 2.24× faster |
| floor divide | 1,024 elements | 9,185.1 | 4,089.0 | 2.25× faster |
| Array method: copy | 1,024 elements | 412.4 | 183.4 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 483.0 | 214.7 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,788.0 | 1,239.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,265.5 | 561.5 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,216.0 | 539.5 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,275.0 | 565.0 | 2.26× faster |
| integer operator.greater equal | 1,024 elements, int64 | 733.1 | 324.6 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,229.5 | 544.0 | 2.26× faster |
| log | 3 elements | 418.8 | 185.0 | 2.26× faster |
| log2 | 3 elements | 423.4 | 187.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 661.6 | 292.2 | 2.26× faster |
| arctan | 3 elements | 422.8 | 186.7 | 2.26× faster |
| arcsin | 3 elements | 417.8 | 183.8 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,365.5 | 600.5 | 2.27× faster |
| Output reuse: subtract | 8 × 3, float64 | 665.1 | 292.2 | 2.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 968.0 | 425.0 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,208.5 | 530.5 | 2.28× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.5 | 478.0 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 892.7 | 391.6 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 435.5 | 191.0 | 2.28× faster |
| Arguments: bincount weights | 8 elements | 523.1 | 229.3 | 2.28× faster |
| Output reuse: invert | 512 × 3, int64 | 715.0 | 313.4 | 2.28× faster |
| bitwise xor | 3 elements | 364.7 | 159.5 | 2.29× faster |
| bitwise and | 1,024 elements | 685.3 | 299.7 | 2.29× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.9 | 175.3 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 424.5 | 185.5 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,358.0 | 1,902.0 | 2.29× faster |
| integer abs | 1,024 elements, int64 | 637.9 | 277.8 | 2.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 371.9 | 161.9 | 2.30× faster |
| ceil | 3 elements | 340.0 | 148.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,817.0 | 790.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 803.5 | 349.0 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 638.7 | 277.2 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 796.5 | 345.5 | 2.31× faster |
| floor | 3 elements | 340.3 | 147.4 | 2.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,749.0 | 1,623.5 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,247.5 | 539.5 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,242.0 | 536.0 | 2.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 632.9 | 273.1 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,235.0 | 532.5 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,274.5 | 548.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,005.0 | 1,722.0 | 2.33× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,019.5 | 1,728.1 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 428.0 | 184.0 | 2.33× faster |
| sqrt out | 8 elements | 371.2 | 159.4 | 2.33× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,105.0 | 1,332.4 | 2.33× faster |
| integer operator.not equal | 1,024 elements, int64 | 634.1 | 272.1 | 2.33× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 581.0 | 249.3 | 2.33× faster |
| multiply | 1,024 elements | 682.2 | 292.7 | 2.33× faster |
| log2 | 1,024 elements | 7,496.7 | 3,213.0 | 2.33× faster |
| Output reuse: less | 512 × 3, float64 | 833.7 | 356.9 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.5 | 565.5 | 2.34× faster |
| bitwise or | 3 elements | 371.7 | 159.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 819.5 | 350.5 | 2.34× faster |
| bitwise and | 3 elements | 371.2 | 158.7 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,069.0 | 1,739.5 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,189.5 | 1,362.5 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 434.5 | 185.5 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,488.0 | 11,302.4 | 2.34× faster |
| bitwise or | 1,024 elements | 683.2 | 291.3 | 2.35× faster |
| reshape | 1,024 elements | 643.9 | 274.2 | 2.35× faster |
| exp | 3 elements | 428.4 | 182.4 | 2.35× faster |
| Output reuse: less equal | 512 × 3, float64 | 839.9 | 357.3 | 2.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,940.5 | 1,667.5 | 2.36× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 422.0 | 178.5 | 2.36× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,033.3 | 436.6 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,083.0 | 1,725.0 | 2.37× faster |
| fmin.different | 1,024 elements | 762.4 | 322.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,151.5 | 8,085.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,386.5 | 585.0 | 2.37× faster |
| cos | 3 elements | 342.4 | 144.4 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,535.0 | 1,490.5 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,272.5 | 535.5 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,793.0 | 2,017.0 | 2.38× faster |
| bincount | 3 elements | 351.6 | 147.9 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,591.5 | 669.0 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,021.0 | 428.5 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.5 | 442.5 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,799.5 | 2,013.5 | 2.38× faster |
| Output reuse: not equal | 512 × 3, float64 | 854.5 | 358.3 | 2.38× faster |
| sin | 3 elements | 342.0 | 143.4 | 2.38× faster |
| integer operator.equal | 1,024 elements, int64 | 633.8 | 265.7 | 2.39× faster |
| atleast 1d | 1,024 elements | 245.7 | 103.0 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,388.0 | 5,193.0 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.5 | 470.5 | 2.39× faster |
| atleast 1d | 3 elements | 246.1 | 102.8 | 2.39× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,164.5 | 1,737.5 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,880.5 | 1,619.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 818.0 | 341.0 | 2.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 665.7 | 277.4 | 2.40× faster |
| vstack | 1,024 elements | 2,332.8 | 972.0 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,337.0 | 557.0 | 2.40× faster |
| Output reuse: equal | 512 × 3, float64 | 856.9 | 356.5 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,950.5 | 7,456.0 | 2.41× faster |
| atleast 2d | 3 elements | 465.3 | 192.8 | 2.41× faster |
| shape | 3 elements | 204.2 | 84.6 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,698.0 | 10,226.5 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 412.1 | 170.6 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 411.5 | 170.3 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,428.0 | 7,621.0 | 2.42× faster |
| logical and | 3 elements | 382.5 | 158.0 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,302.0 | 537.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,792.5 | 10,219.5 | 2.43× faster |
| atleast 2d | 1,024 elements | 467.1 | 192.4 | 2.43× faster |
| integer not equal | 3 elements, int64 | 364.5 | 150.1 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,336.0 | 7,956.5 | 2.43× faster |
| shape | 1,024 elements | 203.2 | 83.6 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,222.0 | 502.5 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,912.0 | 2,018.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,318.0 | 7,518.5 | 2.44× faster |
| integer equal | 3 elements, int64 | 365.3 | 149.9 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,161.0 | 1,295.0 | 2.44× faster |
| arccos | 3 elements | 338.2 | 138.5 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 460.9 | 188.7 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,917.5 | 10,606.5 | 2.44× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,404.0 | 983.8 | 2.44× faster |
| integer less equal | 3 elements, int64 | 366.5 | 149.9 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 829.0 | 339.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,312.5 | 10,737.0 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,069.0 | 436.0 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,230.0 | 501.5 | 2.45× faster |
| isscalar | 3 elements | 680.3 | 276.6 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,235.5 | 9,841.5 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 882.5 | 358.0 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.5 | 345.0 | 2.47× faster |
| integer greater equal | 3 elements, int64 | 367.1 | 148.9 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,241.5 | 503.0 | 2.47× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 448.0 | 181.5 | 2.47× faster |
| integer greater | 3 elements, int64 | 366.7 | 148.5 | 2.47× faster |
| divmod | 3 elements | 945.4 | 382.8 | 2.47× faster |
| isscalar | 1,024 elements | 682.9 | 276.4 | 2.47× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 938.7 | 379.6 | 2.47× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,308.0 | 933.1 | 2.47× faster |
| power | 3 elements | 410.5 | 165.8 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.5 | 435.5 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,950.0 | 1,997.5 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,872.0 | 1,562.0 | 2.48× faster |
| invert | 3 elements | 330.8 | 133.3 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,045.0 | 421.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,534.0 | 10,284.5 | 2.48× faster |
| transpose | 1 × 3 | 371.9 | 149.7 | 2.48× faster |
| bitwise not | 3 elements | 331.0 | 133.2 | 2.48× faster |
| Output reuse: sqrt | 8 × 3, float64 | 379.0 | 152.5 | 2.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,852.9 | 745.5 | 2.49× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,906.0 | 6,799.5 | 2.49× faster |
| bitwise invert | 3 elements | 331.0 | 133.1 | 2.49× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,898.0 | 6,794.5 | 2.49× faster |
| transpose | 16 × 64 | 370.5 | 148.9 | 2.49× faster |
| Output reuse: ceil | 8 × 3, float64 | 390.3 | 156.8 | 2.49× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,057.0 | 424.5 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,823.0 | 1,534.5 | 2.49× faster |
| pow | 3 elements | 411.3 | 165.0 | 2.49× faster |
| add | 1,024 elements | 786.0 | 314.9 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,273.5 | 510.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,632.0 | 1,454.5 | 2.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,125.9 | 851.3 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,240.5 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,332.5 | 533.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,374.5 | 7,743.0 | 2.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,688.0 | 674.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.5 | 359.5 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 813.2 | 324.6 | 2.51× faster |
| nonzero | 3 elements | 528.3 | 210.8 | 2.51× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,020.5 | 407.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,945.0 | 774.0 | 2.51× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.5 | 424.0 | 2.51× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 756.6 | 301.0 | 2.51× faster |
| less equal | 3 elements | 378.4 | 150.5 | 2.51× faster |
| not equal | 3 elements | 377.4 | 150.1 | 2.51× faster |
| Output reuse: rint | 8 × 3, float64 | 391.1 | 155.5 | 2.52× faster |
| integer less | 3 elements, int64 | 374.0 | 148.7 | 2.52× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,370.0 | 544.0 | 2.52× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,308.5 | 519.5 | 2.52× faster |
| logical and | 1,024 elements | 1,599.4 | 634.7 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,556.0 | 7,758.0 | 2.52× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,062.5 | 421.5 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 421.1 | 167.0 | 2.52× faster |
| copy | 1,024 elements | 680.1 | 269.6 | 2.52× faster |
| Output reuse: floor | 8 × 3, float64 | 394.3 | 156.3 | 2.52× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,321.0 | 523.5 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.0 | 429.0 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,298.0 | 514.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,270.5 | 1,690.5 | 2.53× faster |
| less | 3 elements | 378.7 | 149.8 | 2.53× faster |
| equal | 3 elements | 379.7 | 149.8 | 2.53× faster |
| greater equal | 3 elements | 378.7 | 149.4 | 2.53× faster |
| diagonal | 1 × 3 | 604.7 | 238.5 | 2.54× faster |
| isnan | 1,024 elements | 609.7 | 240.3 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,053.0 | 415.0 | 2.54× faster |
| rint | 3 elements | 403.1 | 158.8 | 2.54× faster |
| result type | 1,024 elements | 183.3 | 72.2 | 2.54× faster |
| integer minimum | 3 elements, int64 | 371.2 | 146.2 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,487.5 | 7,674.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,272.0 | 2,075.0 | 2.54× faster |
| flip | 1,024 elements | 410.5 | 161.4 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,880.5 | 1,524.5 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,999.0 | 10,212.5 | 2.55× faster |
| result type | 3 elements | 183.2 | 71.9 | 2.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.2 | 149.1 | 2.55× faster |
| operator.right shift | 3 elements | 412.1 | 161.4 | 2.55× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,359.0 | 532.0 | 2.55× faster |
| minimum | 1,024 elements | 687.2 | 269.0 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.0 | 509.5 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,214.0 | 475.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,163.5 | 7,103.5 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,374.0 | 2,101.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,152.5 | 1,232.0 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,272.5 | 2,060.0 | 2.56× faster |
| Output reuse: invert | 8 × 3, int64 | 377.1 | 147.3 | 2.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,491.9 | 582.5 | 2.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,898.6 | 3,473.5 | 2.56× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 763.7 | 298.1 | 2.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,676.0 | 6,507.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,483.0 | 7,204.0 | 2.57× faster |
| arctan | 1,024 elements | 6,352.8 | 2,475.2 | 2.57× faster |
| interp.unordered | 3 elements | 791.6 | 308.4 | 2.57× faster |
| where(condition): 2d | 8 × 2 | 680.5 | 265.1 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,305.5 | 508.5 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,344.5 | 6,753.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,908.5 | 1,521.5 | 2.57× faster |
| log1p | 1,024 elements | 8,437.1 | 3,283.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,419.0 | 2,108.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,068.5 | 9,748.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,231.5 | 1,256.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,867.0 | 4,999.5 | 2.57× faster |
| square | 1,024 elements | 699.4 | 271.6 | 2.58× faster |
| integer negative | 3 elements, int64 | 347.8 | 135.0 | 2.58× faster |
| arcsin | 1,024 elements | 6,312.6 | 2,450.1 | 2.58× faster |
| reshape | 3 elements | 648.6 | 251.7 | 2.58× faster |
| maximum | 1,024 elements | 696.3 | 269.9 | 2.58× faster |
| greater | 3 elements | 395.5 | 153.3 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,785.0 | 7,667.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,339.0 | 518.5 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,036.0 | 1,950.0 | 2.58× faster |
| operator.floordiv | 3 elements | 437.6 | 169.4 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 413.9 | 160.2 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,614.0 | 7,204.5 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,347.5 | 2,069.5 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,065.0 | 7,373.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,739.5 | 7,240.0 | 2.59× faster |
| Arguments: tobytes order | 8 × 3, float64 | 396.0 | 152.7 | 2.59× faster |
| unravel index | 3 elements | 811.0 | 312.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,939.5 | 747.0 | 2.60× faster |
| minimum | 3 elements | 399.1 | 153.7 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,288.0 | 496.0 | 2.60× faster |
| matmul | 1,024 elements | 863.5 | 332.4 | 2.60× faster |
| copysign | 1,024 elements | 1,317.6 | 507.1 | 2.60× faster |
| integer maximum | 3 elements, int64 | 377.2 | 145.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,588.5 | 6,759.5 | 2.60× faster |
| maximum | 3 elements | 382.0 | 146.6 | 2.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,233.5 | 8,147.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,978.5 | 7,277.0 | 2.61× faster |
| Output reuse: positive | 8 × 3, float64 | 389.4 | 149.3 | 2.61× faster |
| logical xor | 1,024 elements | 1,594.8 | 611.4 | 2.61× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,753.4 | 1,055.5 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,048.0 | 6,918.5 | 2.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,911.0 | 1,880.0 | 2.61× faster |
| operator.xor | 1,024 elements | 717.9 | 274.8 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,057.5 | 404.5 | 2.61× faster |
| frombuffer.offset | 3 elements | 480.9 | 183.8 | 2.62× faster |
| integer abs | 3 elements, int64 | 335.1 | 128.0 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,192.5 | 455.5 | 2.62× faster |
| integer absolute | 3 elements, int64 | 334.9 | 127.9 | 2.62× faster |
| flip | 3 elements | 411.2 | 156.9 | 2.62× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,880.9 | 1,480.8 | 2.62× faster |
| Output reuse: abs | 8 × 3, float64 | 396.3 | 151.1 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,283.0 | 1,251.0 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.5 | 475.0 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,391.0 | 529.5 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,039.5 | 6,485.5 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,388.5 | 2,047.5 | 2.63× faster |
| in-place right shift | 1,024 elements | 1,354.5 | 514.5 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,763.0 | 1,429.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,064.0 | 1,543.0 | 2.63× faster |
| frombuffer.offset | 1,024 elements | 485.0 | 184.1 | 2.63× faster |
| random.randint | 1,024 elements | 11,450.5 | 4,345.5 | 2.64× faster |
| interp | 3 elements | 795.5 | 301.0 | 2.64× faster |
| unique: return counts | 512 elements | 12,631.2 | 4,778.5 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,708.0 | 1,402.0 | 2.64× faster |
| signbit | 3 elements | 415.9 | 157.1 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,358.5 | 1,267.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,272.0 | 1,234.0 | 2.65× faster |
| isnan | 3 elements | 427.2 | 161.0 | 2.65× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,013.0 | 758.5 | 2.65× faster |
| tan | 3 elements | 388.6 | 146.4 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.0 | 490.5 | 2.66× faster |
| left shift | 1,024 elements | 664.3 | 249.8 | 2.66× faster |
| Output reuse: sign | 512 × 3, float64 | 1,720.2 | 646.1 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 889.5 | 334.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 410.0 | 2.66× faster |
| operator.left shift | 3 elements | 418.0 | 156.8 | 2.67× faster |
| integer positive | 3 elements, int64 | 332.3 | 124.6 | 2.67× faster |
| diagonal | 32 × 32 | 635.8 | 238.3 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,297.5 | 9,477.0 | 2.67× faster |
| right shift | 1,024 elements | 748.3 | 280.3 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,327.0 | 497.0 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,809.0 | 7,044.5 | 2.67× faster |
| copysign | 3 elements | 449.9 | 168.4 | 2.67× faster |
| integer true divide | 3 elements, int64 | 805.5 | 301.3 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,949.5 | 9,322.0 | 2.68× faster |
| integer divide | 3 elements, int64 | 806.9 | 301.3 | 2.68× faster |
| trunc | 3 elements | 420.9 | 156.9 | 2.68× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,312.0 | 489.0 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,253.0 | 467.0 | 2.68× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.8 | 148.6 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,477.0 | 1,668.0 | 2.68× faster |
| divide | 3 elements | 357.0 | 132.9 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 903.0 | 336.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,818.5 | 1,420.5 | 2.69× faster |
| Output reuse: isnan | 8 × 3, float64 | 403.8 | 150.2 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,252.1 | 3,440.8 | 2.69× faster |
| true divide | 3 elements | 357.2 | 132.6 | 2.69× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,070.0 | 7,079.0 | 2.69× faster |
| positive | 3 elements | 335.7 | 124.6 | 2.69× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,182.5 | 438.5 | 2.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,956.5 | 725.0 | 2.70× faster |
| operator.xor | 3 elements | 415.6 | 154.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,843.5 | 2,899.5 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 435.9 | 161.1 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 409.0 | 2.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,659.5 | 1,720.5 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,063.0 | 392.5 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,571.5 | 1,687.5 | 2.71× faster |
| sign | 3 elements | 363.0 | 133.9 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,068.5 | 394.0 | 2.71× faster |
| Output reuse: negative | 8 × 3, float64 | 407.4 | 150.2 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 665.5 | 245.0 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 678.0 | 249.5 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,623.0 | 6,845.5 | 2.72× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,038.8 | 748.2 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,531.0 | 1,662.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,280.5 | 1,203.0 | 2.73× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,804.9 | 3,961.1 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,446.5 | 8,955.0 | 2.73× faster |
| squeeze | 1 × 3 | 287.2 | 105.1 | 2.73× faster |
| where(condition): 2d | 512 × 2 | 5,473.4 | 2,001.6 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,322.5 | 483.5 | 2.74× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.5 | 438.5 | 2.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,229.0 | 1,180.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,766.0 | 8,317.5 | 2.74× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,224.0 | 447.0 | 2.74× faster |
| Output reuse: isfinite | 8 × 3, float64 | 406.3 | 148.3 | 2.74× faster |
| isinf | 3 elements | 428.1 | 156.2 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,436.5 | 8,914.5 | 2.74× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.8 | 146.2 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,214.0 | 442.5 | 2.74× faster |
| sqrt | 3 elements | 327.9 | 119.5 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,497.5 | 1,638.5 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 706.0 | 257.0 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,850.5 | 4,675.9 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 388.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,499.0 | 2,363.0 | 2.75× faster |
| isfinite | 3 elements | 423.4 | 153.8 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,490.5 | 1,631.0 | 2.75× faster |
| 3D vector absolute value | pre-existing rows | 344.3 | 125.0 | 2.75× faster |
| integer operator.bitwise and | 3 elements, int64 | 419.6 | 152.2 | 2.76× faster |
| integer operator.equal | 3 elements, int64 | 395.1 | 143.3 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,141.5 | 8,390.0 | 2.76× faster |
| count nonzero | 3 elements | 272.3 | 98.7 | 2.76× faster |
| integer operator.bitwise or | 3 elements, int64 | 418.8 | 151.8 | 2.76× faster |
| argwhere | 1,024 elements | 5,178.5 | 1,875.6 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 722.5 | 261.5 | 2.76× faster |
| integer operator.less equal | 3 elements, int64 | 394.6 | 142.8 | 2.76× faster |
| column stack | 3 elements | 1,587.7 | 574.4 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,431.5 | 2,325.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,316.5 | 1,560.0 | 2.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,818.5 | 1,380.0 | 2.77× faster |
| argmin | 1,024 elements | 1,136.7 | 410.7 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,423.5 | 2,320.5 | 2.77× faster |
| integer operator.not equal | 3 elements, int64 | 394.5 | 142.5 | 2.77× faster |
| dot | 1,024 elements | 646.3 | 233.2 | 2.77× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,250.5 | 451.0 | 2.77× faster |
| integer operator.greater | 3 elements, int64 | 395.4 | 142.4 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,315.5 | 473.5 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,234.5 | 2,962.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,381.5 | 496.5 | 2.78× faster |
| Output reuse: hypot | 8 × 3, float64 | 842.6 | 302.8 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 389.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,262.5 | 1,531.0 | 2.78× faster |
| sort | 3 elements, non-monotonic | 786.6 | 282.3 | 2.79× faster |
| arccos | 1,024 elements | 6,361.8 | 2,281.8 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 395.8 | 141.9 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,271.5 | 1,531.0 | 2.79× faster |
| Arguments: index range | 512 × 3, float64 | 26,860.1 | 9,622.6 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,161.5 | 416.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,679.0 | 1,317.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,565.5 | 1,992.0 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,251.0 | 1,521.0 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,341.5 | 479.5 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,160.5 | 414.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,522.0 | 2,328.0 | 2.80× faster |
| logical not | 3 elements | 336.6 | 120.0 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,487.0 | 1,241.5 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,382.0 | 7,964.5 | 2.81× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 423.8 | 150.8 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,408.0 | 8,322.0 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,355.5 | 1,548.0 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,425.5 | 506.5 | 2.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,023.5 | 6,754.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 1,567.5 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,343.5 | 1,540.0 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,283.5 | 455.0 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,590.0 | 1,981.5 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,215.0 | 430.5 | 2.82× faster |
| fliplr | 3 elements | 344.2 | 121.9 | 2.82× faster |
| fliplr | 1,024 elements | 343.7 | 121.7 | 2.82× faster |
| negative | 3 elements | 344.2 | 121.8 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 690.0 | 244.0 | 2.83× faster |
| integer operator.less | 3 elements, int64 | 402.3 | 142.2 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,391.5 | 1,551.5 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,504.0 | 1,237.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,295.0 | 457.0 | 2.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,481.0 | 522.5 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,226.0 | 432.5 | 2.83× faster |
| in-place left shift | 1,024 elements | 1,226.5 | 432.5 | 2.84× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,462.0 | 515.3 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,209.5 | 1,482.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,011.0 | 8,441.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,239.5 | 435.5 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 1,544.5 | 2.85× faster |
| arange | 1,024 elements | 672.0 | 236.1 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,601.5 | 1,264.0 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,945.0 | 1,033.0 | 2.85× faster |
| ptp | 1,024 elements | 2,432.7 | 853.1 | 2.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,509.0 | 1,229.5 | 2.85× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,415.5 | 495.5 | 2.86× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 703.5 | 246.0 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 424.0 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.5 | 1,275.0 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,248.5 | 436.0 | 2.86× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 725.0 | 253.0 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,378.5 | 481.0 | 2.87× faster |
| inner | 1,024 elements | 837.3 | 292.0 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,274.0 | 444.0 | 2.87× faster |
| 2D vector absolute value | pre-existing rows | 343.0 | 119.5 | 2.87× faster |
| mod | 3 elements | 390.1 | 135.9 | 2.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,274.5 | 444.0 | 2.87× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,197.3 | 417.1 | 2.87× faster |
| diag | 32 elements | 1,289.5 | 448.7 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.5 | 452.5 | 2.87× faster |
| absolute | 3 elements | 344.1 | 119.7 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,603.0 | 1,601.0 | 2.88× faster |
| abs | 3 elements | 343.9 | 119.6 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,411.0 | 1,533.0 | 2.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,306.5 | 454.0 | 2.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,840.5 | 6,198.5 | 2.88× faster |
| arange | 3 elements | 377.7 | 131.2 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,348.0 | 1,510.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,355.5 | 470.5 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,058.0 | 1,061.0 | 2.88× faster |
| remainder | 3 elements | 390.7 | 135.5 | 2.88× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 736.0 | 255.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,387.5 | 480.5 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,592.5 | 1,244.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,057.9 | 366.1 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,760.0 | 1,299.5 | 2.89× faster |
| hypot | 1,024 elements | 9,166.4 | 3,164.9 | 2.90× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,886.7 | 651.1 | 2.90× faster |
| fmax | 3 elements | 481.7 | 166.1 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,202.5 | 414.5 | 2.90× faster |
| diag | 3 elements | 1,021.9 | 352.0 | 2.90× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 726.0 | 250.0 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.0 | 450.5 | 2.91× faster |
| floor divide | 3 elements | 402.2 | 138.3 | 2.91× faster |
| vstack | 3 elements | 1,771.8 | 608.9 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,048.5 | 7,915.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,387.0 | 1,161.5 | 2.92× faster |
| squared length | 1,024 elements | 664.7 | 227.9 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,011.5 | 1,717.5 | 2.92× faster |
| integer operator.invert | 3 elements, int64 | 369.5 | 126.6 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,536.5 | 1,896.5 | 2.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,751.0 | 6,080.5 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,585.0 | 1,569.0 | 2.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,537.5 | 5,316.0 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,254.5 | 429.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,268.0 | 433.5 | 2.93× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,761.8 | 3,336.9 | 2.93× faster |
| bitwise invert | 1,024 elements | 560.4 | 191.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,328.0 | 453.0 | 2.93× faster |
| fmin | 3 elements | 483.9 | 165.0 | 2.93× faster |
| Output reuse: clip | 8 × 3, float64 | 1,837.2 | 626.4 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,671.5 | 1,249.0 | 2.94× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,480.7 | 843.9 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,089.0 | 1,050.5 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.5 | 416.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,484.5 | 1,524.5 | 2.94× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,335.5 | 793.9 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,896.5 | 1,659.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,652.0 | 1,237.5 | 2.95× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 748.5 | 253.5 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,871.5 | 4,355.5 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,526.5 | 1,529.5 | 2.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,132.5 | 1,394.5 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,309.5 | 441.5 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,996.5 | 5,054.5 | 2.97× faster |
| invert | 1,024 elements | 565.6 | 190.5 | 2.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,398.0 | 470.5 | 2.97× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,407.5 | 2,155.5 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,776.5 | 1,270.0 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 760.0 | 255.5 | 2.97× faster |
| logical not | 1,024 elements | 1,064.0 | 356.3 | 2.99× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,715.0 | 1,243.5 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,273.5 | 426.0 | 2.99× faster |
| bitwise not | 1,024 elements | 574.1 | 191.8 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,723.0 | 575.5 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 731.0 | 244.0 | 3.00× faster |
| broadcast arrays | 3 elements | 1,056.2 | 352.4 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,456.5 | 485.5 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| sign | 1,024 elements | 1,208.8 | 402.3 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 715.5 | 238.0 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,937.0 | 976.0 | 3.01× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,884.0 | 1,622.5 | 3.01× faster |
| round.decimals | 3 elements | 2,617.5 | 868.9 | 3.01× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 761.5 | 252.5 | 3.02× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,392.0 | 4,434.4 | 3.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,320.5 | 437.0 | 3.02× faster |
| integer positive | 1,024 elements, int64 | 593.6 | 196.3 | 3.02× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,368.5 | 5,062.5 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,372.0 | 451.5 | 3.04× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,107.5 | 364.4 | 3.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,251.0 | 1,069.5 | 3.04× faster |
| broadcast arrays | 1,024 elements | 1,074.5 | 353.4 | 3.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,584.0 | 1,507.0 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,327.0 | 435.5 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,829.0 | 4,864.5 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,238.0 | 733.9 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,385.0 | 1,764.5 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,337.5 | 1,748.5 | 3.05× faster |
| flatnonzero | 3 elements | 904.3 | 296.1 | 3.05× faster |
| operator.matmul | 1,024 elements | 909.0 | 297.3 | 3.06× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,914.1 | 2,260.5 | 3.06× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,314.4 | 7,620.6 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,511.5 | 1,474.5 | 3.06× faster |
| eye | 2 × 2 | 1,008.8 | 329.6 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,283.0 | 419.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,053.0 | 1,323.5 | 3.06× faster |
| ix  | 1,024 elements | 1,897.7 | 619.2 | 3.06× faster |
| around.decimals | 3 elements | 2,641.9 | 859.4 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,534.5 | 1,474.5 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.0 | 423.5 | 3.08× faster |
| 2D vector negation | pre-existing rows | 399.6 | 129.7 | 3.08× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,114.7 | 1,659.5 | 3.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,883.1 | 4,822.9 | 3.09× faster |
| bool | scalar 3 | 258.7 | 83.8 | 3.09× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 736.5 | 238.5 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,836.5 | 1,242.0 | 3.09× faster |
| expm1 | 1,024 elements | 7,529.6 | 2,433.4 | 3.09× faster |
| vecdot | 1,024 elements | 835.1 | 269.6 | 3.10× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,644.0 | 1,174.0 | 3.10× faster |
| Arguments: unique equal nan | 512 elements | 11,347.3 | 3,655.2 | 3.10× faster |
| integer operator.absolute | 3 elements, int64 | 376.4 | 121.2 | 3.11× faster |
| Output reuse: radians | 512 × 3, float64 | 2,416.9 | 778.0 | 3.11× faster |
| bool | scalar 1,024 | 258.8 | 83.3 | 3.11× faster |
| in-place floor divide | 3 elements | 927.5 | 298.5 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,931.0 | 1,265.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,793.5 | 1,219.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,129.5 | 1,327.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,030.5 | 1,293.0 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,985.5 | 1,276.5 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,280.6 | 730.2 | 3.12× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,152.5 | 369.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,405.5 | 1,730.0 | 3.12× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,515.6 | 804.9 | 3.13× faster |
| linspace: dtype=bool | 512 samples | 6,222.5 | 1,988.7 | 3.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,605.5 | 6,897.0 | 3.13× faster |
| distance | 1,024 elements | 2,406.3 | 767.3 | 3.14× faster |
| stack | 1,024 elements | 2,831.0 | 902.0 | 3.14× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,176.5 | 374.5 | 3.14× faster |
| integer operator.negative | 3 elements, int64 | 401.4 | 127.7 | 3.14× faster |
| random.rand | 3 elements | 553.1 | 175.8 | 3.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,915.4 | 608.8 | 3.15× faster |
| integer operator.positive | 3 elements, int64 | 370.9 | 117.7 | 3.15× faster |
| in-place power | 3 elements | 447.5 | 142.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,218.0 | 5,767.5 | 3.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,473.0 | 6,794.5 | 3.16× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,471.3 | 2,993.6 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,371.5 | 433.0 | 3.17× faster |
| Array method: prod | 3 elements | 663.1 | 209.3 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,207.5 | 5,739.0 | 3.17× faster |
| operator.right shift | 1,024 elements | 881.2 | 277.6 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,875.0 | 1,535.5 | 3.17× faster |
| Array protocol: contains | 1,024 int64 elements | 1,818.4 | 572.7 | 3.18× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 754.5 | 237.5 | 3.18× faster |
| integer operator.invert | 1,024 elements, int64 | 621.9 | 195.7 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,979.0 | 1,252.0 | 3.18× faster |
| ix  | 3 elements | 1,884.1 | 592.8 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,236.0 | 1,332.0 | 3.18× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,149.3 | 361.2 | 3.18× faster |
| linspace: dtype=float64 | 512 samples | 5,613.9 | 1,761.4 | 3.19× faster |
| around.decimals | 1,024 elements | 4,022.3 | 1,260.3 | 3.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,341.5 | 420.0 | 3.19× faster |
| operator.left shift | 1,024 elements | 761.5 | 238.2 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,098.0 | 1,281.5 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,989.5 | 1,246.5 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,946.5 | 1,233.0 | 3.20× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,332.1 | 415.9 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,029.5 | 1,569.5 | 3.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,898.0 | 1,216.0 | 3.21× faster |
| array equal | 1,024 elements | 1,804.6 | 562.5 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,375.0 | 428.5 | 3.21× faster |
| 2D vector unary plus | pre-existing rows | 378.7 | 117.9 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,020.5 | 1,250.5 | 3.22× faster |
| array equiv | 1,024 elements | 2,128.4 | 661.9 | 3.22× faster |
| 3D vector unary plus | pre-existing rows | 380.3 | 118.2 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,661.5 | 1,136.5 | 3.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,343.5 | 417.0 | 3.22× faster |
| Array method: sum | 1,024 elements | 792.3 | 245.8 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,916.0 | 1,214.0 | 3.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,780.5 | 1,171.0 | 3.23× faster |
| radians | 1,024 elements | 1,734.9 | 537.3 | 3.23× faster |
| deg2rad | 1,024 elements | 1,737.2 | 536.9 | 3.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,217.5 | 993.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,874.5 | 1,195.5 | 3.24× faster |
| trace | 32 × 32 | 1,002.1 | 309.0 | 3.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,495.1 | 461.0 | 3.24× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,270.5 | 391.5 | 3.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,923.5 | 1,517.0 | 3.25× faster |
| rad2deg | 1,024 elements | 1,738.7 | 535.3 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,363.0 | 419.5 | 3.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 689.0 | 212.0 | 3.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,705.0 | 1,139.5 | 3.25× faster |
| Arguments: take wrap | 8 × 3, float64 | 989.5 | 303.8 | 3.26× faster |
| round.decimals | 1,024 elements | 4,075.1 | 1,249.1 | 3.26× faster |
| degrees | 1,024 elements | 1,739.1 | 533.0 | 3.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 685.4 | 210.0 | 3.26× faster |
| Array method: min | 3 elements | 539.9 | 165.3 | 3.27× faster |
| eye | 32 × 32 | 1,437.5 | 439.7 | 3.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,434.2 | 438.2 | 3.27× faster |
| linspace: dtype=int64 | 512 samples | 7,070.9 | 2,153.9 | 3.28× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,498.0 | 456.0 | 3.29× faster |
| integer operator.true divide | 1,024 elements, int64 | 5,063.1 | 1,539.1 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,872.9 | 872.8 | 3.29× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,447.5 | 5,591.5 | 3.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,686.0 | 1,722.0 | 3.30× faster |
| full like | 1,024 elements | 1,137.3 | 344.4 | 3.30× faster |
| Array method: max | 3 elements | 538.9 | 163.0 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,931.0 | 1,189.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,995.0 | 1,208.0 | 3.31× faster |
| Arguments: searchsorted right | 512 elements | 994.3 | 300.5 | 3.31× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,513.4 | 456.2 | 3.32× faster |
| Arguments: index range | 8 × 3, float64 | 2,206.0 | 664.9 | 3.32× faster |
| array equiv | 3 elements | 1,572.8 | 473.3 | 3.32× faster |
| all | 1,024 elements | 2,098.1 | 631.3 | 3.32× faster |
| cumsum | 1,024 elements | 3,884.6 | 1,168.0 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,488.2 | 7,959.7 | 3.33× faster |
| Output reuse: fmax | 8 × 3, float64 | 685.7 | 206.0 | 3.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,940.3 | 582.5 | 3.33× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 680.2 | 204.2 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,047.6 | 914.9 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,333.5 | 400.0 | 3.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,916.0 | 872.2 | 3.34× faster |
| 3D vector negation | pre-existing rows | 400.1 | 119.6 | 3.35× faster |
| Array method: prod | 1,024 elements | 1,743.1 | 520.9 | 3.35× faster |
| log10 | 1,024 elements | 9,490.5 | 2,834.4 | 3.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,725.5 | 1,410.5 | 3.35× faster |
| in-place power | 1,024 elements | 788.5 | 235.0 | 3.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,380.0 | 411.0 | 3.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,786.5 | 1,425.5 | 3.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 706.2 | 210.3 | 3.36× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,408.0 | 716.6 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,869.0 | 1,148.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,993.0 | 1,184.0 | 3.37× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,424.1 | 422.1 | 3.37× faster |
| Output reuse: argmax | 8 × 3, float64 | 899.8 | 266.4 | 3.38× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,441.1 | 426.3 | 3.38× faster |
| nanmin | 1,024 elements, finite/NaN | 3,050.0 | 901.1 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,806.0 | 1,419.5 | 3.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,232.5 | 954.5 | 3.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 898.2 | 264.9 | 3.39× faster |
| integer operator.positive | 1,024 elements, int64 | 650.0 | 191.6 | 3.39× faster |
| take | 3 elements | 862.5 | 254.1 | 3.39× faster |
| full | 1,024 elements | 1,030.9 | 303.7 | 3.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,753.5 | 516.0 | 3.40× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,118.2 | 328.8 | 3.40× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,557.6 | 3,397.4 | 3.40× faster |
| Arguments: take clip | 8 × 3, float64 | 1,011.8 | 296.7 | 3.41× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,472.6 | 431.2 | 3.42× faster |
| nanmax | 1,024 elements, finite/NaN | 3,047.1 | 892.2 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,064.0 | 1,775.5 | 3.42× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,315.0 | 385.0 | 3.42× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,852.3 | 541.6 | 3.42× faster |
| int64 | scalar 3 | 292.3 | 85.4 | 3.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,674.0 | 1,364.5 | 3.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,543.0 | 1,325.5 | 3.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,575.5 | 1,334.5 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,082.5 | 1,770.5 | 3.44× faster |
| Output reuse: stack | 8 × 3, float64 | 2,261.9 | 657.7 | 3.44× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,659.2 | 3,971.5 | 3.44× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 397.6 | 115.4 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,617.0 | 1,337.0 | 3.45× faster |
| isneginf | 1,024 elements | 1,918.5 | 555.0 | 3.46× faster |
| moveaxis | 16 × 64 | 2,176.2 | 629.3 | 3.46× faster |
| take | 1,024 elements | 2,253.7 | 651.5 | 3.46× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,487.0 | 718.9 | 3.46× faster |
| moveaxis | 1 × 3 | 2,180.2 | 630.2 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,815.5 | 1,391.5 | 3.46× faster |
| trace | 1 × 3 | 1,001.0 | 288.9 | 3.46× faster |
| int64 | scalar 1,024 | 292.4 | 84.2 | 3.47× faster |
| cross | 1,024 × 3 | 22,641.4 | 6,506.7 | 3.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,883.0 | 1,402.5 | 3.48× faster |
| Array method: any | 3 elements | 1,149.2 | 329.6 | 3.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,502.0 | 1,290.5 | 3.49× faster |
| fmin.different | 3 elements | 441.9 | 126.5 | 3.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,687.0 | 1,341.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,468.5 | 1,849.0 | 3.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,491.0 | 6,142.5 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,497.0 | 3,566.5 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,990.0 | 1,423.0 | 3.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,482.0 | 1,276.5 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,034.0 | 5,989.0 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,657.5 | 5,596.0 | 3.51× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,069.0 | 5,427.5 | 3.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,939.0 | 1,403.5 | 3.52× faster |
| hstack | 1,024 elements | 1,884.6 | 534.4 | 3.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,644.5 | 5,569.5 | 3.53× faster |
| array equal | 3 elements | 1,341.4 | 380.2 | 3.53× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,232.9 | 916.2 | 3.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,984.0 | 1,409.0 | 3.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,599.0 | 1,015.5 | 3.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,010.5 | 5,643.0 | 3.55× faster |
| Output reuse: copysign | 8 × 3, float64 | 662.1 | 186.7 | 3.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,608.5 | 1,581.0 | 3.55× faster |
| Output reuse: round | 512 × 3, float64 | 1,421.4 | 399.8 | 3.56× faster |
| rollaxis | 16 × 64 | 619.7 | 174.2 | 3.56× faster |
| rollaxis | 1 × 3 | 618.8 | 173.7 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,721.5 | 3,289.5 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,519.5 | 1,267.0 | 3.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,943.5 | 6,149.0 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,964.5 | 1,390.5 | 3.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,597.0 | 1,567.5 | 3.57× faster |
| Output reuse: cos | 512 × 3, float64 | 10,674.1 | 2,987.2 | 3.57× faster |
| linspace: retstep=True | 512 samples | 5,344.4 | 1,494.3 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.0 | 1,269.0 | 3.58× faster |
| sin out | 512 elements | 4,034.6 | 1,124.0 | 3.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,892.5 | 1,362.0 | 3.59× faster |
| intp | scalar 1,024 | 290.3 | 80.7 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,755.5 | 7,712.5 | 3.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,924.0 | 1,365.0 | 3.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,576.0 | 1,544.5 | 3.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,488.0 | 1,242.5 | 3.61× faster |
| stack | 3 elements | 1,872.0 | 517.6 | 3.62× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,472.9 | 407.0 | 3.62× faster |
| Output reuse: minimum | 8 × 3, float64 | 681.1 | 188.1 | 3.62× faster |
| Output reuse: positive | 512 × 3, float64 | 1,019.2 | 281.2 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,577.0 | 3,469.5 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,950.5 | 1,364.5 | 3.63× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,254.2 | 895.7 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,954.5 | 3,562.5 | 3.64× faster |
| logical or | 1,024 elements | 1,614.4 | 443.8 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,596.0 | 1,537.0 | 3.64× faster |
| amin | 1,024 elements | 1,429.3 | 392.2 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,551.5 | 1,248.0 | 3.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,557.5 | 1,247.0 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 10,288.6 | 2,815.1 | 3.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,764.8 | 1,029.9 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,683.5 | 3,194.0 | 3.66× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,278.5 | 349.5 | 3.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,593.5 | 1,254.5 | 3.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,440.5 | 1,757.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,569.5 | 1,518.0 | 3.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,209.5 | 329.0 | 3.68× faster |
| Output reuse: maximum | 8 × 3, float64 | 688.3 | 187.0 | 3.68× faster |
| linspace: endpoint=False | 512 samples | 4,651.7 | 1,262.1 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,926.5 | 3,234.0 | 3.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,790.5 | 5,357.0 | 3.69× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,924.1 | 519.6 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,877.5 | 3,474.5 | 3.71× faster |
| Output reuse: sin | 512 × 3, float64 | 10,302.7 | 2,779.0 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,611.5 | 1,240.5 | 3.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,706.0 | 5,830.5 | 3.72× faster |
| outer | 1,024 elements | 11,534.0 | 3,096.5 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,038.5 | 3,230.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,702.0 | 1,261.5 | 3.73× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,192.4 | 319.9 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,829.5 | 1,294.0 | 3.73× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,073.5 | 287.5 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,560.5 | 1,221.0 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,188.2 | 317.7 | 3.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,557.0 | 1,216.5 | 3.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,711.5 | 989.1 | 3.75× faster |
| cos | 1,024 elements | 7,655.6 | 2,038.9 | 3.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,410.5 | 374.5 | 3.77× faster |
| linalg.norm | 1,024 elements | 1,197.9 | 317.3 | 3.78× faster |
| diff | 3 elements | 1,945.2 | 513.8 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,615.0 | 1,218.5 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,965.0 | 3,154.0 | 3.79× faster |
| Array protocol: iter | 1,024 int64 elements | 29,676.3 | 7,817.5 | 3.80× faster |
| isposinf | 1,024 elements | 2,353.8 | 618.9 | 3.80× faster |
| fromiter | 1,024 elements | 19,698.9 | 5,179.3 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 819.9 | 215.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,874.5 | 3,115.0 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,009.5 | 1,051.5 | 3.81× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,902.0 | 1,023.0 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,906.0 | 1,024.0 | 3.81× faster |
| 2D vector addition | indexed row, tuple as left operand | 826.6 | 216.6 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,112.5 | 3,173.0 | 3.82× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 600.5 | 157.2 | 3.82× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,250.4 | 589.1 | 3.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,974.4 | 515.5 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,953.5 | 1,293.0 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,875.0 | 3,095.0 | 3.84× faster |
| 2D vector addition | indexed row, tuple as right operand | 850.4 | 221.3 | 3.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,033.5 | 1,049.5 | 3.84× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,286.0 | 334.5 | 3.84× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,723.7 | 965.5 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,217.0 | 3,158.5 | 3.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,115.0 | 3,129.5 | 3.87× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,067.5 | 275.5 | 3.87× faster |
| 3D vector addition | indexed row, tuple as right operand | 863.9 | 222.7 | 3.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 657.1 | 169.2 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,430.0 | 1,395.5 | 3.89× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,657.7 | 426.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,239.0 | 2,888.0 | 3.89× faster |
| Output reuse: less | 8 × 3, float64 | 658.6 | 169.2 | 3.89× faster |
| Output reuse: not equal | 8 × 3, float64 | 666.2 | 170.9 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,305.0 | 2,899.0 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 843.9 | 216.1 | 3.91× faster |
| Output reuse: equal | 8 × 3, float64 | 658.1 | 168.4 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,104.5 | 2,837.0 | 3.91× faster |
| Output reuse: tan | 512 × 3, float64 | 11,438.0 | 2,921.5 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,153.5 | 2,846.5 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,492.5 | 2,928.5 | 3.92× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,495.0 | 380.5 | 3.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,647.6 | 419.2 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,731.5 | 3,490.5 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 854.5 | 217.2 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,246.5 | 570.5 | 3.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,252.0 | 571.5 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,466.5 | 1,385.5 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,121.1 | 283.9 | 3.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,510.0 | 1,647.5 | 3.95× faster |
| intp | scalar 3 | 322.2 | 81.3 | 3.96× faster |
| fabs | 1,024 elements | 1,852.2 | 467.1 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,719.5 | 3,456.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,854.0 | 2,734.0 | 3.97× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 825.4 | 207.3 | 3.98× faster |
| Output reuse: greater equal | 8 × 3, float64 | 663.1 | 166.2 | 3.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,606.5 | 3,407.5 | 3.99× faster |
| broadcast shapes | 3 elements | 1,106.5 | 276.5 | 4.00× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,496.0 | 373.7 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,363.5 | 340.5 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,409.0 | 601.5 | 4.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,659.0 | 1,410.0 | 4.01× faster |
| Arguments: searchsorted right | 8 elements | 965.8 | 240.6 | 4.01× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,641.5 | 1,653.5 | 4.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,039.0 | 1,253.5 | 4.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,040.0 | 1,252.5 | 4.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,040.0 | 1,251.0 | 4.03× faster |
| expand dims | 3 elements | 1,308.5 | 324.7 | 4.03× faster |
| Output reuse: greater | 8 × 3, float64 | 668.0 | 165.7 | 4.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,185.5 | 1,285.0 | 4.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,088.0 | 1,260.5 | 4.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,445.0 | 1,596.5 | 4.04× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,462.0 | 362.0 | 4.04× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.0 | 325.0 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 877.9 | 217.1 | 4.04× faster |
| full like | 3 elements | 854.7 | 211.2 | 4.05× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,365.0 | 337.0 | 4.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,177.9 | 290.8 | 4.05× faster |
| expand dims | 1,024 elements | 1,317.4 | 325.2 | 4.05× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,283.5 | 562.0 | 4.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,133.5 | 1,017.0 | 4.06× faster |
| identity | 2 × 2 | 1,436.2 | 353.1 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,490.5 | 612.0 | 4.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,654.5 | 1,389.5 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,511.0 | 617.0 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,324.5 | 571.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,167.0 | 1,269.0 | 4.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,894.5 | 3,405.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,290.0 | 1,295.5 | 4.08× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,169.6 | 286.4 | 4.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,052.5 | 257.5 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 855.7 | 209.2 | 4.09× faster |
| Output reuse: sum | 512 × 3, float64 | 8,920.2 | 2,179.5 | 4.09× faster |
| Array protocol: iter | 3 int64 elements | 572.2 | 139.7 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,347.5 | 573.0 | 4.10× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,379.2 | 1,312.7 | 4.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,284.5 | 313.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,370.5 | 577.5 | 4.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,386.5 | 581.0 | 4.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,453.5 | 597.0 | 4.11× faster |
| amax | 1,024 elements | 1,439.7 | 349.4 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,359.5 | 572.0 | 4.12× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,466.0 | 597.0 | 4.13× faster |
| ravel multi index | 3 elements | 1,064.4 | 257.5 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,032.0 | 3,149.5 | 4.14× faster |
| 3D vector addition | indexed row, tuple as left operand | 904.6 | 218.4 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,713.5 | 1,862.0 | 4.14× faster |
| meshgrid | two 32-element vectors | 11,558.6 | 2,789.3 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,335.5 | 563.5 | 4.14× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,885.0 | 936.5 | 4.15× faster |
| broadcast shapes | 1,024 elements | 1,145.5 | 276.0 | 4.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,858.0 | 688.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,430.0 | 584.0 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,389.5 | 574.0 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,024.5 | 246.0 | 4.16× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,459.0 | 589.5 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,337.5 | 320.5 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,506.0 | 600.5 | 4.17× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 764.5 | 183.0 | 4.18× faster |
| clip | 1,024 elements | 2,334.3 | 558.2 | 4.18× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,325.5 | 316.5 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,433.5 | 580.5 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,005.0 | 1,192.0 | 4.20× faster |
| ones | 1,024 elements | 1,093.0 | 260.0 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,307.5 | 3,165.5 | 4.20× faster |
| sin | 1,024 elements | 7,903.3 | 1,879.9 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,747.0 | 890.0 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,061.5 | 252.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,273.5 | 539.5 | 4.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,491.5 | 1,777.5 | 4.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,516.0 | 5,340.5 | 4.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,060.5 | 251.5 | 4.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,454.5 | 581.5 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,052.5 | 3,092.0 | 4.22× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,265.5 | 773.5 | 4.22× faster |
| in-place bitwise and | 1,024 elements | 1,200.0 | 284.0 | 4.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 911.1 | 215.4 | 4.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,723.5 | 5,131.5 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,301.0 | 307.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,572.5 | 607.0 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,372.5 | 323.5 | 4.24× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,372.5 | 323.5 | 4.24× faster |
| full | 3 elements | 717.5 | 169.1 | 4.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,968.0 | 5,177.0 | 4.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,044.0 | 246.0 | 4.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.0 | 1,069.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,287.5 | 1,242.5 | 4.26× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,432.5 | 336.5 | 4.26× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,392.5 | 326.5 | 4.26× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,074.5 | 251.5 | 4.27× faster |
| identity | 32 × 32 | 1,927.0 | 451.0 | 4.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,825.0 | 5,341.5 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,689.5 | 395.0 | 4.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,758.4 | 644.0 | 4.28× faster |
| tan | 1,024 elements | 8,343.1 | 1,947.7 | 4.28× faster |
| array | 1,024 elements | 30,310.8 | 7,064.6 | 4.29× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 933.0 | 217.3 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,144.5 | 3,061.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,629.0 | 611.0 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,408.5 | 558.5 | 4.31× faster |
| in-place bitwise xor | 1,024 elements | 1,200.5 | 278.0 | 4.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,417.5 | 4,955.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,396.0 | 554.0 | 4.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,785.4 | 643.7 | 4.33× faster |
| repeat | 3 elements | 838.4 | 193.3 | 4.34× faster |
| positive | 1,024 elements | 827.6 | 190.8 | 4.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,306.0 | 992.5 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 885.5 | 204.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 876.0 | 201.5 | 4.35× faster |
| broadcast to | 1,024 elements | 2,142.2 | 491.7 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,541.5 | 583.0 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,691.5 | 5,203.0 | 4.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,841.0 | 880.5 | 4.36× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,507.0 | 574.5 | 4.36× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,524.9 | 1,950.3 | 4.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,889.0 | 4,994.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,556.5 | 582.5 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,409.5 | 549.0 | 4.39× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,390.5 | 544.5 | 4.39× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 826.0 | 188.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,616.0 | 1,050.5 | 4.39× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,444.8 | 782.5 | 4.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,337.3 | 757.8 | 4.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,612.0 | 5,134.0 | 4.40× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,828.6 | 415.0 | 4.41× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 855.0 | 194.0 | 4.41× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,277.0 | 288.5 | 4.43× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,685.5 | 1,962.2 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,393.5 | 540.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,401.5 | 541.5 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,258.0 | 509.0 | 4.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,732.0 | 838.5 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,293.0 | 290.5 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,334.0 | 1,423.0 | 4.45× faster |
| Array method: any | 1,024 elements | 1,435.2 | 321.7 | 4.46× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,394.0 | 536.5 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,899.5 | 6,015.5 | 4.47× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,386.0 | 533.5 | 4.47× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,855.5 | 414.8 | 4.47× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,540.3 | 2,128.5 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,636.0 | 588.0 | 4.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,594.0 | 1,022.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,486.0 | 553.0 | 4.50× faster |
| interp | 1,024 elements | 7,292.8 | 1,620.5 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,434.5 | 540.0 | 4.51× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,343.5 | 963.0 | 4.51× faster |
| integer power | 1,024 elements, int64 | 2,369.7 | 524.2 | 4.52× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,486.5 | 550.0 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,109.5 | 245.0 | 4.53× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,568.5 | 1,228.8 | 4.53× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,660.7 | 2,129.6 | 4.54× faster |
| integer pow | 1,024 elements, int64 | 2,369.3 | 521.9 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,523.0 | 1,216.0 | 4.54× faster |
| Output reuse: right shift | 8 × 3, int64 | 754.7 | 166.1 | 4.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,495.5 | 549.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,511.5 | 552.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,835.0 | 1,282.0 | 4.55× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,292.0 | 503.0 | 4.56× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 941.0 | 206.5 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,462.0 | 6,025.5 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,384.5 | 1,181.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,645.5 | 580.0 | 4.56× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,149.0 | 2,661.7 | 4.56× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,413.2 | 528.7 | 4.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,779.0 | 825.5 | 4.58× faster |
| linalg.det | 32 × 32 | 9,642.7 | 2,106.2 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,281.5 | 279.5 | 4.58× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,586.5 | 564.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,613.0 | 569.5 | 4.59× faster |
| Output reuse: std | 512 × 3, float64 | 29,220.1 | 6,366.8 | 4.59× faster |
| determinant | 32 × 32 | 9,657.9 | 2,104.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,335.5 | 1,162.0 | 4.59× faster |
| ones like | 1,024 elements | 1,347.8 | 293.2 | 4.60× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,496.5 | 543.0 | 4.60× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,976.7 | 2,168.8 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,675.0 | 1,233.5 | 4.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,966.0 | 862.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,188.0 | 1,127.5 | 4.60× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 750.1 | 163.0 | 4.60× faster |
| matmul | 3 elements | 740.3 | 160.8 | 4.60× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 951.5 | 206.5 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,631.5 | 1,221.5 | 4.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,150.0 | 899.5 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,596.5 | 1,213.0 | 4.61× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 754.9 | 163.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,539.5 | 549.5 | 4.62× faster |
| round | 1,024 elements | 1,268.7 | 274.4 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,976.5 | 1,074.5 | 4.63× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 759.7 | 163.7 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,406.0 | 518.0 | 4.64× faster |
| 2D vector addition | existing row, tuple as right operand | 690.1 | 148.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,598.0 | 559.0 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,101.0 | 236.0 | 4.67× faster |
| where | 3 elements | 819.9 | 175.7 | 4.67× faster |
| vecdot | 3 elements | 721.7 | 154.6 | 4.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,080.0 | 1,730.0 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,976.5 | 1,277.0 | 4.68× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,023.0 | 218.5 | 4.68× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 162.0 | 4.69× faster |
| ravel multi index | 1,024 elements | 5,927.2 | 1,263.3 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,145.0 | 244.0 | 4.69× faster |
| broadcast to | 3 elements | 2,171.8 | 462.8 | 4.69× faster |
| Output reuse: var | 512 × 3, float64 | 28,127.7 | 5,986.5 | 4.70× faster |
| bincount | 1,024 elements | 1,275.0 | 271.3 | 4.70× faster |
| integer operator.power | 1,024 elements, int64 | 2,447.7 | 520.8 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,211.0 | 1,108.5 | 4.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 668.5 | 142.2 | 4.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,474.0 | 526.0 | 4.70× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,404.5 | 509.5 | 4.72× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,979.0 | 1,054.5 | 4.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,340.0 | 495.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,373.0 | 1,135.5 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,428.0 | 933.5 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,479.5 | 522.5 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,117.0 | 235.0 | 4.75× faster |
| count nonzero | 1,024 elements | 782.1 | 164.5 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,124.5 | 236.5 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,388.5 | 292.0 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,205.5 | 253.5 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,355.0 | 495.0 | 4.76× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,431.5 | 511.0 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,154.0 | 242.5 | 4.76× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,352.0 | 493.5 | 4.77× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,367.0 | 496.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 491.5 | 4.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,911.0 | 1,654.5 | 4.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,248.0 | 4,439.0 | 4.79× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,008.2 | 837.2 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,604.0 | 1,170.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,454.5 | 512.0 | 4.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,211.5 | 4,420.5 | 4.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,427.0 | 4,461.5 | 4.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,846.0 | 800.5 | 4.80× faster |
| unique: return index | 512 elements | 14,386.1 | 2,985.5 | 4.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,944.0 | 4,549.5 | 4.82× faster |
| in-place bitwise or | 1,024 elements | 1,205.5 | 249.5 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 722.8 | 149.4 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,473.0 | 511.0 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 693.4 | 143.2 | 4.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,023.3 | 1,450.2 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,485.5 | 512.5 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,137.5 | 234.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,602.5 | 536.0 | 4.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,180.5 | 4,568.0 | 4.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,437.2 | 707.7 | 4.86× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,830.0 | 6,139.2 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,527.5 | 520.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,162.0 | 444.5 | 4.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 691.5 | 142.1 | 4.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,971.5 | 4,515.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,590.0 | 532.0 | 4.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,485.8 | 715.9 | 4.87× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,849.1 | 6,126.1 | 4.87× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,066.0 | 218.5 | 4.88× faster |
| Arguments: std correction | 512 × 3, float64 | 29,768.6 | 6,096.4 | 4.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,769.5 | 4,457.0 | 4.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 701.9 | 143.7 | 4.88× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,773.8 | 567.4 | 4.89× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,034.7 | 825.2 | 4.89× faster |
| indices | 32 × 32 | 3,110.8 | 636.2 | 4.89× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,035.4 | 211.7 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,446.5 | 1,113.5 | 4.89× faster |
| around | 1,024 elements | 1,570.7 | 321.1 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,130.0 | 231.0 | 4.89× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,572.0 | 525.0 | 4.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 687.8 | 140.3 | 4.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,193.0 | 1,058.5 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,417.5 | 492.5 | 4.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,073.0 | 4,493.5 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,422.0 | 492.5 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,460.0 | 499.5 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,613.5 | 530.5 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,579.5 | 1,131.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,150.5 | 1,043.5 | 4.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,986.0 | 1,010.0 | 4.94× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,610.0 | 1,135.5 | 4.94× faster |
| Array method: sum | 3 elements | 513.3 | 103.7 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,490.5 | 1,109.0 | 4.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,794.0 | 967.5 | 4.96× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,051.9 | 414.1 | 4.96× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,589.5 | 521.5 | 4.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,169.3 | 2,650.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,314.5 | 1,069.0 | 4.97× faster |
| nonzero | 1,024 elements | 2,946.1 | 592.6 | 4.97× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 677.1 | 136.1 | 4.98× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 944.5 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,536.5 | 509.5 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.5 | 527.0 | 4.98× faster |
| Arguments: var correction | 512 × 3, float64 | 28,763.7 | 5,764.0 | 4.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,249.0 | 250.0 | 5.00× faster |
| meshgrid | two 3-element vectors | 10,409.5 | 2,083.1 | 5.00× faster |
| arctan2 | 1,024 elements | 16,664.8 | 3,333.8 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,397.5 | 479.0 | 5.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,956.6 | 5,784.5 | 5.01× faster |
| zeros like: dtype=bool | 8 elements | 1,020.2 | 203.7 | 5.01× faster |
| flatnonzero | 1,024 elements | 3,406.9 | 679.0 | 5.02× faster |
| interp.unordered | 1,024 elements | 61,692.1 | 12,295.0 | 5.02× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,474.0 | 493.0 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,487.0 | 495.5 | 5.02× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,341.0 | 267.0 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,144.0 | 227.5 | 5.03× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,489.3 | 1,486.9 | 5.04× faster |
| Array protocol: repr | 1,024 int64 elements | 30,056.8 | 5,962.8 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,351.0 | 1,061.5 | 5.04× faster |
| Array method: mean | 1,024 elements | 2,230.1 | 442.3 | 5.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,843.5 | 959.0 | 5.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,878.2 | 5,713.5 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 728.7 | 144.1 | 5.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,379.2 | 3,633.3 | 5.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,661.5 | 921.5 | 5.06× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,371.0 | 271.0 | 5.06× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,236.3 | 1,034.1 | 5.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 725.6 | 143.2 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,329.5 | 1,051.5 | 5.07× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,328.5 | 262.0 | 5.07× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,267.8 | 1,037.3 | 5.08× faster |
| repeat | 1,024 elements | 2,921.6 | 572.6 | 5.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,483.0 | 1,270.5 | 5.10× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,470.5 | 484.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,674.0 | 1,111.0 | 5.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,532.5 | 495.0 | 5.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,519.5 | 882.5 | 5.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 722.0 | 140.9 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,532.5 | 494.0 | 5.13× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,418.0 | 471.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,396.5 | 466.5 | 5.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,447.0 | 476.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,340.0 | 454.5 | 5.15× faster |
| 3D vector subtraction | existing row, tuple as left operand | 743.4 | 144.3 | 5.15× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,550.8 | 494.1 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,343.5 | 1,033.0 | 5.17× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 711.3 | 137.4 | 5.18× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,594.5 | 500.5 | 5.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,103.8 | 212.9 | 5.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,282.0 | 825.5 | 5.19× faster |
| Output reuse: mean | 512 × 3, float64 | 11,326.4 | 2,179.5 | 5.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,938.5 | 1,720.0 | 5.20× faster |
| prod | 1,024 elements | 2,378.0 | 456.8 | 5.21× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,374.5 | 453.0 | 5.24× faster |
| outer | 3 elements | 1,849.8 | 352.7 | 5.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,380.0 | 453.5 | 5.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,998.0 | 1,141.5 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,495.5 | 473.5 | 5.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,441.0 | 462.5 | 5.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,317.5 | 438.5 | 5.29× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,241.1 | 423.9 | 5.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,806.5 | 1,664.0 | 5.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,027.4 | 760.9 | 5.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,885.5 | 1,111.0 | 5.30× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,296.6 | 244.7 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,011.5 | 1,132.0 | 5.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,802.5 | 904.0 | 5.31× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,463.0 | 463.5 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,685.5 | 504.5 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,486.5 | 467.0 | 5.32× faster |
| array split | 1,024 elements | 5,982.7 | 1,120.4 | 5.34× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,401.0 | 262.0 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.5 | 467.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,914.5 | 1,103.5 | 5.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,799.5 | 894.0 | 5.37× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,255.0 | 7,671.0 | 5.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,350.0 | 251.0 | 5.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,506.5 | 465.5 | 5.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,026.5 | 933.5 | 5.38× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,698.6 | 500.8 | 5.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,211.5 | 410.0 | 5.39× faster |
| in-place left shift | 3 elements | 927.0 | 171.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,322.0 | 427.5 | 5.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,530.3 | 1,568.7 | 5.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,767.0 | 876.5 | 5.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,354.0 | 431.0 | 5.46× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,496.5 | 457.0 | 5.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,214.5 | 953.5 | 5.47× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,364.0 | 432.0 | 5.47× faster |
| split | 1,024 elements | 6,588.1 | 1,202.7 | 5.48× faster |
| sinh | 1,024 elements | 14,014.9 | 2,557.2 | 5.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,888.5 | 891.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,930.0 | 898.0 | 5.49× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,550.5 | 464.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,255.5 | 410.5 | 5.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,486.5 | 452.0 | 5.50× faster |
| integer operator.matmul | 3 elements, int64 | 777.2 | 140.9 | 5.52× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,384.0 | 432.0 | 5.52× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,315.5 | 418.5 | 5.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,825.5 | 1,233.5 | 5.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,446.0 | 442.0 | 5.53× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,330.5 | 420.5 | 5.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,842.0 | 1,234.5 | 5.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,402.0 | 794.0 | 5.54× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,403.5 | 253.0 | 5.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,343.0 | 422.0 | 5.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,749.0 | 854.5 | 5.56× faster |
| argsort | 3 elements, non-monotonic | 1,126.4 | 202.4 | 5.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,281.0 | 409.5 | 5.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 797.4 | 143.0 | 5.58× faster |
| zeros like: dtype=float | 8 elements | 1,044.9 | 187.3 | 5.58× faster |
| zeros like: dtype=bool | 512 elements | 1,118.2 | 200.4 | 5.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,831.0 | 864.0 | 5.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,824.0 | 7,290.5 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 1,042.2 | 186.0 | 5.60× faster |
| searchsorted | 3 elements | 925.8 | 165.1 | 5.61× faster |
| array split | 3 elements | 5,159.5 | 919.8 | 5.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,383.5 | 780.0 | 5.62× faster |
| Arguments: interp period | 8 elements | 9,256.5 | 1,634.0 | 5.66× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,519.6 | 971.8 | 5.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,932.5 | 1,220.5 | 5.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,950.3 | 869.9 | 5.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,371.5 | 415.0 | 5.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,489.5 | 435.5 | 5.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,348.0 | 759.5 | 5.72× faster |
| 2D vector dot product | pre-existing rows | 552.3 | 96.4 | 5.73× faster |
| inner | 3 elements | 695.6 | 121.4 | 5.73× faster |
| split | 3 elements | 5,798.2 | 1,011.9 | 5.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,250.0 | 915.0 | 5.74× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,353.0 | 410.0 | 5.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,241.5 | 389.5 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,708.5 | 817.0 | 5.76× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,335.0 | 405.0 | 5.77× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,344.0 | 405.5 | 5.78× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 920.4 | 159.1 | 5.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,396.5 | 1,105.5 | 5.79× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,969.0 | 685.0 | 5.79× faster |
| Output reuse: round | 8 × 3, float64 | 940.1 | 162.0 | 5.80× faster |
| zeros like: dtype=int | 512 elements | 1,287.4 | 220.5 | 5.84× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,063.5 | 3,605.8 | 5.84× faster |
| in-place bitwise xor | 3 elements | 854.0 | 146.0 | 5.85× faster |
| 3D vector addition | existing row, tuple as left operand | 842.9 | 143.8 | 5.86× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,408.4 | 1,600.2 | 5.88× faster |
| zeros like: dtype=float | 512 elements | 1,283.2 | 218.1 | 5.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,279.0 | 1,067.0 | 5.88× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,195.0 | 1,556.5 | 5.91× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,564.8 | 434.0 | 5.91× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,593.9 | 2,126.1 | 5.92× faster |
| in-place right shift | 3 elements | 868.0 | 146.5 | 5.92× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,818.2 | 1,993.8 | 5.93× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,354.0 | 397.0 | 5.93× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,259.6 | 548.7 | 5.94× faster |
| in-place bitwise or | 3 elements | 870.0 | 146.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,882.5 | 818.0 | 5.97× faster |
| argmin | 3 elements | 893.7 | 149.0 | 6.00× faster |
| argmax | 3 elements | 902.9 | 150.5 | 6.00× faster |
| 2D vector addition | existing row, tuple as left operand | 856.8 | 142.7 | 6.00× faster |
| interp.periodic | 3 elements | 9,161.4 | 1,522.9 | 6.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,741.5 | 786.5 | 6.03× faster |
| operator.matmul | 3 elements | 784.9 | 129.5 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,864.5 | 802.5 | 6.06× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,619.0 | 431.9 | 6.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,039.5 | 1,325.5 | 6.07× faster |
| sum | 1,024 elements | 1,561.4 | 255.9 | 6.10× faster |
| Array method: all | 3 elements | 1,069.8 | 174.6 | 6.13× faster |
| Output reuse: take | 512 × 3, float64 | 3,502.1 | 571.5 | 6.13× faster |
| in-place mod | 3 elements | 878.0 | 143.0 | 6.14× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,875.5 | 4,212.5 | 6.14× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,096.5 | 4,244.5 | 6.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,913.0 | 473.7 | 6.15× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,182.3 | 352.7 | 6.19× faster |
| 2D vector cross product | pre-existing rows | 447.6 | 72.2 | 6.20× faster |
| Array method: mean | 3 elements | 1,900.8 | 306.3 | 6.21× faster |
| ptp | 3 elements | 2,042.6 | 328.3 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,297.0 | 1,331.5 | 6.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,643.0 | 581.5 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,500.5 | 1,349.5 | 6.30× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,295.5 | 364.0 | 6.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,774.5 | 598.5 | 6.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,910.0 | 1,095.0 | 6.31× faster |
| in-place bitwise and | 3 elements | 917.0 | 145.0 | 6.32× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,686.6 | 741.0 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,328.5 | 1,316.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,214.5 | 1,297.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,657.5 | 1,365.5 | 6.34× faster |
| isclose | 1,024 elements | 17,811.8 | 2,808.7 | 6.34× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,412.0 | 379.5 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,201.5 | 1,287.0 | 6.37× faster |
| ones like | 3 elements | 1,038.5 | 162.1 | 6.41× faster |
| hstack | 3 elements | 1,219.3 | 189.7 | 6.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,757.0 | 584.0 | 6.43× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,755.1 | 271.7 | 6.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,592.7 | 10,461.0 | 6.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,475.0 | 382.5 | 6.47× faster |
| around | 3 elements | 1,123.1 | 173.5 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,580.0 | 1,324.0 | 6.48× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,472.0 | 1,923.9 | 6.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,875.0 | 1,053.5 | 6.53× faster |
| 3D vector dot product | pre-existing rows | 556.3 | 84.9 | 6.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,177.3 | 634.0 | 6.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,267.5 | 344.0 | 6.59× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,588.4 | 10,350.0 | 6.63× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,755.4 | 263.9 | 6.65× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,243.5 | 786.8 | 6.66× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,244.8 | 930.5 | 6.71× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,232.7 | 1,962.3 | 6.74× faster |
| round | 3 elements | 886.5 | 131.4 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,204.5 | 326.0 | 6.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,471.4 | 216.9 | 6.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,759.5 | 1,141.0 | 6.80× faster |
| Output reuse: all | 512 × 3, float64 | 8,454.9 | 1,236.3 | 6.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,768.0 | 1,134.5 | 6.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,754.5 | 402.0 | 6.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,412.0 | 350.5 | 6.88× faster |
| zeros like | 1,024 elements | 1,241.5 | 180.4 | 6.88× faster |
| tile | 1,024 elements | 2,827.7 | 410.4 | 6.89× faster |
| linspace | 1,024 elements | 5,205.2 | 755.0 | 6.89× faster |
| mod | 1,024 elements | 8,098.0 | 1,173.8 | 6.90× faster |
| remainder | 1,024 elements | 8,098.4 | 1,171.9 | 6.91× faster |
| indices | 2 × 2 | 2,174.4 | 313.8 | 6.93× faster |
| Output reuse: sum | 8 × 3, float64 | 1,874.8 | 270.1 | 6.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,584.5 | 363.5 | 7.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,242.5 | 314.5 | 7.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,673.0 | 2,472.5 | 7.15× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,339.5 | 327.0 | 7.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,457.8 | 203.6 | 7.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,774.5 | 386.0 | 7.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,234.0 | 310.5 | 7.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,508.5 | 347.0 | 7.23× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,278.2 | 590.3 | 7.25× faster |
| cumsum | 3 elements | 1,311.1 | 180.7 | 7.26× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,774.3 | 244.2 | 7.27× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,470.0 | 8,559.4 | 7.30× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,418.5 | 605.3 | 7.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,871.0 | 393.0 | 7.31× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,332.5 | 319.0 | 7.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,372.5 | 323.5 | 7.33× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,923.4 | 8,575.0 | 7.34× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,113.0 | 287.0 | 7.36× faster |
| ones | 3 elements | 798.1 | 108.3 | 7.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,290.5 | 310.0 | 7.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,410.5 | 1,543.0 | 7.40× faster |
| Output reuse: amin | 512 × 3, float64 | 18,896.5 | 2,552.7 | 7.40× faster |
| Output reuse: take | 8 × 3, float64 | 1,547.7 | 208.9 | 7.41× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,421.0 | 3,697.8 | 7.42× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,651.4 | 219.9 | 7.51× faster |
| var | 1,024 elements | 10,623.2 | 1,414.5 | 7.51× faster |
| Output reuse: amax | 512 × 3, float64 | 18,930.0 | 2,519.2 | 7.51× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,145.0 | 285.0 | 7.53× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,806.5 | 372.5 | 7.53× faster |
| Output reuse: amin | 8 × 3, float64 | 2,068.2 | 273.1 | 7.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,946.0 | 389.0 | 7.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,084.0 | 407.0 | 7.58× faster |
| Output reuse: prod | 8 × 3, float64 | 1,823.8 | 240.5 | 7.58× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,258.6 | 560.8 | 7.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,060.0 | 401.5 | 7.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,581.3 | 469.3 | 7.63× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,144.5 | 281.0 | 7.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,486.0 | 325.5 | 7.64× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,926.0 | 382.0 | 7.66× faster |
| std | 1,024 elements | 11,207.1 | 1,454.4 | 7.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,097.0 | 1,050.0 | 7.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,426.0 | 313.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,337.5 | 301.5 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,540.0 | 327.5 | 7.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,480.0 | 1,995.5 | 7.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,798.0 | 618.5 | 7.76× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,041.8 | 2,582.4 | 7.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,626.3 | 596.0 | 7.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,703.0 | 348.0 | 7.77× faster |
| Output reuse: all | 8 × 3, float64 | 1,904.6 | 244.0 | 7.81× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,178.0 | 279.0 | 7.81× faster |
| random.uniform | 3 elements | 1,751.2 | 224.3 | 7.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,667.6 | 213.5 | 7.81× faster |
| clip | 3 elements | 1,730.4 | 221.3 | 7.82× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,512.0 | 2,745.5 | 7.84× faster |
| Output reuse: amax | 8 × 3, float64 | 2,080.8 | 265.1 | 7.85× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,880.5 | 366.0 | 7.87× faster |
| zeros like | 3 elements | 916.9 | 116.0 | 7.90× faster |
| mean | 1,024 elements | 2,565.6 | 323.6 | 7.93× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,889.0 | 364.0 | 7.94× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,028.0 | 2,521.4 | 7.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,242.5 | 281.5 | 7.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,311.5 | 290.0 | 7.97× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,276.0 | 285.5 | 7.97× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,881.5 | 360.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,889.0 | 360.0 | 8.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,136.0 | 1,875.5 | 8.07× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,099.5 | 258.0 | 8.14× faster |
| Output reuse: any | 8 × 3, float64 | 1,925.4 | 236.3 | 8.15× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,440.7 | 176.4 | 8.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,370.5 | 290.0 | 8.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,829.0 | 346.0 | 8.18× faster |
| dot | 3 elements | 551.1 | 67.3 | 8.19× faster |
| Arguments: unique options | 512 elements | 32,211.7 | 3,897.0 | 8.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,187.0 | 2,440.9 | 8.27× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,038.9 | 3,982.3 | 8.30× faster |
| unique: return index | 8 elements | 4,631.0 | 558.0 | 8.30× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,311.5 | 3,282.5 | 8.32× faster |
| prod | 3 elements | 1,266.0 | 151.0 | 8.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,783.0 | 568.0 | 8.42× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,255.0 | 149.0 | 8.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,351.5 | 279.0 | 8.43× faster |
| operator.divmod | 1,024 elements | 10,150.9 | 1,203.3 | 8.44× faster |
| any | 3 elements | 1,785.2 | 211.6 | 8.44× faster |
| diagflat | 32 elements | 4,476.9 | 530.5 | 8.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,357.5 | 279.0 | 8.45× faster |
| integer divmod | 1,024 elements, int64 | 10,160.6 | 1,198.2 | 8.48× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,518.0 | 295.5 | 8.52× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,131.5 | 250.0 | 8.53× faster |
| linspace: dtype=int64 | 8 samples | 5,757.4 | 673.6 | 8.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,140.0 | 365.5 | 8.59× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,903.8 | 569.1 | 8.62× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,611.7 | 187.0 | 8.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,399.0 | 277.0 | 8.66× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,672.7 | 191.9 | 8.72× faster |
| Output reuse: prod | 512 × 3, float64 | 8,621.3 | 986.2 | 8.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,410.0 | 615.5 | 8.79× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,860.9 | 552.3 | 8.80× faster |
| cumprod | 3 elements | 1,206.7 | 137.1 | 8.80× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,459.0 | 3,340.5 | 8.82× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,432.0 | 275.5 | 8.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,082.5 | 348.0 | 8.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,553.5 | 287.5 | 8.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,954.5 | 332.0 | 8.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,176.0 | 356.5 | 8.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,851.0 | 320.0 | 8.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,116.5 | 237.5 | 8.91× faster |
| linalg.det | 3 × 3 | 2,364.5 | 264.8 | 8.93× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,161.0 | 242.0 | 8.93× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,763.2 | 2,869.8 | 8.98× faster |
| isneginf | 3 elements | 1,385.3 | 153.3 | 9.04× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,148.5 | 237.0 | 9.07× faster |
| determinant | 3 × 3 | 2,407.3 | 264.8 | 9.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,777.6 | 525.0 | 9.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,377.0 | 589.0 | 9.13× faster |
| diagflat | 3 elements | 3,970.7 | 433.9 | 9.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,533.0 | 276.0 | 9.18× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,545.5 | 277.0 | 9.19× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,760.9 | 191.0 | 9.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,699.3 | 2,235.3 | 9.26× faster |
| linspace: dtype=float64 | 8 samples | 4,841.2 | 522.5 | 9.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,057.7 | 2,162.0 | 9.28× faster |
| 3D vector squared length | pre-existing rows | 679.7 | 72.7 | 9.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,318.0 | 3,023.5 | 9.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,138.2 | 2,140.9 | 9.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,318.0 | 244.0 | 9.50× faster |
| squared length | 3 elements | 598.9 | 62.9 | 9.52× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,642.4 | 592.4 | 9.52× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,544.7 | 265.9 | 9.57× faster |
| linspace: dtype=bool | 8 samples | 5,354.5 | 557.6 | 9.60× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,337.0 | 242.5 | 9.64× faster |
| linspace: endpoint=False | 8 samples | 3,864.0 | 392.1 | 9.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,370.0 | 237.0 | 10.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,823.1 | 179.6 | 10.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,456.5 | 240.0 | 10.24× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,963.5 | 872.5 | 10.27× faster |
| any | 1,024 elements | 2,181.2 | 211.3 | 10.32× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,583.5 | 151.8 | 10.43× faster |
| linspace: retstep=True | 8 samples | 4,491.2 | 428.6 | 10.48× faster |
| Output reuse: any | 512 × 3, float64 | 7,741.3 | 737.5 | 10.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,034.8 | 193.4 | 10.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,667.1 | 346.4 | 10.59× faster |
| allclose | 1,024 elements | 19,841.1 | 1,868.9 | 10.62× faster |
| 2D vector length (norm) | pre-existing rows | 1,057.8 | 99.2 | 10.66× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,836.9 | 260.4 | 10.89× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,741.5 | 342.0 | 10.94× faster |
| sum | 3 elements | 1,251.9 | 114.3 | 10.95× faster |
| amax | 3 elements | 1,209.7 | 110.4 | 10.96× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,949.1 | 267.4 | 11.03× faster |
| amin | 3 elements | 1,209.9 | 109.5 | 11.05× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,993.6 | 269.1 | 11.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,259.5 | 1,369.5 | 11.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,186.5 | 1,362.5 | 11.15× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,274.4 | 557.8 | 11.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,650.5 | 1,123.0 | 11.26× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,049.4 | 269.4 | 11.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,594.0 | 1,107.5 | 11.37× faster |
| unravel index | 1,024 elements | 15,453.9 | 1,358.7 | 11.37× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,661.0 | 663.7 | 11.54× faster |
| isposinf | 3 elements | 1,768.6 | 150.8 | 11.73× faster |
| 3D vector squared distance | pre-existing rows | 1,029.9 | 86.1 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,626.5 | 1,055.5 | 11.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,440.5 | 1,122.5 | 11.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,765.5 | 1,063.5 | 12.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,160.0 | 2,415.0 | 12.07× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,677.5 | 387.0 | 12.09× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,602.0 | 2,283.0 | 12.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,090.2 | 1,489.5 | 12.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,553.0 | 374.5 | 12.16× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,658.8 | 5,060.6 | 12.18× faster |
| roll | 1,024 elements | 6,191.0 | 503.9 | 12.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,712.8 | 5,103.1 | 12.29× faster |
| tile | 3 elements | 2,367.6 | 192.1 | 12.32× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 62,811.5 | 5,093.6 | 12.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,495.0 | 1,084.5 | 12.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,185.4 | 5,146.0 | 12.47× faster |
| mean | 3 elements | 2,278.2 | 182.4 | 12.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,794.9 | 5,096.7 | 12.52× faster |
| integer remainder | 1,024 elements, int64 | 8,354.2 | 662.7 | 12.61× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,975.5 | 5,065.0 | 12.63× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,361.2 | 5,094.5 | 12.63× faster |
| integer mod | 1,024 elements, int64 | 8,360.2 | 661.2 | 12.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,841.5 | 379.0 | 12.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,351.5 | 1,038.0 | 12.86× faster |
| nansum | 1,024 elements, finite/NaN | 7,175.0 | 551.8 | 13.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,482.0 | 343.0 | 13.07× faster |
| 3D vector length (norm) | pre-existing rows | 1,118.1 | 85.1 | 13.14× faster |
| integer floor divide | 1,024 elements, int64 | 8,301.8 | 626.1 | 13.26× faster |
| linalg.norm | 3 elements | 1,079.8 | 81.3 | 13.28× faster |
| 3D vector distance | pre-existing rows | 1,517.5 | 113.8 | 13.33× faster |
| unique: axis=0, return counts | 512 × 2 | 195,627.3 | 14,613.6 | 13.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 343.5 | 13.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,654.0 | 1,019.5 | 13.39× faster |
| all | 3 elements | 1,676.1 | 125.0 | 13.41× faster |
| 2D vector distance | pre-existing rows | 1,524.3 | 113.6 | 13.42× faster |
| argwhere | 3 elements | 1,985.7 | 147.9 | 13.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,762.2 | 1,169.6 | 13.48× faster |
| operator.floordiv | 1,024 elements | 8,318.7 | 615.5 | 13.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,821.0 | 1,089.0 | 13.61× faster |
| distance | 3 elements | 1,548.7 | 113.0 | 13.71× faster |
| random.seed | seed value | 1,391.6 | 101.4 | 13.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,369.0 | 1,110.0 | 13.85× faster |
| 2D vector squared distance | pre-existing rows | 1,001.0 | 72.1 | 13.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 64,918.2 | 4,635.1 | 14.01× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,646.5 | 329.5 | 14.10× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,995.5 | 4,529.8 | 14.13× faster |
| squared distance | 3 elements | 1,018.5 | 71.6 | 14.22× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,736.2 | 19,094.0 | 14.28× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,469.0 | 172.4 | 14.32× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,902.7 | 899.1 | 14.35× faster |
| unique: axis=0, return index | 512 × 2 | 206,191.5 | 14,366.3 | 14.35× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,618.6 | 1,573.6 | 14.37× faster |
| random.randint | 3 elements | 3,982.0 | 275.4 | 14.46× faster |
| Output reuse: mean | 8 × 3, float64 | 3,952.7 | 271.6 | 14.55× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 75,205.0 | 5,157.8 | 14.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,074.0 | 822.5 | 14.68× faster |
| normalize | 3 elements | 1,719.7 | 116.4 | 14.77× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,963.5 | 199.4 | 14.86× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,948.0 | 1,940.5 | 14.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 10,905.5 | 730.6 | 14.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,800.0 | 784.5 | 15.04× faster |
| 2D vector normalization | pre-existing rows | 1,743.5 | 115.7 | 15.07× faster |
| roll | 3 elements | 5,528.9 | 366.0 | 15.11× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,933.5 | 1,910.5 | 15.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,094.7 | 4,515.9 | 15.30× faster |
| 3D vector normalization | pre-existing rows | 1,803.7 | 117.5 | 15.35× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,045.2 | 4,477.9 | 15.42× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 231,090.0 | 14,912.0 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,137.5 | 777.0 | 15.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,775.5 | 241.5 | 15.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,680.5 | 801.0 | 15.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,894.5 | 747.0 | 15.92× faster |
| linspace | 3 elements | 4,026.8 | 250.4 | 16.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,749.5 | 357.0 | 16.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,104.5 | 190.1 | 16.33× faster |
| Output reuse: var | 8 × 3, float64 | 9,874.3 | 604.0 | 16.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,126.0 | 797.0 | 16.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.5 | 252.5 | 16.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,927.5 | 357.5 | 16.58× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,741.5 | 2,201.8 | 16.69× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,229.1 | 3,719.0 | 16.73× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,451.4 | 3,669.6 | 17.02× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,135.6 | 3,641.1 | 17.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,809.0 | 748.0 | 17.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,957.0 | 231.0 | 17.13× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,933.2 | 3,606.0 | 17.18× faster |
| Output reuse: std | 8 × 3, float64 | 10,341.4 | 595.9 | 17.35× faster |
| unique | 1,024 elements | 10,147.2 | 579.2 | 17.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,087.0 | 742.0 | 17.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,585.0 | 315.0 | 17.73× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,816.7 | 266.9 | 18.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,785.5 | 318.0 | 18.19× faster |
| unique: return counts | 8 elements | 9,047.8 | 494.9 | 18.28× faster |
| 2D vector squared length | pre-existing rows | 1,525.9 | 82.7 | 18.45× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,613.9 | 775.6 | 18.84× faster |
| Arguments: unique equal nan | 8 elements | 8,785.2 | 460.2 | 19.09× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,945.0 | 3,077.6 | 19.15× faster |
| nanmin | 3 elements, finite/NaN | 2,625.8 | 134.9 | 19.46× faster |
| nanmax | 3 elements, finite/NaN | 2,674.2 | 135.4 | 19.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,142.5 | 558.5 | 19.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,074.3 | 500.6 | 20.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,424.0 | 541.0 | 21.12× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,915.5 | 1,174.5 | 21.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,291.0 | 1,144.5 | 21.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,085.5 | 520.0 | 21.32× faster |
| Arguments: var correction | 8 × 3, float64 | 9,907.6 | 458.6 | 21.60× faster |
| Array protocol: contains | 3 int64 elements | 1,449.3 | 66.4 | 21.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,573.5 | 508.0 | 22.78× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,640.0 | 464.8 | 22.89× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,365.2 | 777.6 | 23.62× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,037.0 | 412.8 | 24.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,376.4 | 423.4 | 24.51× faster |
| Arguments: std correction | 8 × 3, float64 | 10,553.5 | 427.5 | 24.69× faster |
| nansum | 3 elements, finite/NaN | 3,511.7 | 141.4 | 24.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,588.5 | 498.5 | 25.25× faster |
| Arguments: unique options | 8 elements | 18,899.7 | 745.7 | 25.34× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,874.0 | 501.5 | 25.67× faster |
| in-place mod | 1,024 elements | 9,097.5 | 337.0 | 27.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,180.5 | 521.5 | 27.19× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,904.4 | 2,187.2 | 27.39× faster |
| unique | 3 elements | 7,427.0 | 266.5 | 27.87× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,365.0 | 513.0 | 28.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,289.6 | 2,079.4 | 28.51× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,351.6 | 2,111.3 | 28.59× faster |
| isclose | 3 elements | 14,538.2 | 505.1 | 28.78× faster |
| allclose | 3 elements | 16,275.3 | 349.4 | 46.58× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,130.5 | 900.0 | 46.81× faster |
| std | 3 elements | 9,407.1 | 198.4 | 47.41× faster |
| unique: axis=0, return index | 8 × 2 | 32,498.6 | 660.5 | 49.20× faster |
| unique: axis=0, return counts | 8 × 2 | 38,475.3 | 674.3 | 57.06× faster |
| var | 3 elements | 8,894.7 | 155.2 | 57.31× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,289.4 | 877.4 | 59.60× faster |
| 3D vector cross product | pre-existing rows | 14,800.5 | 130.7 | 113.24× faster |
| cross | 3 elements | 14,798.6 | 123.8 | 119.54× faster |
| Array protocol: repr | 3 int64 elements | 19,594.4 | 101.4 | 193.24× faster |
| coplanar | 4 points | 21,925.4 | 66.0 | 332.20× faster |
| coplanar | 1,024 points | 1,192,215.1 | 2,327.2 | 512.30× faster |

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
