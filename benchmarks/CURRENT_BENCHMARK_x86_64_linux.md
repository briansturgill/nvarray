# nvarray full benchmark (x86_64, linux)

**2026-12-16 14:11 MST** · **4002 benchmark measurements** · **2001 NumPy comparisons**

nvarray faster than NumPy: **1995/2001**
Median nvarray vs NumPy: **3.42× faster** · Average nvarray vs NumPy: **5.49× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tobytes **NumPy wins** | 1,024 elements | 224.6 | 265.1 | 1.18× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.5 | 86.9 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.0 | 87.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 84.7 | 87.4 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 84.8 | 87.4 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.8 | 47.1 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 47.0 | 46.8 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,081.1 | 24,792.6 | 1.01× faster |
| divmod | 1,024 elements | 10,290.7 | 10,120.9 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,963.6 | 68,239.3 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,497.2 | 60,666.9 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,686.2 | 21,543.3 | 1.05× faster |
| Array method: tolist | 1,024 elements | 13,873.7 | 12,884.4 | 1.08× faster |
| Array method: tolist | 3 elements | 126.7 | 114.4 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.9 | 125.1 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,709.6 | 2,385.4 | 1.14× faster |
| Array method: transpose | 3 elements | 234.1 | 206.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 234.9 | 206.4 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.2 | 119.2 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 119.2 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.9 | 152.6 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 139.6 | 120.2 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 290.6 | 249.6 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 140.3 | 119.7 | 1.17× faster |
| Array method: tobytes | 3 elements | 106.8 | 89.1 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,589.1 | 1,305.3 | 1.22× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,683.4 | 53,486.1 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,679.0 | 46,843.8 | 1.25× faster |
| Array method: reshape | 1,024 elements | 223.1 | 177.3 | 1.26× faster |
| Output reuse: floor | 512 × 3, float64 | 765.6 | 599.7 | 1.28× faster |
| Output reuse: ceil | 512 × 3, float64 | 768.5 | 598.1 | 1.28× faster |
| ceil | 1,024 elements | 625.1 | 485.7 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,189.0 | 2,470.5 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,619.0 | 9,585.8 | 1.32× faster |
| square | 3 elements | 379.6 | 286.2 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,629.5 | 9,474.7 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.1 | 116.5 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.1 | 116.1 | 1.35× faster |
| sqrt | 1,024 elements | 1,171.7 | 860.2 | 1.36× faster |
| Output reuse: square | 8 × 3, float64 | 394.9 | 289.5 | 1.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 396.0 | 287.1 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,031.4 | 741.2 | 1.39× faster |
| floor | 1,024 elements | 590.8 | 422.0 | 1.40× faster |
| Array method: reshape | 3 elements | 221.3 | 157.0 | 1.41× faster |
| Array method: ravel | 3 elements | 139.5 | 98.5 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 710.8 | 500.6 | 1.42× faster |
| Array method: ravel | 1,024 elements | 139.8 | 98.4 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,510.8 | 1,053.0 | 1.43× faster |
| float64 | scalar 1,024 | 132.5 | 91.3 | 1.45× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.7 | 267.0 | 1.46× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,646.0 | 1,126.0 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 830.6 | 566.9 | 1.47× faster |
| float64 | scalar 3 | 132.2 | 90.1 | 1.47× faster |
| Output reuse: cos | 8 × 3, float64 | 535.1 | 364.5 | 1.47× faster |
| isfinite | 1,024 elements | 613.7 | 414.8 | 1.48× faster |
| iterable | 3 elements | 125.2 | 84.1 | 1.49× faster |
| sqrt out | 512 elements | 786.6 | 525.2 | 1.50× faster |
| iterable | 1,024 elements | 126.2 | 84.2 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,393.5 | 2,252.7 | 1.51× faster |
| subtract | 1,024 elements | 801.6 | 526.8 | 1.52× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,447.5 | 951.0 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 559.7 | 365.7 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 2,400.0 | 1,561.9 | 1.54× faster |
| Output reuse: power | 8 × 3, float64 | 1,046.5 | 680.8 | 1.54× faster |
| integer true divide | 1,024 elements, int64 | 2,407.2 | 1,562.5 | 1.54× faster |
| divide | 1,024 elements | 966.5 | 626.5 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,294.0 | 838.0 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 555.5 | 358.5 | 1.55× faster |
| in-place floor divide | 1,024 elements | 2,033.5 | 1,311.0 | 1.55× faster |
| normalize | 1,024 elements | 2,693.9 | 1,736.6 | 1.55× faster |
| true divide | 1,024 elements | 966.0 | 618.4 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 1,062.1 | 679.1 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 555.9 | 354.3 | 1.57× faster |
| Array method: all | 1,024 elements | 1,470.4 | 928.4 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,831.0 | 1,155.5 | 1.58× faster |
| empty | 3 elements | 167.5 | 103.8 | 1.61× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,439.8 | 892.0 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,492.0 | 1,540.2 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 659.2 | 407.2 | 1.62× faster |
| nvarray | 3 elements | 169.7 | 104.7 | 1.62× faster |
| random.rand | 1,024 elements | 6,177.6 | 3,809.5 | 1.62× faster |
| add | 3 elements | 377.3 | 232.5 | 1.62× faster |
| zeros | 3 elements | 169.8 | 104.5 | 1.62× faster |
| zeros | 1,024 elements | 303.1 | 186.3 | 1.63× faster |
| trunc | 1,024 elements | 655.6 | 402.5 | 1.63× faster |
| log | 1,024 elements | 6,081.8 | 3,729.2 | 1.63× faster |
| Output reuse: remainder | 8 × 3, float64 | 828.4 | 504.3 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 772.6 | 469.3 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 732.4 | 444.7 | 1.65× faster |
| empty | 1,024 elements | 200.4 | 121.6 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 515.4 | 312.5 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 897.9 | 544.0 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 780.0 | 472.0 | 1.65× faster |
| Output reuse: trunc | 512 × 3, float64 | 791.5 | 478.3 | 1.65× faster |
| ndim | 3 elements | 180.4 | 107.8 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,850.1 | 5,284.5 | 1.67× faster |
| array | 3 elements | 319.2 | 189.1 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,277.5 | 1,347.7 | 1.69× faster |
| integer negative | 1,024 elements, int64 | 555.1 | 328.2 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,179.5 | 10,127.5 | 1.70× faster |
| greater equal | 1,024 elements | 541.9 | 319.3 | 1.70× faster |
| column stack | 1,024 elements | 2,526.5 | 1,483.9 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 868.5 | 509.0 | 1.71× faster |
| equal | 1,024 elements | 540.8 | 316.9 | 1.71× faster |
| less equal | 1,024 elements | 545.1 | 318.7 | 1.71× faster |
| not equal | 1,024 elements | 540.8 | 315.4 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 756.3 | 441.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 419.6 | 244.5 | 1.72× faster |
| less | 1,024 elements | 546.7 | 317.8 | 1.72× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 856.5 | 497.5 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,510.6 | 1,447.5 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 527.9 | 303.7 | 1.74× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,137.8 | 653.3 | 1.74× faster |
| integer operator.negative | 1,024 elements, int64 | 558.9 | 320.5 | 1.74× faster |
| multiply | 3 elements | 374.8 | 213.5 | 1.76× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,834.6 | 2,168.1 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,671.0 | 943.0 | 1.77× faster |
| subtract | 3 elements | 375.2 | 211.6 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 2,840.7 | 1,599.9 | 1.78× faster |
| rint | 1,024 elements | 622.8 | 350.4 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 942.0 | 529.5 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 8,685.9 | 4,877.5 | 1.78× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,358.9 | 762.6 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,491.7 | 836.9 | 1.78× faster |
| Array method: min | 1,024 elements | 723.4 | 405.6 | 1.78× faster |
| exp | 1,024 elements | 6,164.5 | 3,455.1 | 1.78× faster |
| negative | 1,024 elements | 561.2 | 314.1 | 1.79× faster |
| concatenate | 1,024 elements | 996.9 | 557.5 | 1.79× faster |
| Array method: max | 1,024 elements | 719.3 | 400.9 | 1.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,231.5 | 685.9 | 1.80× faster |
| 3D vector addition | pre-existing rows | 407.5 | 226.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,669.5 | 926.0 | 1.80× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,967.0 | 9,405.5 | 1.80× faster |
| ndim | 1,024 elements | 196.1 | 108.7 | 1.80× faster |
| nvarray | 1,024 elements | 304.4 | 168.4 | 1.81× faster |
| Output reuse: signbit | 512 × 3, float64 | 608.9 | 336.3 | 1.81× faster |
| greater | 1,024 elements | 572.1 | 315.9 | 1.81× faster |
| isinf | 1,024 elements | 582.3 | 321.5 | 1.81× faster |
| empty like | 3 elements | 284.8 | 157.2 | 1.81× faster |
| size | 3 elements | 224.5 | 123.8 | 1.81× faster |
| Array method: astype | 1,024 elements | 852.7 | 467.5 | 1.82× faster |
| size | 1,024 elements | 225.5 | 123.5 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 521.9 | 283.3 | 1.84× faster |
| Arguments: fromiter count | 8 Python integers | 683.9 | 369.9 | 1.85× faster |
| fabs | 3 elements | 365.4 | 197.2 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,225.0 | 1,200.5 | 1.85× faster |
| arcsinh | 3 elements | 405.4 | 218.6 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,722.0 | 928.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 418.9 | 225.5 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,281.0 | 689.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,719.0 | 924.5 | 1.86× faster |
| sinh | 3 elements | 396.0 | 212.9 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,824.0 | 2,054.5 | 1.86× faster |
| frombuffer.writable | 3 elements | 238.1 | 127.3 | 1.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,517.0 | 1,877.5 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,334.5 | 1,244.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 243.1 | 129.5 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 640.3 | 340.7 | 1.88× faster |
| integer operator.add | 1,024 elements, int64 | 731.5 | 388.6 | 1.88× faster |
| Output reuse: log2 | 8 × 3, float64 | 546.9 | 290.1 | 1.89× faster |
| signbit | 1,024 elements | 536.6 | 283.7 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,566.0 | 825.5 | 1.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,489.2 | 13,428.7 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 572.1 | 301.4 | 1.90× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,517.5 | 9,222.0 | 1.90× faster |
| squeeze | 1 × 16 × 64 | 285.1 | 150.0 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 788.2 | 413.3 | 1.91× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,680.3 | 2,450.0 | 1.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,664.1 | 13,413.0 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,484.5 | 775.5 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,587.5 | 829.0 | 1.91× faster |
| expm1 | 3 elements | 378.5 | 196.8 | 1.92× faster |
| logical xor | 3 elements | 375.5 | 194.9 | 1.93× faster |
| Output reuse: arcsin | 8 × 3, float64 | 551.6 | 286.3 | 1.93× faster |
| fromiter | 3 elements | 563.5 | 292.3 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,217.5 | 4,771.0 | 1.93× faster |
| Output reuse: isfinite | 512 × 3, float64 | 693.4 | 358.8 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 405.1 | 208.7 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 406.1 | 209.1 | 1.94× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,066.6 | 549.0 | 1.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,444.1 | 13,562.1 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,601.5 | 819.0 | 1.96× faster |
| log1p | 3 elements | 382.8 | 195.6 | 1.96× faster |
| integer add | 1,024 elements, int64 | 694.2 | 353.1 | 1.97× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 940.0 | 478.0 | 1.97× faster |
| fmin | 1,024 elements | 742.9 | 377.2 | 1.97× faster |
| Output reuse: expm1 | 8 × 3, float64 | 554.2 | 281.2 | 1.97× faster |
| integer less | 1,024 elements, int64 | 656.2 | 332.9 | 1.97× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.3 | 207.7 | 1.98× faster |
| log10 | 3 elements | 388.6 | 196.7 | 1.98× faster |
| logical or | 3 elements | 380.9 | 192.8 | 1.98× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,085.7 | 549.2 | 1.98× faster |
| empty like | 1,024 elements | 312.3 | 157.6 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 519.5 | 262.1 | 1.98× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,518.0 | 765.0 | 1.98× faster |
| integer less equal | 1,024 elements, int64 | 660.4 | 332.7 | 1.98× faster |
| sin out | 8 elements | 440.3 | 221.7 | 1.99× faster |
| Output reuse: isinf | 512 × 3, float64 | 709.9 | 357.3 | 1.99× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,553.5 | 4,806.5 | 1.99× faster |
| fmax | 1,024 elements | 742.0 | 373.0 | 1.99× faster |
| log | 3 elements | 374.0 | 188.0 | 1.99× faster |
| random.uniform | 1,024 elements | 7,848.2 | 3,943.9 | 1.99× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,033.5 | 518.6 | 1.99× faster |
| integer greater | 1,024 elements, int64 | 658.2 | 330.1 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 403.3 | 202.2 | 1.99× faster |
| arctan | 3 elements | 375.1 | 188.0 | 2.00× faster |
| exp | 3 elements | 375.1 | 187.8 | 2.00× faster |
| interp.periodic | 1,024 elements | 38,134.0 | 19,091.0 | 2.00× faster |
| arcsin | 3 elements | 374.6 | 187.5 | 2.00× faster |
| arctan2 | 3 elements | 410.7 | 205.5 | 2.00× faster |
| integer add | 3 elements, int64 | 371.9 | 185.9 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,976.0 | 1,986.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,024.0 | 2,009.5 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,530.0 | 763.0 | 2.01× faster |
| log2 | 3 elements | 379.6 | 189.0 | 2.01× faster |
| radians | 3 elements | 332.3 | 165.4 | 2.01× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,301.5 | 1,145.0 | 2.01× faster |
| integer greater equal | 1,024 elements, int64 | 663.8 | 329.9 | 2.01× faster |
| frombuffer | 1,024 elements | 249.0 | 123.7 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,538.5 | 763.5 | 2.02× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,531.0 | 758.5 | 2.02× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,400.1 | 1,182.2 | 2.03× faster |
| where(condition): 1d | 512 elements | 1,505.0 | 740.7 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 442.8 | 217.7 | 2.03× faster |
| deg2rad | 3 elements | 335.5 | 164.8 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 404.8 | 198.7 | 2.04× faster |
| Output reuse: greater equal | 512 × 3, float64 | 819.4 | 402.0 | 2.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,559.0 | 762.5 | 2.04× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,683.5 | 823.0 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,598.0 | 779.0 | 2.05× faster |
| Output reuse: radians | 8 × 3, float64 | 410.3 | 199.8 | 2.05× faster |
| integer multiply | 3 elements, int64 | 370.7 | 180.5 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,579.5 | 768.5 | 2.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 931.0 | 452.0 | 2.06× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,013.0 | 490.0 | 2.07× faster |
| Arguments: tobytes order | 512 × 3, float64 | 997.9 | 482.3 | 2.07× faster |
| integer mod | 3 elements, int64 | 389.5 | 188.2 | 2.07× faster |
| integer remainder | 3 elements, int64 | 389.7 | 188.1 | 2.07× faster |
| absolute | 1,024 elements | 614.9 | 296.7 | 2.07× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 448.3 | 216.1 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,266.0 | 2,049.5 | 2.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,607.5 | 772.0 | 2.08× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,096.7 | 4,367.7 | 2.08× faster |
| abs | 1,024 elements | 617.8 | 296.3 | 2.09× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 548.2 | 262.2 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 391.3 | 187.1 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,295.5 | 2,050.5 | 2.09× faster |
| where | 1,024 elements | 1,806.9 | 859.5 | 2.10× faster |
| frombuffer | 3 elements | 251.5 | 119.6 | 2.10× faster |
| degrees | 3 elements | 333.0 | 158.0 | 2.11× faster |
| rad2deg | 3 elements | 332.4 | 157.7 | 2.11× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,466.3 | 694.9 | 2.11× faster |
| Output reuse: greater | 512 × 3, float64 | 854.0 | 404.5 | 2.11× faster |
| integer equal | 1,024 elements, int64 | 579.7 | 274.5 | 2.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,042.5 | 493.5 | 2.11× faster |
| cumprod | 1,024 elements | 5,366.4 | 2,533.5 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,306.0 | 1,560.5 | 2.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 912.0 | 429.0 | 2.13× faster |
| integer maximum | 1,024 elements, int64 | 774.3 | 364.1 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,290.5 | 1,544.5 | 2.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 618.4 | 290.2 | 2.13× faster |
| floor divide | 1,024 elements | 9,021.0 | 4,227.8 | 2.13× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,886.8 | 883.9 | 2.13× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 993.0 | 465.0 | 2.14× faster |
| concatenate | 3 elements | 595.9 | 278.5 | 2.14× faster |
| right shift | 3 elements | 369.8 | 172.7 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,759.0 | 821.0 | 2.14× faster |
| Output reuse: divide | 8 × 3, float64 | 650.9 | 303.4 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,411.5 | 2,054.5 | 2.15× faster |
| where(condition): 1d | 8 elements | 375.5 | 174.8 | 2.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,528.5 | 709.5 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 712.8 | 330.6 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 713.3 | 329.9 | 2.16× faster |
| integer subtract | 3 elements, int64 | 369.9 | 170.6 | 2.17× faster |
| Output reuse: concatenate | 8 × 3, float64 | 830.6 | 382.9 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,339.0 | 1,539.0 | 2.17× faster |
| Output reuse: invert | 512 × 3, int64 | 666.7 | 306.5 | 2.18× faster |
| vstack | 1,024 elements | 2,245.2 | 1,030.6 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 718.9 | 329.6 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,780.0 | 815.5 | 2.18× faster |
| integer operator.less equal | 1,024 elements, int64 | 718.9 | 329.0 | 2.19× faster |
| operator.divmod | 3 elements | 1,052.1 | 480.8 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 383.4 | 175.2 | 2.19× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,167.5 | 533.5 | 2.19× faster |
| pow | 1,024 elements | 16,950.1 | 7,740.8 | 2.19× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,166.5 | 989.0 | 2.19× faster |
| arcsinh | 1,024 elements | 17,024.4 | 7,767.4 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,448.0 | 660.5 | 2.19× faster |
| power | 1,024 elements | 16,964.3 | 7,736.1 | 2.19× faster |
| hypot | 3 elements | 383.0 | 174.5 | 2.19× faster |
| searchsorted | 1,024 elements | 13,647.7 | 6,216.6 | 2.20× faster |
| copy | 3 elements | 425.9 | 193.9 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 475.5 | 216.4 | 2.20× faster |
| Arguments: transpose axes | 512 × 3, float64 | 474.9 | 216.1 | 2.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 505.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 661.4 | 300.6 | 2.20× faster |
| fmin.different | 1,024 elements | 738.7 | 335.6 | 2.20× faster |
| integer pow | 3 elements, int64 | 370.1 | 168.1 | 2.20× faster |
| argmax | 1,024 elements | 1,116.1 | 506.4 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,489.5 | 2,035.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,359.5 | 1,522.5 | 2.21× faster |
| integer power | 3 elements, int64 | 370.8 | 168.0 | 2.21× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,170.0 | 529.5 | 2.21× faster |
| bincount | 3 elements | 350.3 | 158.1 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,232.0 | 22,659.0 | 2.22× faster |
| integer divmod | 3 elements, int64 | 1,013.6 | 457.2 | 2.22× faster |
| integer multiply | 1,024 elements, int64 | 752.1 | 338.3 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,908.5 | 1,757.5 | 2.22× faster |
| Arguments: interp period | 512 elements | 16,931.2 | 7,607.8 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,408.0 | 632.5 | 2.23× faster |
| left shift | 3 elements | 376.0 | 168.9 | 2.23× faster |
| Output reuse: not equal | 512 × 3, float64 | 809.1 | 362.8 | 2.23× faster |
| Array protocol: pickle | 3 int64 elements | 4,202.1 | 1,883.2 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,358.0 | 1,953.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,453.0 | 22,563.5 | 2.24× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,355.5 | 606.0 | 2.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 951.0 | 425.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,946.0 | 1,762.5 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,854.5 | 1,720.5 | 2.24× faster |
| Array method: copy | 3 elements | 273.2 | 121.8 | 2.24× faster |
| Output reuse: square | 512 × 3, float64 | 764.0 | 340.5 | 2.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,366.5 | 609.0 | 2.24× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,467.6 | 650.5 | 2.26× faster |
| Arguments: bincount weights | 8 elements | 513.6 | 227.6 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 656.7 | 291.0 | 2.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,546.5 | 684.5 | 2.26× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,378.2 | 1,052.5 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,428.0 | 1,515.5 | 2.26× faster |
| floor | 3 elements | 346.2 | 152.6 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 926.0 | 408.0 | 2.27× faster |
| rint | 3 elements | 364.7 | 160.3 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.0 | 579.5 | 2.28× faster |
| transpose | 16 × 64 | 360.7 | 158.4 | 2.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,602.5 | 2,458.0 | 2.28× faster |
| bitwise xor | 3 elements | 372.9 | 163.4 | 2.28× faster |
| Array method: flatten | 3 elements | 278.5 | 122.0 | 2.28× faster |
| Output reuse: less | 512 × 3, float64 | 838.8 | 367.2 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 412.6 | 180.4 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,543.0 | 1,548.0 | 2.29× faster |
| multiply | 1,024 elements | 806.3 | 352.2 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 668.7 | 291.3 | 2.30× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,125.5 | 490.1 | 2.30× faster |
| bitwise not | 1,024 elements | 563.6 | 245.4 | 2.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,114.5 | 7,443.5 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,989.5 | 864.5 | 2.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,168.5 | 7,452.0 | 2.30× faster |
| bitwise xor | 1,024 elements | 706.6 | 306.7 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 604.5 | 262.3 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,322.0 | 573.5 | 2.31× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,384.0 | 598.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,406.0 | 1,903.5 | 2.31× faster |
| bitwise or | 3 elements | 375.6 | 162.0 | 2.32× faster |
| unravel index | 3 elements | 766.6 | 330.5 | 2.32× faster |
| bitwise and | 3 elements | 376.0 | 162.1 | 2.32× faster |
| signbit | 3 elements | 365.7 | 157.6 | 2.32× faster |
| integer not equal | 1,024 elements, int64 | 633.5 | 272.4 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,538.5 | 1,520.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,336.5 | 573.5 | 2.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 367.6 | 157.6 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,626.5 | 1,977.5 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,593.5 | 1,535.0 | 2.34× faster |
| Array method: copy | 1,024 elements | 460.8 | 196.8 | 2.34× faster |
| integer operator.add | 3 elements, int64 | 401.6 | 171.5 | 2.34× faster |
| Array method: astype | 3 elements | 341.5 | 145.8 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,648.4 | 11,362.6 | 2.35× faster |
| copysign | 3 elements | 395.7 | 168.6 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 960.5 | 408.5 | 2.35× faster |
| sin | 3 elements | 348.0 | 147.8 | 2.35× faster |
| Output reuse: isnan | 512 × 3, float64 | 640.5 | 271.6 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,338.5 | 567.0 | 2.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,886.5 | 7,151.0 | 2.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 411.7 | 174.3 | 2.36× faster |
| integer operator.multiply | 3 elements, int64 | 399.7 | 169.2 | 2.36× faster |
| tan | 3 elements | 349.0 | 147.7 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,917.5 | 1,234.5 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.5 | 555.5 | 2.36× faster |
| Arguments: take clip | 512 × 3, float64 | 2,530.2 | 1,069.1 | 2.37× faster |
| logical and | 3 elements | 380.5 | 160.7 | 2.37× faster |
| 3D vector component-wise division | pre-existing rows | 394.8 | 166.7 | 2.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,474.0 | 1,465.5 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,943.5 | 819.0 | 2.37× faster |
| transpose | 1 × 3 | 357.4 | 150.4 | 2.38× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,109.3 | 1,728.4 | 2.38× faster |
| squared distance | 1,024 elements | 1,696.4 | 712.4 | 2.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,124.5 | 7,185.0 | 2.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 481.5 | 202.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,723.5 | 1,980.0 | 2.39× faster |
| bitwise and | 1,024 elements | 705.0 | 295.3 | 2.39× faster |
| Output reuse: equal | 512 × 3, float64 | 855.9 | 358.5 | 2.39× faster |
| atleast 1d | 1,024 elements | 245.3 | 102.7 | 2.39× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,049.9 | 439.2 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,987.0 | 8,353.5 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 393.7 | 164.4 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 975.5 | 407.0 | 2.40× faster |
| atleast 1d | 3 elements | 244.4 | 101.9 | 2.40× faster |
| isnan | 3 elements | 376.8 | 157.1 | 2.40× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 719.1 | 299.2 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,170.0 | 7,976.0 | 2.40× faster |
| integer operator.equal | 1,024 elements, int64 | 643.2 | 267.5 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,672.5 | 10,674.5 | 2.41× faster |
| bitwise or | 1,024 elements | 708.3 | 294.4 | 2.41× faster |
| sqrt out | 8 elements | 384.2 | 159.6 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,522.5 | 1,878.5 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,340.0 | 556.5 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,958.0 | 5,375.5 | 2.41× faster |
| isinf | 3 elements | 381.0 | 158.0 | 2.41× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,582.0 | 656.0 | 2.41× faster |
| trunc | 3 elements | 376.0 | 155.9 | 2.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 475.5 | 197.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 906.5 | 375.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,020.0 | 422.0 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,349.0 | 557.0 | 2.42× faster |
| operator.floordiv | 3 elements | 421.6 | 174.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,844.5 | 10,657.0 | 2.43× faster |
| arcsin | 1,024 elements | 6,217.6 | 2,563.5 | 2.43× faster |
| integer maximum | 3 elements, int64 | 378.2 | 155.9 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 746.0 | 307.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,068.5 | 7,853.5 | 2.43× faster |
| isfinite | 3 elements | 378.4 | 155.8 | 2.43× faster |
| isnan | 1,024 elements | 573.3 | 236.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,342.5 | 552.5 | 2.43× faster |
| isscalar | 1,024 elements | 676.7 | 278.3 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,974.5 | 11,074.0 | 2.44× faster |
| integer absolute | 1,024 elements, int64 | 640.0 | 262.4 | 2.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,962.5 | 7,364.5 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,102.5 | 11,111.0 | 2.44× faster |
| atleast 2d | 1,024 elements | 471.1 | 192.7 | 2.44× faster |
| Array method: flatten | 1,024 elements | 466.9 | 190.8 | 2.45× faster |
| arctan | 1,024 elements | 6,250.5 | 2,552.9 | 2.45× faster |
| atleast 2d | 3 elements | 471.4 | 192.5 | 2.45× faster |
| log1p | 1,024 elements | 8,357.9 | 3,411.8 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,678.5 | 685.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,917.0 | 8,127.0 | 2.45× faster |
| Output reuse: less equal | 512 × 3, float64 | 877.7 | 358.0 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.5 | 581.0 | 2.45× faster |
| integer operator.subtract | 3 elements, int64 | 398.8 | 162.5 | 2.45× faster |
| copysign | 1,024 elements | 1,246.0 | 507.6 | 2.45× faster |
| all | 1,024 elements | 2,159.9 | 879.9 | 2.45× faster |
| Output reuse: sign | 8 × 3, float64 | 415.9 | 169.3 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,334.0 | 543.0 | 2.46× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,184.5 | 482.0 | 2.46× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,181.0 | 480.5 | 2.46× faster |
| arccos | 3 elements | 344.4 | 140.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,536.5 | 624.5 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.0 | 538.5 | 2.46× faster |
| logical and | 1,024 elements | 1,596.9 | 648.4 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 393.1 | 159.6 | 2.46× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,325.2 | 942.6 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,278.5 | 1,328.5 | 2.47× faster |
| integer greater | 3 elements, int64 | 373.4 | 151.2 | 2.47× faster |
| integer less | 3 elements, int64 | 372.5 | 150.8 | 2.47× faster |
| operator.right shift | 3 elements | 400.6 | 162.1 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,320.0 | 534.0 | 2.47× faster |
| bitwise not | 3 elements | 336.2 | 136.0 | 2.47× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,125.1 | 454.9 | 2.47× faster |
| integer not equal | 3 elements, int64 | 371.4 | 150.1 | 2.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,424.5 | 575.5 | 2.48× faster |
| integer less equal | 3 elements, int64 | 371.6 | 150.1 | 2.48× faster |
| invert | 3 elements | 336.2 | 135.8 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,697.5 | 10,377.0 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,351.0 | 545.5 | 2.48× faster |
| integer equal | 3 elements, int64 | 371.3 | 149.9 | 2.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,350.0 | 1,352.0 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,160.0 | 871.0 | 2.48× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,424.0 | 574.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,007.0 | 2,018.0 | 2.48× faster |
| integer minimum | 3 elements, int64 | 384.6 | 155.0 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,499.0 | 604.0 | 2.48× faster |
| integer operator.not equal | 1,024 elements, int64 | 667.6 | 268.9 | 2.48× faster |
| integer negative | 3 elements, int64 | 340.2 | 137.0 | 2.48× faster |
| integer greater equal | 3 elements, int64 | 372.4 | 149.9 | 2.48× faster |
| nonzero | 3 elements | 529.7 | 213.2 | 2.48× faster |
| result type | 1,024 elements | 183.4 | 73.8 | 2.49× faster |
| isscalar | 3 elements | 677.1 | 272.3 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,392.0 | 559.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,095.0 | 10,077.5 | 2.49× faster |
| bitwise invert | 3 elements | 338.7 | 136.0 | 2.49× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,421.9 | 1,373.3 | 2.49× faster |
| result type | 3 elements | 183.4 | 73.6 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,448.0 | 581.0 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,044.5 | 2,024.0 | 2.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,862.0 | 746.8 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,327.0 | 532.0 | 2.49× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,225.0 | 1,691.5 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 621.5 | 248.7 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,680.0 | 7,863.5 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,355.0 | 540.0 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,494.5 | 595.0 | 2.51× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.5 | 548.0 | 2.51× faster |
| interp.unordered | 3 elements | 785.8 | 312.3 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,704.5 | 7,032.5 | 2.52× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,355.0 | 538.0 | 2.52× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 466.5 | 184.5 | 2.53× faster |
| power | 3 elements | 418.2 | 165.2 | 2.53× faster |
| operator.xor | 1,024 elements | 707.2 | 279.2 | 2.53× faster |
| right shift | 1,024 elements | 786.6 | 310.5 | 2.53× faster |
| integer operator.absolute | 1,024 elements, int64 | 648.3 | 255.8 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,281.0 | 9,970.5 | 2.54× faster |
| divmod | 3 elements | 988.8 | 389.8 | 2.54× faster |
| pow | 3 elements | 418.8 | 165.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,058.5 | 1,992.5 | 2.54× faster |
| less | 3 elements | 384.9 | 151.6 | 2.54× faster |
| greater | 3 elements | 385.2 | 151.7 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,588.0 | 10,470.0 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,360.0 | 535.5 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,685.5 | 5,385.5 | 2.54× faster |
| equal | 3 elements | 385.6 | 151.7 | 2.54× faster |
| Output reuse: floor | 8 × 3, float64 | 398.4 | 156.7 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,795.0 | 7,779.0 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,947.9 | 3,515.9 | 2.54× faster |
| operator.left shift | 3 elements | 405.5 | 159.3 | 2.55× faster |
| operator.xor | 3 elements | 403.6 | 158.4 | 2.55× faster |
| Output reuse: sqrt | 8 × 3, float64 | 385.1 | 151.1 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,153.5 | 7,508.5 | 2.55× faster |
| flip | 1,024 elements | 412.3 | 161.6 | 2.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,370.0 | 536.5 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,031.5 | 1,186.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,371.0 | 7,577.0 | 2.56× faster |
| square | 1,024 elements | 634.4 | 247.8 | 2.56× faster |
| in-place right shift | 1,024 elements | 1,309.0 | 511.0 | 2.56× faster |
| less equal | 3 elements | 386.9 | 151.0 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,067.5 | 1,977.5 | 2.56× faster |
| around.decimals | 3 elements | 2,292.1 | 894.2 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,453.0 | 2,127.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,387.0 | 1,710.5 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 975.0 | 380.0 | 2.57× faster |
| round.decimals | 3 elements | 2,277.7 | 887.7 | 2.57× faster |
| not equal | 3 elements | 383.7 | 149.4 | 2.57× faster |
| sign | 3 elements | 349.1 | 135.9 | 2.57× faster |
| Output reuse: vecdot | 8 × 3, float64 | 955.8 | 372.0 | 2.57× faster |
| greater equal | 3 elements | 386.5 | 150.3 | 2.57× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 414.4 | 161.1 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,179.5 | 1,623.5 | 2.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 20,980.5 | 8,147.0 | 2.58× faster |
| shape | 1,024 elements | 220.5 | 85.6 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,137.0 | 1,994.0 | 2.58× faster |
| frombuffer.offset | 3 elements | 476.4 | 184.9 | 2.58× faster |
| integer abs | 3 elements, int64 | 337.6 | 131.0 | 2.58× faster |
| shape | 3 elements | 221.2 | 85.8 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,424.5 | 552.5 | 2.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,369.5 | 1,306.0 | 2.58× faster |
| Output reuse: rint | 8 × 3, float64 | 399.6 | 154.8 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,037.0 | 1,562.5 | 2.58× faster |
| frombuffer.offset | 1,024 elements | 477.3 | 184.7 | 2.58× faster |
| integer absolute | 3 elements, int64 | 338.4 | 130.9 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,041.5 | 1,562.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,131.0 | 1,596.5 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,384.5 | 1,308.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,540.0 | 2,138.5 | 2.59× faster |
| fmax | 3 elements | 430.6 | 166.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,553.5 | 7,923.0 | 2.59× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 714.4 | 275.3 | 2.59× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,677.6 | 1,031.5 | 2.60× faster |
| logical xor | 1,024 elements | 1,593.1 | 613.6 | 2.60× faster |
| integer operator.multiply | 1,024 elements, int64 | 843.3 | 324.6 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,892.0 | 1,497.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.0 | 546.5 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,647.5 | 7,555.5 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,354.5 | 1,673.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,309.5 | 2,040.5 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,407.5 | 9,763.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,092.0 | 7,335.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,082.5 | 6,944.0 | 2.60× faster |
| log2 | 1,024 elements | 7,531.7 | 2,892.2 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 961.0 | 369.0 | 2.60× faster |
| diagonal | 32 × 32 | 625.4 | 240.1 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,161.5 | 1,597.5 | 2.61× faster |
| where(condition): 2d | 8 × 2 | 687.0 | 263.7 | 2.61× faster |
| maximum | 1,024 elements | 735.6 | 282.3 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,409.0 | 540.5 | 2.61× faster |
| interp | 3 elements | 796.4 | 305.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,532.5 | 2,121.5 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,391.5 | 533.5 | 2.61× faster |
| Output reuse: signbit | 8 × 3, float64 | 392.1 | 150.3 | 2.61× faster |
| integer operator.bitwise or | 3 elements, int64 | 405.7 | 155.5 | 2.61× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 477.5 | 183.0 | 2.61× faster |
| integer operator.bitwise and | 3 elements, int64 | 403.9 | 154.7 | 2.61× faster |
| minimum | 1,024 elements | 738.4 | 282.7 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,454.5 | 556.0 | 2.62× faster |
| fmin | 3 elements | 429.8 | 164.2 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,087.5 | 7,671.5 | 2.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,538.1 | 587.3 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,183.5 | 1,979.0 | 2.62× faster |
| squeeze | 1 × 3 | 277.8 | 106.0 | 2.62× faster |
| maximum | 3 elements | 388.1 | 148.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,384.5 | 7,385.5 | 2.62× faster |
| diff | 1,024 elements | 2,288.9 | 871.3 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,700.0 | 7,878.0 | 2.63× faster |
| random.randint | 1,024 elements | 11,478.1 | 4,364.7 | 2.63× faster |
| diagonal | 1 × 3 | 630.8 | 239.6 | 2.63× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,184.5 | 7,283.0 | 2.63× faster |
| add | 1,024 elements | 700.3 | 265.8 | 2.63× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,340.5 | 508.5 | 2.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,896.5 | 3,751.9 | 2.64× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,235.2 | 3,492.7 | 2.64× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 997.9 | 377.3 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,644.5 | 2,134.0 | 2.65× faster |
| minimum | 3 elements | 388.4 | 146.8 | 2.65× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,352.0 | 511.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,135.0 | 805.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,294.0 | 1,241.0 | 2.65× faster |
| flip | 3 elements | 412.2 | 155.2 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 992.0 | 373.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,157.5 | 809.5 | 2.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,818.7 | 4,056.2 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,168.5 | 438.0 | 2.67× faster |
| copy | 1,024 elements | 711.3 | 266.6 | 2.67× faster |
| cos | 3 elements | 398.3 | 149.2 | 2.67× faster |
| Output reuse: abs | 8 × 3, float64 | 400.8 | 150.1 | 2.67× faster |
| reshape | 1,024 elements | 728.6 | 272.6 | 2.67× faster |
| column stack | 3 elements | 1,576.7 | 589.8 | 2.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 417.3 | 156.1 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,375.0 | 1,260.0 | 2.68× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 489.0 | 182.5 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,070.0 | 398.5 | 2.69× faster |
| integer positive | 3 elements, int64 | 334.7 | 124.6 | 2.69× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,001.5 | 745.0 | 2.69× faster |
| Output reuse: sign | 512 × 3, float64 | 1,730.4 | 643.8 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,411.5 | 525.0 | 2.69× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,882.4 | 4,788.9 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,664.0 | 8,796.5 | 2.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,187.5 | 9,357.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,592.0 | 2,076.5 | 2.69× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,959.8 | 1,470.4 | 2.69× faster |
| Output reuse: isnan | 8 × 3, float64 | 404.0 | 150.0 | 2.69× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 883.6 | 327.9 | 2.69× faster |
| Output reuse: invert | 8 × 3, int64 | 392.4 | 145.6 | 2.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,696.5 | 6,935.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,270.5 | 1,213.0 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 445.0 | 2.70× faster |
| Output reuse: positive | 8 × 3, float64 | 398.4 | 147.7 | 2.70× faster |
| Output reuse: ceil | 8 × 3, float64 | 417.8 | 154.6 | 2.70× faster |
| invert | 1,024 elements | 542.5 | 200.7 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,418.0 | 524.0 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,429.0 | 527.0 | 2.71× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,889.4 | 1,064.7 | 2.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 934.5 | 344.0 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,572.0 | 6,829.5 | 2.72× faster |
| arange | 3 elements | 354.2 | 130.2 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,047.5 | 1,484.5 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,939.0 | 6,944.5 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,997.0 | 1,465.5 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,553.5 | 2,036.0 | 2.73× faster |
| unique: return counts | 512 elements | 13,259.9 | 4,861.1 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,389.5 | 508.5 | 2.73× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,429.0 | 522.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,448.5 | 1,259.5 | 2.74× faster |
| positive | 3 elements | 341.0 | 124.5 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 972.0 | 354.5 | 2.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,426.0 | 520.0 | 2.74× faster |
| true divide | 3 elements | 364.1 | 132.5 | 2.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,252.0 | 455.5 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,257.5 | 8,819.0 | 2.75× faster |
| divide | 3 elements | 364.6 | 132.5 | 2.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,231.5 | 447.5 | 2.75× faster |
| integer operator.greater | 3 elements, int64 | 401.7 | 145.9 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,434.5 | 521.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,422.5 | 1,243.0 | 2.75× faster |
| dot | 1,024 elements | 643.9 | 233.8 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,464.5 | 531.5 | 2.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 407.6 | 147.9 | 2.76× faster |
| integer divide | 3 elements, int64 | 843.1 | 305.7 | 2.76× faster |
| array equiv | 1,024 elements | 1,882.3 | 681.6 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,524.5 | 9,239.0 | 2.76× faster |
| sort | 3 elements, non-monotonic | 784.8 | 284.0 | 2.76× faster |
| integer operator.invert | 3 elements, int64 | 355.2 | 128.5 | 2.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,133.5 | 410.0 | 2.76× faster |
| vstack | 3 elements | 1,829.3 | 660.8 | 2.77× faster |
| array equal | 1,024 elements | 1,606.2 | 580.1 | 2.77× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,016.0 | 727.5 | 2.77× faster |
| Output reuse: fabs | 8 × 3, float64 | 410.2 | 148.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,446.5 | 9,177.0 | 2.77× faster |
| integer operator.less | 3 elements, int64 | 400.7 | 144.5 | 2.77× faster |
| integer operator.negative | 3 elements, int64 | 360.5 | 129.9 | 2.78× faster |
| integer operator.equal | 3 elements, int64 | 400.4 | 144.2 | 2.78× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 496.0 | 178.5 | 2.78× faster |
| integer operator.less equal | 3 elements, int64 | 401.3 | 144.4 | 2.78× faster |
| count nonzero | 3 elements | 275.8 | 99.1 | 2.78× faster |
| Output reuse: isinf | 8 × 3, float64 | 405.1 | 145.5 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,907.0 | 1,402.5 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,641.5 | 2,025.0 | 2.79× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,086.5 | 748.7 | 2.79× faster |
| sqrt | 3 elements | 334.9 | 120.1 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 402.6 | 144.3 | 2.79× faster |
| Output reuse: hypot | 8 × 3, float64 | 842.9 | 302.0 | 2.79× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,460.0 | 523.0 | 2.79× faster |
| integer operator.not equal | 3 elements, int64 | 401.9 | 143.9 | 2.79× faster |
| integer true divide | 3 elements, int64 | 856.6 | 306.7 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,001.5 | 8,591.5 | 2.79× faster |
| fliplr | 1,024 elements | 345.6 | 123.7 | 2.79× faster |
| arccos | 1,024 elements | 6,375.1 | 2,281.8 | 2.79× faster |
| Output reuse: negative | 8 × 3, float64 | 415.3 | 148.4 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,564.5 | 2,343.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,582.0 | 2,349.5 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,761.5 | 1,696.0 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,741.0 | 2,042.5 | 2.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,148.5 | 408.5 | 2.81× faster |
| matmul | 1,024 elements | 929.4 | 330.5 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,505.5 | 1,601.5 | 2.81× faster |
| squared length | 1,024 elements | 639.4 | 227.2 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,196.0 | 424.5 | 2.82× faster |
| fliplr | 3 elements | 343.6 | 121.9 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,455.0 | 516.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,980.5 | 1,411.5 | 2.82× faster |
| random.rand | 3 elements | 499.1 | 176.8 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,207.0 | 427.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,716.0 | 2,378.0 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 495.5 | 2.83× faster |
| floor divide | 3 elements | 400.1 | 141.6 | 2.83× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,058.0 | 6,744.0 | 2.83× faster |
| bitwise invert | 1,024 elements | 554.4 | 196.1 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,801.5 | 2,051.5 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,343.5 | 474.5 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,175.5 | 415.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,180.5 | 416.5 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,220.0 | 430.0 | 2.84× faster |
| in-place floor divide | 3 elements | 916.5 | 323.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,298.5 | 8,205.5 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.5 | 422.5 | 2.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,018.0 | 358.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,974.0 | 1,397.0 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,418.0 | 498.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,830.0 | 1,695.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,818.5 | 1,340.0 | 2.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,580.9 | 3,359.8 | 2.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,486.5 | 521.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,609.0 | 1,263.0 | 2.86× faster |
| around.decimals | 1,024 elements | 3,557.1 | 1,244.1 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,192.5 | 416.5 | 2.86× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,688.5 | 1,637.5 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 356.7 | 124.5 | 2.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,456.0 | 1,552.0 | 2.87× faster |
| operator.right shift | 1,024 elements | 863.5 | 300.7 | 2.87× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,197.5 | 416.5 | 2.88× faster |
| diag | 3 elements | 1,012.5 | 352.1 | 2.88× faster |
| negative | 3 elements | 350.5 | 121.8 | 2.88× faster |
| absolute | 3 elements | 349.5 | 121.2 | 2.88× faster |
| reshape | 3 elements | 727.5 | 252.1 | 2.89× faster |
| abs | 3 elements | 350.0 | 121.2 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,820.0 | 2,359.5 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,446.0 | 1,537.5 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,984.0 | 1,377.0 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 754.0 | 260.5 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,523.0 | 1,216.5 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,830.5 | 4,771.0 | 2.90× faster |
| round.decimals | 1,024 elements | 3,562.2 | 1,228.4 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,612.5 | 8,140.5 | 2.90× faster |
| Output reuse: clip | 8 × 3, float64 | 1,806.5 | 622.7 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,224.0 | 2,833.5 | 2.90× faster |
| remainder | 3 elements | 396.0 | 136.4 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,555.5 | 1,224.5 | 2.90× faster |
| broadcast arrays | 3 elements | 1,051.2 | 361.7 | 2.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,612.5 | 1,242.5 | 2.91× faster |
| hypot | 1,024 elements | 9,177.1 | 3,155.6 | 2.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,441.0 | 495.0 | 2.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,643.5 | 1,595.0 | 2.91× faster |
| mod | 3 elements | 397.2 | 136.4 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,186.5 | 407.0 | 2.92× faster |
| distance | 1,024 elements | 2,208.6 | 757.6 | 2.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,194.0 | 409.5 | 2.92× faster |
| ones | 1,024 elements | 1,121.4 | 384.5 | 2.92× faster |
| Arguments: index range | 512 × 3, float64 | 27,350.0 | 9,370.0 | 2.92× faster |
| broadcast arrays | 1,024 elements | 1,057.3 | 362.2 | 2.92× faster |
| arange | 1,024 elements | 679.3 | 232.5 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,459.0 | 1,524.5 | 2.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,157.5 | 395.5 | 2.93× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,488.5 | 508.5 | 2.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,446.0 | 6,297.5 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,380.5 | 1,153.5 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,572.5 | 1,560.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,467.5 | 1,524.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,593.0 | 1,566.5 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,205.5 | 410.5 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,204.5 | 410.0 | 2.94× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,268.0 | 431.5 | 2.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,497.0 | 509.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,201.0 | 8,558.5 | 2.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,592.0 | 6,307.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,533.5 | 1,537.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,635.0 | 1,909.0 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,301.5 | 440.5 | 2.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,345.6 | 791.3 | 2.96× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,638.5 | 1,562.0 | 2.97× faster |
| logical not | 3 elements | 347.0 | 116.8 | 2.97× faster |
| diag | 32 elements | 1,326.9 | 446.5 | 2.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,539.5 | 1,190.5 | 2.97× faster |
| ptp | 1,024 elements | 2,450.3 | 823.8 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,524.0 | 1,520.0 | 2.98× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,195.1 | 1,073.2 | 2.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,550.0 | 2,870.5 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 503.5 | 2.98× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,705.5 | 7,278.0 | 2.98× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,237.1 | 750.1 | 2.98× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,351.5 | 453.0 | 2.98× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,831.5 | 1,284.0 | 2.98× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,673.0 | 1,561.0 | 2.99× faster |
| expm1 | 1,024 elements | 7,499.0 | 2,505.0 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,191.5 | 398.0 | 2.99× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,095.0 | 365.6 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,763.5 | 1,588.5 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,425.5 | 475.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,297.8 | 432.3 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,678.5 | 2,222.0 | 3.01× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,281.3 | 1,756.4 | 3.01× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,204.9 | 732.6 | 3.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,020.5 | 1,003.5 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 738.5 | 245.0 | 3.01× faster |
| sign | 1,024 elements | 1,218.9 | 404.3 | 3.01× faster |
| logical not | 1,024 elements | 1,077.1 | 356.8 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,502.5 | 497.5 | 3.02× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,598.0 | 2,183.5 | 3.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,598.0 | 1,517.0 | 3.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,649.5 | 1,533.0 | 3.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,638.5 | 1,529.0 | 3.03× faster |
| integer positive | 1,024 elements, int64 | 586.3 | 193.2 | 3.03× faster |
| operator.matmul | 1,024 elements | 900.3 | 296.5 | 3.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,256.5 | 1,072.0 | 3.04× faster |
| 2D vector absolute value | pre-existing rows | 372.7 | 122.6 | 3.04× faster |
| Array method: prod | 3 elements | 636.0 | 209.2 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,862.5 | 1,269.5 | 3.04× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,588.2 | 8,733.6 | 3.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,486.0 | 488.0 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,841.0 | 1,261.0 | 3.05× faster |
| argmin | 1,024 elements | 1,123.3 | 368.6 | 3.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,664.5 | 1,530.5 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,440.5 | 472.0 | 3.05× faster |
| 2D vector unary plus | pre-existing rows | 360.6 | 118.1 | 3.05× faster |
| 3D vector unary plus | pre-existing rows | 361.7 | 118.4 | 3.05× faster |
| flatnonzero | 3 elements | 910.0 | 297.8 | 3.06× faster |
| bool | scalar 1,024 | 256.7 | 84.0 | 3.06× faster |
| Output reuse: round | 512 × 3, float64 | 1,380.9 | 451.3 | 3.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 18,001.5 | 5,881.5 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,946.0 | 1,615.5 | 3.06× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,547.0 | 505.0 | 3.06× faster |
| fmin.different | 3 elements | 390.1 | 127.3 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,558.5 | 508.5 | 3.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.0 | 459.0 | 3.07× faster |
| array equiv | 3 elements | 1,488.7 | 485.6 | 3.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,080.0 | 1,330.5 | 3.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,008.0 | 5,871.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,979.5 | 4,883.5 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,391.0 | 1,431.0 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,785.0 | 1,559.0 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,302.0 | 424.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,906.0 | 1,271.0 | 3.07× faster |
| where(condition): 2d | 512 × 2 | 5,538.1 | 1,801.7 | 3.07× faster |
| inner | 1,024 elements | 871.7 | 283.5 | 3.07× faster |
| bool | scalar 3 | 256.6 | 83.2 | 3.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,824.5 | 1,239.5 | 3.09× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,707.3 | 4,438.9 | 3.09× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,344.0 | 435.0 | 3.09× faster |
| isneginf | 1,024 elements | 1,728.2 | 558.6 | 3.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,667.0 | 1,507.5 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,903.0 | 1,260.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,883.5 | 1,253.5 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,656.0 | 1,500.5 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,943.0 | 1,270.5 | 3.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,437.5 | 463.0 | 3.10× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 767.0 | 247.0 | 3.11× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,090.4 | 4,855.3 | 3.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,428.0 | 459.0 | 3.11× faster |
| Array method: prod | 1,024 elements | 1,696.5 | 545.2 | 3.11× faster |
| vecdot | 1,024 elements | 850.6 | 273.2 | 3.11× faster |
| eye | 2 × 2 | 1,061.6 | 340.6 | 3.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 764.0 | 245.0 | 3.12× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,617.7 | 839.4 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,056.0 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 656.2 | 209.8 | 3.13× faster |
| Array protocol: contains | 1,024 int64 elements | 1,781.5 | 569.5 | 3.13× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,037.0 | 4,806.0 | 3.13× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,980.5 | 5,104.0 | 3.13× faster |
| ix  | 1,024 elements | 1,874.6 | 598.7 | 3.13× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,599.8 | 510.8 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,068.0 | 1,296.5 | 3.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,019.5 | 1,279.5 | 3.14× faster |
| stack | 1,024 elements | 2,729.0 | 866.9 | 3.15× faster |
| nanmin | 1,024 elements, finite/NaN | 2,824.0 | 896.2 | 3.15× faster |
| trace | 32 × 32 | 986.8 | 312.9 | 3.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,493.0 | 472.5 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,312.5 | 1,364.5 | 3.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,535.0 | 485.5 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.0 | 442.0 | 3.16× faster |
| left shift | 1,024 elements | 719.6 | 227.5 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,517.5 | 479.5 | 3.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,674.0 | 1,476.5 | 3.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,473.0 | 6,778.5 | 3.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,611.5 | 1,140.0 | 3.17× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,020.0 | 5,056.5 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,071.5 | 969.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,401.5 | 442.0 | 3.17× faster |
| Array method: min | 3 elements | 519.5 | 163.8 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,403.5 | 442.0 | 3.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,581.5 | 812.8 | 3.18× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 771.5 | 242.5 | 3.18× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 371.3 | 116.4 | 3.19× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 801.0 | 251.0 | 3.19× faster |
| integer operator.true divide | 3 elements, int64 | 888.3 | 278.2 | 3.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,977.4 | 619.1 | 3.19× faster |
| integer operator.positive | 3 elements, int64 | 376.8 | 117.9 | 3.20× faster |
| integer operator.invert | 1,024 elements, int64 | 597.9 | 186.8 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,337.0 | 417.5 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,322.0 | 412.5 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,610.5 | 1,749.0 | 3.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,974.5 | 1,550.5 | 3.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 658.5 | 205.2 | 3.21× faster |
| Array method: max | 3 elements | 518.6 | 161.6 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,735.5 | 1,473.5 | 3.21× faster |
| in-place power | 3 elements | 460.5 | 143.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,238.5 | 1,316.0 | 3.22× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,095.1 | 340.0 | 3.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 816.5 | 253.5 | 3.22× faster |
| 3D vector negation | pre-existing rows | 370.8 | 115.1 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,424.5 | 1,062.5 | 3.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,391.5 | 431.5 | 3.22× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,557.5 | 7,611.2 | 3.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,479.0 | 458.0 | 3.23× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,250.5 | 386.5 | 3.24× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 744.5 | 230.0 | 3.24× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,385.5 | 428.0 | 3.24× faster |
| full | 1,024 elements | 989.0 | 305.5 | 3.24× faster |
| 2D vector negation | pre-existing rows | 371.1 | 114.6 | 3.24× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,365.5 | 421.3 | 3.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,565.5 | 483.0 | 3.24× faster |
| 3D vector absolute value | pre-existing rows | 398.8 | 122.9 | 3.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 820.0 | 252.5 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,365.0 | 420.0 | 3.25× faster |
| ones like | 1,024 elements | 1,360.0 | 418.4 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,131.5 | 1,270.0 | 3.25× faster |
| log10 | 1,024 elements | 9,378.4 | 2,880.8 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,559.5 | 479.0 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,951.5 | 1,213.5 | 3.26× faster |
| Arguments: searchsorted right | 512 elements | 985.8 | 302.6 | 3.26× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,344.5 | 412.5 | 3.26× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,433.0 | 439.5 | 3.26× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 845.0 | 259.0 | 3.26× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,023.2 | 926.5 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,061.0 | 1,244.5 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,230.5 | 1,602.0 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,633.0 | 1,724.5 | 3.27× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,070.7 | 327.5 | 3.27× faster |
| array equal | 3 elements | 1,277.5 | 390.3 | 3.27× faster |
| Output reuse: stack | 8 × 3, float64 | 2,320.0 | 707.3 | 3.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,437.0 | 437.5 | 3.28× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,373.0 | 418.0 | 3.28× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,065.8 | 324.3 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,323.5 | 1,619.0 | 3.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 815.5 | 248.0 | 3.29× faster |
| Array method: sum | 1,024 elements | 763.2 | 232.0 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,341.0 | 407.5 | 3.29× faster |
| cumsum | 1,024 elements | 3,854.7 | 1,170.6 | 3.29× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,007.6 | 305.5 | 3.30× faster |
| ix  | 3 elements | 1,914.8 | 580.3 | 3.30× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,525.7 | 461.7 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,537.0 | 465.0 | 3.31× faster |
| in-place power | 1,024 elements | 803.5 | 243.0 | 3.31× faster |
| full like | 1,024 elements | 1,147.7 | 347.0 | 3.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,517.0 | 458.4 | 3.31× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,167.0 | 654.4 | 3.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 681.6 | 205.8 | 3.31× faster |
| diff | 3 elements | 1,774.4 | 535.6 | 3.31× faster |
| degrees | 1,024 elements | 1,782.2 | 537.2 | 3.32× faster |
| moveaxis | 1 × 3 | 2,091.6 | 629.6 | 3.32× faster |
| Arguments: unique equal nan | 512 elements | 11,709.4 | 3,524.6 | 3.32× faster |
| Array protocol: iter | 1,024 int64 elements | 28,520.6 | 8,584.1 | 3.32× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 846.0 | 254.5 | 3.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,223.0 | 1,569.5 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,521.0 | 457.0 | 3.33× faster |
| Output reuse: fmin | 8 × 3, float64 | 701.6 | 210.8 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,918.0 | 576.0 | 3.33× faster |
| rad2deg | 1,024 elements | 1,788.4 | 536.9 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,356.0 | 407.0 | 3.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,639.0 | 1,092.0 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.0 | 439.5 | 3.34× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,088.0 | 1,224.5 | 3.34× faster |
| nanmax | 1,024 elements, finite/NaN | 2,792.3 | 836.1 | 3.34× faster |
| moveaxis | 16 × 64 | 2,111.5 | 630.6 | 3.35× faster |
| take | 3 elements | 861.9 | 257.4 | 3.35× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,586.5 | 3,459.6 | 3.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,031.0 | 1,202.0 | 3.35× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,410.4 | 718.6 | 3.35× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,326.0 | 395.0 | 3.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,444.0 | 430.0 | 3.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,849.0 | 1,145.0 | 3.36× faster |
| Arguments: take clip | 8 × 3, float64 | 1,001.0 | 297.5 | 3.36× faster |
| Output reuse: argmin | 8 × 3, float64 | 892.8 | 264.5 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,658.1 | 4,045.6 | 3.38× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,505.4 | 445.6 | 3.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.0 | 418.5 | 3.38× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,553.9 | 458.5 | 3.39× faster |
| eye | 32 × 32 | 1,492.7 | 440.3 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,655.0 | 1,667.5 | 3.39× faster |
| in-place left shift | 1,024 elements | 1,193.5 | 350.5 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,033.5 | 1,184.5 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,515.5 | 445.0 | 3.41× faster |
| trace | 1 × 3 | 995.3 | 292.2 | 3.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,680.0 | 5,483.0 | 3.41× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,624.7 | 2,236.6 | 3.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 846.0 | 248.0 | 3.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,482.5 | 434.5 | 3.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,911.2 | 560.0 | 3.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 417.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,755.0 | 1,391.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,227.5 | 1,236.5 | 3.42× faster |
| Array method: any | 3 elements | 1,125.4 | 329.1 | 3.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,914.0 | 1,144.5 | 3.42× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,503.9 | 439.5 | 3.42× faster |
| linspace: dtype=bool | 512 samples | 6,498.5 | 1,897.9 | 3.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,031.3 | 592.7 | 3.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 412.5 | 3.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 789.5 | 229.5 | 3.44× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,393.0 | 404.5 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,622.5 | 1,051.5 | 3.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,975.5 | 1,441.0 | 3.45× faster |
| linspace: dtype=int64 | 512 samples | 7,408.1 | 2,141.1 | 3.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,120.0 | 1,478.5 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,949.5 | 1,428.0 | 3.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 653.7 | 188.5 | 3.47× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,135.0 | 1,191.0 | 3.47× faster |
| isposinf | 1,024 elements | 2,158.2 | 621.2 | 3.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,457.5 | 419.5 | 3.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,884.0 | 1,401.0 | 3.49× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,430.0 | 410.0 | 3.49× faster |
| operator.left shift | 1,024 elements | 730.1 | 209.1 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,481.0 | 424.0 | 3.49× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,205.1 | 915.8 | 3.50× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 742.0 | 211.7 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 925.1 | 263.6 | 3.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,254.0 | 1,211.5 | 3.51× faster |
| rollaxis | 16 × 64 | 615.3 | 175.0 | 3.52× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,220.5 | 5,465.5 | 3.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,812.0 | 1,367.5 | 3.52× faster |
| intp | scalar 3 | 292.2 | 83.0 | 3.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,686.5 | 1,331.0 | 3.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,034.5 | 5,961.5 | 3.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,965.0 | 1,404.5 | 3.54× faster |
| int64 | scalar 3 | 290.4 | 82.1 | 3.54× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.6 | 189.5 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,518.5 | 429.0 | 3.54× faster |
| ravel multi index | 3 elements | 929.4 | 262.5 | 3.54× faster |
| rollaxis | 1 × 3 | 615.7 | 173.8 | 3.54× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 862.5 | 243.0 | 3.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,578.5 | 1,008.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,663.5 | 1,313.0 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,750.5 | 5,557.5 | 3.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,476.0 | 414.5 | 3.56× faster |
| linspace: dtype=float64 | 512 samples | 5,736.4 | 1,610.6 | 3.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 820.5 | 230.0 | 3.57× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,817.0 | 1,630.0 | 3.57× faster |
| logical or | 1,024 elements | 1,602.7 | 447.8 | 3.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,173.8 | 886.6 | 3.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,974.5 | 5,579.0 | 3.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,488.0 | 415.5 | 3.58× faster |
| integer operator.positive | 1,024 elements, int64 | 647.6 | 180.3 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,745.0 | 1,321.0 | 3.59× faster |
| Output reuse: positive | 512 × 3, float64 | 1,027.4 | 286.0 | 3.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 675.3 | 187.9 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,405.0 | 3,727.0 | 3.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,252.5 | 1,181.5 | 3.60× faster |
| Output reuse: cos | 512 × 3, float64 | 10,692.2 | 2,970.2 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,415.0 | 3,725.5 | 3.60× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,142.0 | 1,705.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,738.0 | 1,037.0 | 3.60× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,591.5 | 5,989.0 | 3.61× faster |
| sin | 1,024 elements | 6,808.9 | 1,885.7 | 3.61× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,166.5 | 1,706.5 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,556.5 | 3,750.5 | 3.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,748.5 | 7,675.0 | 3.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,995.0 | 1,381.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,341.0 | 3,684.0 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,186.5 | 6,119.0 | 3.63× faster |
| Arguments: fromiter count | 512 Python integers | 10,282.0 | 2,833.8 | 3.63× faster |
| sin out | 512 elements | 4,082.8 | 1,123.3 | 3.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,184.2 | 875.8 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,547.0 | 1,797.5 | 3.64× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,401.5 | 384.5 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,430.5 | 3,402.5 | 3.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,480.0 | 405.0 | 3.65× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,924.8 | 526.5 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,016.0 | 1,370.5 | 3.66× faster |
| cross | 1,024 × 3 | 23,469.8 | 6,410.8 | 3.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,199.0 | 1,417.5 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,234.5 | 1,426.5 | 3.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,747.0 | 1,292.0 | 3.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,646.9 | 720.1 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,701.5 | 1,279.0 | 3.68× faster |
| hstack | 1,024 elements | 1,980.6 | 537.4 | 3.69× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,924.5 | 1,336.0 | 3.69× faster |
| Output reuse: sum | 512 × 3, float64 | 9,021.1 | 2,445.8 | 3.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,518.0 | 411.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,039.0 | 1,362.5 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,321.5 | 3,327.5 | 3.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,697.5 | 1,268.5 | 3.70× faster |
| linalg.norm | 1,024 elements | 1,181.1 | 318.5 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,817.0 | 3,455.0 | 3.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,307.2 | 621.8 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,710.5 | 3,421.0 | 3.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,623.5 | 5,818.0 | 3.72× faster |
| intp | scalar 1,024 | 311.5 | 83.8 | 3.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,162.5 | 1,118.5 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,743.0 | 1,274.0 | 3.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,429.4 | 383.6 | 3.73× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,420.8 | 381.2 | 3.73× faster |
| cos | 1,024 elements | 7,613.9 | 2,042.8 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,961.0 | 1,331.0 | 3.73× faster |
| around | 1,024 elements | 1,370.4 | 367.5 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,426.5 | 3,330.5 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,455.0 | 1,730.0 | 3.73× faster |
| int64 | scalar 1,024 | 304.0 | 81.4 | 3.73× faster |
| linspace: endpoint=False | 512 samples | 4,744.5 | 1,269.0 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,958.0 | 3,461.0 | 3.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,097.5 | 1,360.0 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,788.5 | 1,542.0 | 3.75× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,469.1 | 391.3 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,729.0 | 1,259.0 | 3.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,752.5 | 1,264.0 | 3.76× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,199.0 | 318.7 | 3.76× faster |
| Output reuse: equal | 8 × 3, float64 | 640.3 | 170.0 | 3.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,999.5 | 5,309.5 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,202.8 | 319.3 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,834.5 | 1,548.5 | 3.77× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,463.1 | 387.7 | 3.77× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,014.5 | 268.5 | 3.78× faster |
| fromiter | 1,024 elements | 19,755.1 | 5,224.8 | 3.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,594.0 | 1,215.0 | 3.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,928.0 | 509.5 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,837.5 | 1,542.5 | 3.78× faster |
| argwhere | 1,024 elements | 5,323.4 | 1,406.6 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,132.0 | 1,355.5 | 3.79× faster |
| Output reuse: sin | 512 × 3, float64 | 10,384.5 | 2,741.0 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,492.0 | 393.5 | 3.79× faster |
| Arguments: index range | 8 × 3, float64 | 2,384.2 | 627.3 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,760.0 | 1,251.5 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,422.5 | 374.0 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,341.0 | 3,236.5 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,673.0 | 3,316.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,839.0 | 3,097.5 | 3.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,048.0 | 535.0 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,675.0 | 3,310.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,219.5 | 3,704.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,107.0 | 3,146.0 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,118.5 | 3,408.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,800.5 | 3,060.0 | 3.86× faster |
| Output reuse: tan | 512 × 3, float64 | 11,142.2 | 2,888.5 | 3.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,894.5 | 1,519.5 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,511.0 | 3,737.5 | 3.88× faster |
| identity | 2 × 2 | 1,420.6 | 365.8 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 837.3 | 215.4 | 3.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 864.0 | 222.2 | 3.89× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,408.3 | 876.2 | 3.89× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 620.4 | 159.4 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,686.5 | 1,204.0 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,449.0 | 371.0 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,325.5 | 1,363.5 | 3.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 854.6 | 218.1 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 873.4 | 222.7 | 3.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,263.5 | 1,342.0 | 3.92× faster |
| Output reuse: less | 8 × 3, float64 | 666.2 | 169.5 | 3.93× faster |
| outer | 1,024 elements | 12,110.2 | 3,080.9 | 3.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,007.0 | 1,273.0 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,181.5 | 1,062.5 | 3.94× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,535.0 | 390.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,554.5 | 3,693.5 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 962.1 | 243.9 | 3.94× faster |
| expand dims | 3 elements | 1,276.4 | 323.3 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 862.5 | 218.4 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,420.5 | 3,649.5 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,638.0 | 2,943.0 | 3.95× faster |
| expand dims | 1,024 elements | 1,279.4 | 323.2 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,143.0 | 3,066.5 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,011.0 | 3,033.0 | 3.96× faster |
| stack | 3 elements | 1,950.4 | 492.3 | 3.96× faster |
| Array protocol: iter | 3 int64 elements | 572.8 | 144.5 | 3.96× faster |
| linspace: retstep=True | 512 samples | 5,339.7 | 1,345.0 | 3.97× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,076.0 | 271.0 | 3.97× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,033.0 | 1,015.5 | 3.97× faster |
| Output reuse: not equal | 8 × 3, float64 | 671.2 | 168.7 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 870.4 | 218.7 | 3.98× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,321.0 | 1,084.5 | 3.98× faster |
| Output reuse: greater equal | 8 × 3, float64 | 684.3 | 171.7 | 3.99× faster |
| Output reuse: greater | 8 × 3, float64 | 672.2 | 168.6 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 875.5 | 219.2 | 3.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,788.5 | 1,697.5 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,646.0 | 3,410.5 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,330.5 | 332.5 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,947.0 | 1,235.0 | 4.01× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,168.0 | 1,040.0 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,825.0 | 3,443.0 | 4.02× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,564.1 | 637.7 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 860.9 | 213.5 | 4.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,972.7 | 983.9 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 879.8 | 217.8 | 4.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,751.0 | 1,423.5 | 4.04× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,386.1 | 1,332.9 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 887.8 | 219.4 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 892.9 | 220.6 | 4.05× faster |
| broadcast shapes | 1,024 elements | 1,125.6 | 277.7 | 4.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,098.7 | 1,010.8 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,250.5 | 1,294.0 | 4.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,135.5 | 1,265.0 | 4.06× faster |
| ceil | 3 elements | 629.3 | 155.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,072.0 | 1,001.5 | 4.07× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 852.7 | 209.4 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,766.5 | 1,659.5 | 4.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,955.9 | 970.1 | 4.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,703.0 | 4,821.5 | 4.09× faster |
| 3D vector addition | indexed row, tuple as right operand | 917.8 | 224.5 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,780.5 | 3,370.0 | 4.09× faster |
| amin | 1,024 elements | 1,448.2 | 353.8 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,162.2 | 283.6 | 4.10× faster |
| broadcast shapes | 3 elements | 1,140.4 | 278.2 | 4.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,122.0 | 1,249.5 | 4.10× faster |
| Output reuse: less equal | 8 × 3, float64 | 673.7 | 164.3 | 4.10× faster |
| amax | 1,024 elements | 1,425.9 | 347.6 | 4.10× faster |
| 3D vector addition | indexed row, tuple as left operand | 905.9 | 220.6 | 4.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,767.0 | 1,403.5 | 4.11× faster |
| full | 3 elements | 709.4 | 172.3 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,821.0 | 3,355.5 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,819.0 | 2,383.3 | 4.12× faster |
| clip | 1,024 elements | 2,402.6 | 582.3 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,011.0 | 969.0 | 4.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,216.5 | 1,258.5 | 4.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,469.0 | 354.0 | 4.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,584.5 | 1,345.5 | 4.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.5 | 1,252.5 | 4.15× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 745.5 | 179.5 | 4.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,809.0 | 917.0 | 4.15× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 899.5 | 216.4 | 4.16× faster |
| meshgrid | two 32-element vectors | 11,927.8 | 2,868.1 | 4.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,251.5 | 1,261.0 | 4.16× faster |
| tan | 1,024 elements | 8,149.6 | 1,956.1 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,184.7 | 284.3 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,361.0 | 566.5 | 4.17× faster |
| full like | 3 elements | 896.3 | 215.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,279.5 | 1,026.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,252.0 | 1,245.5 | 4.22× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,226.0 | 764.5 | 4.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,367.5 | 1,271.5 | 4.22× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,205.7 | 285.5 | 4.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,694.5 | 1,346.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,734.0 | 1,826.5 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 896.3 | 211.5 | 4.24× faster |
| round | 1,024 elements | 1,370.4 | 322.6 | 4.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,867.0 | 1,380.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,596.5 | 607.5 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,219.0 | 987.0 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,475.0 | 577.5 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,858.0 | 1,599.5 | 4.29× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,790.2 | 417.5 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,584.0 | 601.5 | 4.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,274.0 | 994.0 | 4.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,104.1 | 954.3 | 4.30× faster |
| Output reuse: std | 512 × 3, float64 | 30,739.7 | 7,131.4 | 4.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,364.0 | 1,243.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,394.0 | 554.5 | 4.32× faster |
| array | 1,024 elements | 30,520.6 | 7,064.7 | 4.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,810.2 | 418.6 | 4.32× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,484.0 | 343.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,570.5 | 594.0 | 4.33× faster |
| identity | 32 × 32 | 1,945.1 | 448.7 | 4.33× faster |
| repeat | 3 elements | 846.3 | 195.1 | 4.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,370.0 | 1,234.5 | 4.35× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,477.5 | 339.5 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,490.0 | 571.5 | 4.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,565.0 | 359.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,491.0 | 570.0 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 594.5 | 4.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,194.5 | 273.0 | 4.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,394.0 | 1,003.5 | 4.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,763.5 | 1,772.5 | 4.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,629.0 | 5,144.5 | 4.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,421.5 | 550.0 | 4.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,421.0 | 5,316.0 | 4.41× faster |
| Output reuse: var | 512 × 3, float64 | 29,703.8 | 6,737.3 | 4.41× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,860.8 | 421.5 | 4.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,527.5 | 5,100.5 | 4.42× faster |
| take | 1,024 elements | 2,898.9 | 656.1 | 4.42× faster |
| in-place bitwise and | 1,024 elements | 1,140.5 | 258.0 | 4.42× faster |
| 2D vector addition | existing row, tuple as right operand | 679.1 | 153.6 | 4.42× faster |
| Output reuse: right shift | 8 × 3, int64 | 736.5 | 166.5 | 4.42× faster |
| Output reuse: take | 512 × 3, float64 | 3,688.3 | 831.9 | 4.43× faster |
| Array method: any | 1,024 elements | 1,467.6 | 329.7 | 4.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,159.4 | 2,730.3 | 4.45× faster |
| positive | 1,024 elements | 833.9 | 187.1 | 4.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 728.7 | 163.4 | 4.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,900.9 | 6,928.6 | 4.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,280.0 | 1,183.0 | 4.46× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,580.1 | 1,249.5 | 4.47× faster |
| Arguments: std correction | 512 × 3, float64 | 30,793.7 | 6,893.2 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,603.5 | 5,281.5 | 4.47× faster |
| ravel multi index | 1,024 elements | 5,667.4 | 1,268.0 | 4.47× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,492.0 | 557.5 | 4.47× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,155.7 | 705.9 | 4.47× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,869.3 | 417.6 | 4.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,042.5 | 902.5 | 4.48× faster |
| interp | 1,024 elements | 7,270.9 | 1,618.8 | 4.49× faster |
| integer power | 1,024 elements, int64 | 2,361.1 | 525.4 | 4.49× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,532.0 | 563.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,532.5 | 563.0 | 4.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,913.5 | 6,872.1 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,512.0 | 336.0 | 4.50× faster |
| vecdot | 3 elements | 703.3 | 156.2 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,116.0 | 5,130.5 | 4.51× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,495.0 | 331.5 | 4.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.5 | 342.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,594.5 | 1,235.5 | 4.53× faster |
| broadcast to | 3 elements | 2,086.9 | 460.6 | 4.53× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,200.8 | 485.6 | 4.53× faster |
| linalg.det | 32 × 32 | 9,759.3 | 2,147.8 | 4.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,572.0 | 4,963.0 | 4.55× faster |
| in-place bitwise xor | 1,024 elements | 1,194.0 | 262.5 | 4.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,224.0 | 5,105.0 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,646.0 | 581.5 | 4.55× faster |
| Array protocol: repr | 1,024 int64 elements | 30,121.5 | 6,607.1 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,647.5 | 580.0 | 4.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,480.0 | 324.0 | 4.57× faster |
| Output reuse: radians | 512 × 3, float64 | 2,404.1 | 526.2 | 4.57× faster |
| integer pow | 1,024 elements, int64 | 2,404.2 | 525.8 | 4.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,777.5 | 4,980.0 | 4.57× faster |
| determinant | 32 × 32 | 9,810.4 | 2,144.3 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,679.0 | 585.0 | 4.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,785.0 | 1,262.5 | 4.58× faster |
| broadcast to | 1,024 elements | 2,111.9 | 460.8 | 4.58× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,597.5 | 566.5 | 4.59× faster |
| Arguments: var correction | 512 × 3, float64 | 29,920.1 | 6,521.7 | 4.59× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,546.5 | 555.0 | 4.59× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,116.3 | 6,558.2 | 4.59× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,406.5 | 524.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,410.5 | 523.5 | 4.60× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,837.2 | 6,475.5 | 4.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 679.2 | 147.4 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,712.0 | 588.5 | 4.61× faster |
| in-place bitwise or | 1,024 elements | 1,176.5 | 254.5 | 4.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,482.0 | 320.5 | 4.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,539.0 | 549.0 | 4.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 313.5 | 4.63× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 759.6 | 164.2 | 4.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,161.5 | 251.0 | 4.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,058.0 | 876.0 | 4.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 755.2 | 163.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,693.0 | 581.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,738.5 | 590.0 | 4.64× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,518.5 | 327.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,529.0 | 544.5 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,238.5 | 5,863.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,711.5 | 582.5 | 4.65× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 678.3 | 145.7 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,543.5 | 546.0 | 4.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,865.5 | 1,043.5 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,912.0 | 410.0 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,598.0 | 557.0 | 4.66× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,527.5 | 970.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,586.0 | 339.5 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,486.0 | 318.0 | 4.67× faster |
| 3D vector addition | existing row, tuple as right operand | 713.1 | 152.6 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,485.0 | 1,173.5 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,948.0 | 844.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,496.5 | 532.5 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,636.0 | 5,892.5 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,075.5 | 5,553.5 | 4.70× faster |
| integer operator.power | 1,024 elements, int64 | 2,416.9 | 514.2 | 4.70× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,588.5 | 550.5 | 4.70× faster |
| Output reuse: left shift | 8 × 3, int64 | 764.0 | 162.3 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 682.5 | 144.8 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,693.0 | 571.0 | 4.72× faster |
| fabs | 1,024 elements | 1,756.1 | 371.8 | 4.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,511.0 | 955.0 | 4.72× faster |
| 2D vector subtraction | existing row, tuple as right operand | 673.6 | 142.5 | 4.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,076.0 | 1,285.0 | 4.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,880.0 | 1,243.5 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,584.5 | 546.5 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,530.0 | 534.5 | 4.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,170.5 | 880.0 | 4.74× faster |
| repeat | 1,024 elements | 2,830.9 | 597.3 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,533.0 | 534.0 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,286.0 | 5,539.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,696.0 | 1,200.0 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,522.5 | 1,374.0 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,184.0 | 1,301.0 | 4.75× faster |
| prod | 1,024 elements | 2,332.8 | 490.7 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,720.0 | 571.5 | 4.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,852.5 | 1,019.0 | 4.76× faster |
| 3D vector addition | existing row, tuple as left operand | 715.4 | 149.8 | 4.78× faster |
| 2D vector addition | existing row, tuple as left operand | 708.0 | 148.1 | 4.78× faster |
| interp.unordered | 1,024 elements | 61,596.1 | 12,882.8 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,642.5 | 552.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,472.0 | 1,143.5 | 4.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 316.5 | 4.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,052.7 | 636.3 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,648.0 | 551.5 | 4.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,011.2 | 626.8 | 4.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.5 | 240.0 | 4.81× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,372.7 | 492.7 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as left operand | 707.1 | 146.8 | 4.82× faster |
| Output reuse: mean | 512 × 3, float64 | 11,790.5 | 2,447.3 | 4.82× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,525.0 | 316.5 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,792.5 | 1,202.0 | 4.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,616.5 | 957.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,688.5 | 557.0 | 4.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,387.5 | 907.5 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,720.0 | 562.5 | 4.84× faster |
| count nonzero | 1,024 elements | 791.4 | 163.5 | 4.84× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,566.5 | 530.0 | 4.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 711.5 | 146.8 | 4.85× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,016.7 | 828.6 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,599.5 | 535.5 | 4.85× faster |
| bincount | 1,024 elements | 1,352.7 | 278.6 | 4.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,206.5 | 248.0 | 4.86× faster |
| Output reuse: stack | 512 × 3, float64 | 7,273.1 | 1,494.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,603.0 | 534.0 | 4.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,176.0 | 241.0 | 4.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,621.0 | 537.0 | 4.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,101.5 | 1,250.0 | 4.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,581.5 | 528.5 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,428.0 | 497.0 | 4.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,447.0 | 500.5 | 4.89× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,641.7 | 1,562.8 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,864.0 | 1,198.5 | 4.89× faster |
| where | 3 elements | 859.8 | 175.6 | 4.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,537.0 | 517.5 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 718.5 | 146.5 | 4.90× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,205.0 | 245.5 | 4.91× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,713.0 | 552.0 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.5 | 517.0 | 4.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,822.5 | 979.0 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as right operand | 708.2 | 143.7 | 4.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,998.0 | 1,216.0 | 4.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,281.0 | 1,676.5 | 4.94× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,620.5 | 530.5 | 4.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,067.0 | 216.0 | 4.94× faster |
| matmul | 3 elements | 809.4 | 163.8 | 4.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,751.5 | 1,161.5 | 4.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,486.0 | 1,711.5 | 4.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,686.0 | 541.5 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 738.3 | 148.8 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 732.6 | 147.6 | 4.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 688.3 | 138.6 | 4.97× faster |
| indices | 32 × 32 | 3,194.1 | 642.8 | 4.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,571.0 | 4,536.0 | 4.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,860.2 | 574.3 | 4.98× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,568.0 | 515.5 | 4.98× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,630.0 | 527.5 | 4.99× faster |
| array split | 1,024 elements | 5,840.6 | 1,171.4 | 4.99× faster |
| nonzero | 1,024 elements | 2,941.2 | 588.1 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,248.0 | 249.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,540.0 | 507.5 | 5.00× faster |
| flatnonzero | 1,024 elements | 3,373.8 | 673.9 | 5.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,362.0 | 4,465.5 | 5.01× faster |
| unique: return index | 512 elements | 15,135.5 | 3,019.7 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,803.0 | 559.0 | 5.01× faster |
| outer | 3 elements | 1,749.0 | 348.7 | 5.02× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,476.0 | 493.5 | 5.02× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,995.5 | 796.0 | 5.02× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,702.5 | 537.5 | 5.03× faster |
| Array method: sum | 3 elements | 512.6 | 101.9 | 5.03× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,679.8 | 2,716.7 | 5.04× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,477.5 | 491.5 | 5.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,056.5 | 4,374.5 | 5.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,139.0 | 4,388.5 | 5.04× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,651.5 | 525.5 | 5.05× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,660.0 | 526.5 | 5.05× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,651.5 | 524.5 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,713.0 | 536.5 | 5.06× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,748.5 | 543.5 | 5.06× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,066.0 | 1,199.5 | 5.06× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,396.5 | 276.0 | 5.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,884.5 | 4,521.0 | 5.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,408.0 | 4,425.5 | 5.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,632.5 | 4,469.5 | 5.06× faster |
| split | 1,024 elements | 6,409.4 | 1,264.8 | 5.07× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,358.5 | 268.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,510.0 | 495.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,636.0 | 1,111.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,466.0 | 486.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,609.0 | 513.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,738.0 | 1,128.0 | 5.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,841.2 | 754.9 | 5.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,710.0 | 4,462.5 | 5.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,810.0 | 1,141.5 | 5.09× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,217.0 | 239.0 | 5.09× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,263.1 | 1,033.4 | 5.09× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,768.4 | 739.6 | 5.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,756.5 | 1,129.5 | 5.10× faster |
| array split | 3 elements | 5,166.6 | 1,011.9 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,831.0 | 1,140.0 | 5.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,815.5 | 939.5 | 5.13× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,562.0 | 498.5 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,487.5 | 1,067.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,142.5 | 999.0 | 5.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,335.6 | 1,035.2 | 5.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,670.0 | 1,294.0 | 5.15× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 720.3 | 139.6 | 5.16× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,244.0 | 241.0 | 5.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,714.0 | 912.5 | 5.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,011.0 | 968.5 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,711.5 | 524.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,345.5 | 1,033.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,517.5 | 486.0 | 5.18× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,463.5 | 282.5 | 5.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,481.5 | 478.0 | 5.19× faster |
| searchsorted | 3 elements | 872.4 | 166.7 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,707.5 | 517.0 | 5.24× faster |
| meshgrid | two 3-element vectors | 10,700.1 | 2,041.9 | 5.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,726.5 | 1,091.5 | 5.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,773.5 | 909.5 | 5.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,664.0 | 507.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,021.5 | 194.0 | 5.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,771.9 | 714.8 | 5.28× faster |
| sinh | 1,024 elements | 13,908.6 | 2,635.2 | 5.28× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,241.0 | 235.0 | 5.28× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,993.9 | 1,702.2 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,616.0 | 495.0 | 5.28× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,074.5 | 203.0 | 5.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,097.0 | 1,151.5 | 5.29× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,062.0 | 200.5 | 5.30× faster |
| arctan2 | 1,024 elements | 16,676.0 | 3,146.0 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,930.0 | 1,118.5 | 5.30× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,386.5 | 261.5 | 5.30× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,348.9 | 819.8 | 5.30× faster |
| zeros like: dtype=bool | 8 elements | 1,089.8 | 205.3 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,793.5 | 1,091.0 | 5.31× faster |
| deg2rad | 1,024 elements | 1,776.5 | 333.4 | 5.33× faster |
| split | 3 elements | 5,695.5 | 1,067.8 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,780.0 | 1,083.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,238.5 | 232.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,276.5 | 239.0 | 5.34× faster |
| around | 3 elements | 952.8 | 178.3 | 5.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,835.2 | 530.0 | 5.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,361.5 | 7,731.0 | 5.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,302.0 | 1,736.5 | 5.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,429.0 | 266.5 | 5.36× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,236.0 | 230.5 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,613.5 | 487.0 | 5.37× faster |
| radians | 1,024 elements | 1,776.5 | 330.6 | 5.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,397.5 | 445.5 | 5.38× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,009.5 | 187.0 | 5.40× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,280.5 | 237.0 | 5.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,078.5 | 199.5 | 5.41× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,315.7 | 426.0 | 5.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,640.0 | 485.5 | 5.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,688.5 | 493.5 | 5.45× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,545.5 | 467.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,669.0 | 1,039.5 | 5.45× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,630.9 | 1,757.2 | 5.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,892.5 | 890.5 | 5.49× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,751.5 | 500.5 | 5.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,287.0 | 234.0 | 5.50× faster |
| Array method: mean | 1,024 elements | 2,395.5 | 434.6 | 5.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,316.0 | 1,690.0 | 5.51× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,515.5 | 274.5 | 5.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,660.0 | 481.5 | 5.52× faster |
| integer operator.matmul | 3 elements, int64 | 794.9 | 143.8 | 5.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,827.7 | 691.9 | 5.53× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,023.5 | 185.0 | 5.53× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,480.0 | 267.0 | 5.54× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,690.5 | 484.5 | 5.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,532.5 | 455.5 | 5.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,526.5 | 452.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,050.0 | 902.5 | 5.60× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,799.5 | 7,283.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,624.0 | 467.0 | 5.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,692.5 | 477.5 | 5.64× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,411.5 | 427.0 | 5.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,062.5 | 895.0 | 5.66× faster |
| argsort | 3 elements, non-monotonic | 1,152.4 | 203.7 | 5.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,896.0 | 1,218.5 | 5.66× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,272.5 | 753.8 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,607.5 | 460.0 | 5.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,937.0 | 870.6 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,576.0 | 453.5 | 5.68× faster |
| Arguments: interp period | 8 elements | 9,719.2 | 1,708.6 | 5.69× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,746.6 | 833.8 | 5.69× faster |
| zeros like: dtype=int | 8 elements | 1,087.5 | 190.9 | 5.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,905.5 | 860.0 | 5.70× faster |
| zeros like: dtype=float | 8 elements | 1,091.9 | 191.2 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,547.5 | 795.0 | 5.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,244.5 | 915.0 | 5.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,089.9 | 3,675.4 | 5.74× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,611.5 | 454.5 | 5.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,948.0 | 1,208.5 | 5.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,518.0 | 437.0 | 5.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,547.5 | 789.0 | 5.76× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,663.0 | 462.0 | 5.76× faster |
| interp.periodic | 3 elements | 8,888.4 | 1,541.8 | 5.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,455.5 | 425.5 | 5.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,964.5 | 860.0 | 5.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,478.5 | 947.5 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 1,187.9 | 204.9 | 5.80× faster |
| Output reuse: round | 8 × 3, float64 | 950.8 | 164.0 | 5.80× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,425.7 | 416.9 | 5.82× faster |
| isclose | 1,024 elements | 16,419.8 | 2,821.3 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,064.5 | 868.5 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,526.5 | 432.5 | 5.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,613.0 | 447.0 | 5.85× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,424.0 | 243.5 | 5.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,618.0 | 446.5 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,254.0 | 892.5 | 5.89× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,544.5 | 432.0 | 5.89× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,560.4 | 2,126.5 | 5.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,594.0 | 438.0 | 5.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,419.0 | 915.0 | 5.92× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,609.6 | 1,618.3 | 5.94× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,389.5 | 402.0 | 5.94× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,485.0 | 417.5 | 5.95× faster |
| in-place right shift | 3 elements | 875.5 | 147.0 | 5.96× faster |
| operator.matmul | 3 elements | 769.0 | 129.1 | 5.96× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,589.6 | 2,112.1 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,489.0 | 1,087.0 | 5.97× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,465.5 | 413.0 | 5.97× faster |
| in-place bitwise or | 3 elements | 866.5 | 145.0 | 5.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,637.5 | 441.0 | 5.98× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,502.0 | 251.0 | 5.98× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,554.5 | 426.5 | 5.99× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,429.0 | 238.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 883.5 | 147.0 | 6.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,522.5 | 419.0 | 6.02× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,473.5 | 410.5 | 6.03× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,419.5 | 234.5 | 6.05× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,374.0 | 557.2 | 6.06× faster |
| in-place bitwise and | 3 elements | 885.0 | 146.0 | 6.06× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,583.5 | 425.5 | 6.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,044.4 | 994.5 | 6.08× faster |
| argmax | 3 elements | 908.7 | 149.5 | 6.08× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 969.6 | 159.5 | 6.08× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,112.7 | 1,991.9 | 6.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,307.8 | 3,004.6 | 6.09× faster |
| argmin | 3 elements | 907.3 | 148.5 | 6.11× faster |
| zeros like: dtype=float | 512 elements | 1,373.2 | 224.7 | 6.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,440.5 | 1,053.5 | 6.11× faster |
| in-place left shift | 3 elements | 906.0 | 148.0 | 6.12× faster |
| zeros like: dtype=int | 512 elements | 1,386.6 | 226.5 | 6.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,685.5 | 438.0 | 6.13× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,636.7 | 430.0 | 6.13× faster |
| ones like | 3 elements | 1,060.0 | 172.2 | 6.16× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,367.0 | 384.5 | 6.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,379.0 | 386.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,376.0 | 385.5 | 6.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,738.0 | 1,417.4 | 6.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,432.5 | 394.5 | 6.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,456.0 | 397.0 | 6.19× faster |
| Array method: mean | 3 elements | 1,979.8 | 319.9 | 6.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,994.5 | 807.0 | 6.19× faster |
| 2D vector cross product | pre-existing rows | 445.2 | 71.9 | 6.19× faster |
| in-place mod | 3 elements | 895.0 | 144.5 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,558.5 | 412.5 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,053.5 | 814.5 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,588.5 | 416.5 | 6.21× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,517.0 | 403.5 | 6.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,121.5 | 658.5 | 6.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,530.0 | 244.0 | 6.27× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,204.8 | 351.5 | 6.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,003.8 | 478.5 | 6.28× faster |
| ptp | 3 elements | 2,064.1 | 328.8 | 6.28× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,675.9 | 426.2 | 6.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,027.0 | 799.0 | 6.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,075.5 | 805.0 | 6.30× faster |
| inner | 3 elements | 734.8 | 116.0 | 6.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,016.0 | 1,105.5 | 6.35× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,065.4 | 10,667.6 | 6.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,441.0 | 693.5 | 6.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,106.5 | 1,107.0 | 6.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,706.5 | 1,354.0 | 6.43× faster |
| Array method: all | 3 elements | 1,145.5 | 177.3 | 6.46× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,912.5 | 10,647.7 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,942.5 | 1,378.0 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,026.0 | 1,370.5 | 6.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,922.5 | 1,353.5 | 6.59× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,762.7 | 267.3 | 6.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,909.5 | 1,349.5 | 6.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,686.5 | 1,315.0 | 6.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,993.5 | 603.5 | 6.62× faster |
| hstack | 3 elements | 1,265.3 | 190.5 | 6.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,008.0 | 1,053.0 | 6.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,792.5 | 1,317.0 | 6.68× faster |
| round | 3 elements | 896.3 | 133.8 | 6.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,465.6 | 666.3 | 6.70× faster |
| sum | 1,024 elements | 1,598.6 | 236.1 | 6.77× faster |
| tile | 1,024 elements | 2,969.7 | 437.8 | 6.78× faster |
| cumsum | 3 elements | 1,267.3 | 186.7 | 6.79× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,934.0 | 1,161.0 | 6.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,430.5 | 355.5 | 6.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,839.5 | 1,291.0 | 6.85× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,470.7 | 1,962.5 | 6.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,708.7 | 4,178.2 | 6.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,938.5 | 1,151.5 | 6.89× faster |
| Output reuse: all | 512 × 3, float64 | 8,528.0 | 1,236.0 | 6.90× faster |
| mod | 1,024 elements | 8,082.3 | 1,168.5 | 6.92× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,092.2 | 8,942.7 | 6.94× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,632.5 | 1,524.6 | 6.97× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,423.7 | 203.4 | 7.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,882.4 | 268.0 | 7.02× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,711.3 | 528.2 | 7.03× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,757.7 | 959.7 | 7.04× faster |
| Output reuse: amin | 512 × 3, float64 | 18,934.6 | 2,675.2 | 7.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,025.5 | 567.5 | 7.09× faster |
| Output reuse: sum | 8 × 3, float64 | 1,941.0 | 272.8 | 7.12× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,512.3 | 773.5 | 7.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,001.0 | 1,682.5 | 7.13× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,939.4 | 8,773.4 | 7.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,074.5 | 567.5 | 7.18× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,745.5 | 2,464.0 | 7.20× faster |
| indices | 2 × 2 | 2,270.1 | 315.1 | 7.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,770.6 | 245.4 | 7.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,553.0 | 353.0 | 7.23× faster |
| remainder | 1,024 elements | 8,452.1 | 1,168.6 | 7.23× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,335.0 | 322.5 | 7.24× faster |
| linspace | 1,024 elements | 5,493.2 | 758.2 | 7.25× faster |
| ones | 3 elements | 794.1 | 109.3 | 7.27× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,357.0 | 324.0 | 7.27× faster |
| zeros like | 1,024 elements | 1,331.1 | 182.2 | 7.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,379.5 | 324.5 | 7.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,211.0 | 297.0 | 7.44× faster |
| diagflat | 32 elements | 4,100.7 | 549.8 | 7.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,253.0 | 301.5 | 7.47× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,567.2 | 608.6 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,430.0 | 322.0 | 7.55× faster |
| Output reuse: take | 8 × 3, float64 | 1,552.0 | 205.0 | 7.57× faster |
| clip | 3 elements | 1,717.7 | 225.5 | 7.62× faster |
| random.uniform | 3 elements | 1,672.6 | 217.9 | 7.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,099.3 | 2,617.1 | 7.68× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,036.0 | 395.0 | 7.69× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,256.0 | 293.5 | 7.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,476.5 | 321.5 | 7.70× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,748.3 | 615.7 | 7.71× faster |
| diagflat | 3 elements | 3,597.0 | 465.5 | 7.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,618.0 | 338.5 | 7.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,982.0 | 384.5 | 7.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,478.0 | 319.0 | 7.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,106.5 | 398.5 | 7.80× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,101.7 | 2,575.3 | 7.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,447.0 | 313.0 | 7.82× faster |
| nansum | 1,024 elements, finite/NaN | 6,862.1 | 877.4 | 7.82× faster |
| Output reuse: prod | 8 × 3, float64 | 1,872.1 | 239.0 | 7.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,592.0 | 330.5 | 7.84× faster |
| 3D vector dot product | pre-existing rows | 545.9 | 69.2 | 7.89× faster |
| 2D vector dot product | pre-existing rows | 544.6 | 69.0 | 7.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,728.5 | 345.5 | 7.90× faster |
| isneginf | 3 elements | 1,220.2 | 154.4 | 7.90× faster |
| Output reuse: all | 8 × 3, float64 | 1,918.0 | 242.5 | 7.91× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,627.5 | 2,728.5 | 7.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,922.5 | 368.5 | 7.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,419.5 | 304.0 | 7.96× faster |
| dot | 3 elements | 545.2 | 68.1 | 8.01× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,059.0 | 631.6 | 8.01× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,757.6 | 218.4 | 8.05× faster |
| Output reuse: amin | 8 × 3, float64 | 2,124.7 | 264.0 | 8.05× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,540.0 | 315.5 | 8.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,994.5 | 985.0 | 8.12× faster |
| Output reuse: amax | 8 × 3, float64 | 2,120.3 | 261.2 | 8.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,426.0 | 298.5 | 8.13× faster |
| Arguments: unique options | 512 elements | 31,850.0 | 3,916.9 | 8.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,564.0 | 315.0 | 8.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,359.0 | 289.5 | 8.15× faster |
| any | 3 elements | 1,745.8 | 214.1 | 8.15× faster |
| var | 1,024 elements | 10,709.6 | 1,313.2 | 8.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,304.0 | 282.5 | 8.16× faster |
| std | 1,024 elements | 11,190.9 | 1,371.6 | 8.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,961.4 | 4,031.7 | 8.18× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,279.0 | 3,333.5 | 8.18× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,553.5 | 312.0 | 8.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,799.5 | 342.0 | 8.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,292.0 | 400.5 | 8.22× faster |
| Output reuse: amax | 512 × 3, float64 | 18,920.4 | 2,292.2 | 8.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,257.0 | 394.5 | 8.26× faster |
| Output reuse: any | 8 × 3, float64 | 1,934.2 | 233.4 | 8.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,454.0 | 175.1 | 8.30× faster |
| prod | 3 elements | 1,246.6 | 149.7 | 8.33× faster |
| zeros like | 3 elements | 988.5 | 118.2 | 8.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,124.5 | 373.0 | 8.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,730.0 | 1,877.0 | 8.38× faster |
| operator.divmod | 1,024 elements | 10,304.0 | 1,227.3 | 8.40× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,804.5 | 214.4 | 8.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,975.0 | 352.5 | 8.44× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,741.4 | 1,035.5 | 8.44× faster |
| integer divmod | 1,024 elements, int64 | 10,199.7 | 1,206.2 | 8.46× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,566.5 | 303.5 | 8.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,001.5 | 354.5 | 8.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,074.0 | 597.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,043.5 | 358.0 | 8.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,728.6 | 555.9 | 8.51× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,612.5 | 307.0 | 8.51× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,469.5 | 290.0 | 8.52× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,247.1 | 2,372.7 | 8.53× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,399.5 | 281.0 | 8.54× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,265.5 | 148.1 | 8.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,427.0 | 284.0 | 8.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,396.0 | 280.0 | 8.56× faster |
| mean | 1,024 elements | 2,639.8 | 307.8 | 8.58× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 312.5 | 8.67× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,403.5 | 3,386.5 | 8.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,862.0 | 556.5 | 8.74× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,429.0 | 277.5 | 8.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,321.5 | 377.5 | 8.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,197.0 | 363.0 | 8.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,324.5 | 1,740.0 | 8.81× faster |
| Output reuse: prod | 512 × 3, float64 | 8,731.5 | 989.3 | 8.83× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,062.2 | 572.6 | 8.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,545.5 | 287.5 | 8.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,125.4 | 2,949.8 | 8.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 2,170.0 | 243.5 | 8.91× faster |
| linspace: dtype=int64 | 8 samples | 5,886.8 | 655.8 | 8.98× faster |
| cumprod | 3 elements | 1,260.7 | 139.8 | 9.02× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,585.0 | 286.0 | 9.04× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,255.5 | 249.0 | 9.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,601.0 | 287.0 | 9.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,270.8 | 580.2 | 9.08× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,754.9 | 192.3 | 9.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,323.5 | 254.0 | 9.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,635.5 | 288.0 | 9.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,826.9 | 2,269.7 | 9.18× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,287.0 | 249.0 | 9.18× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,190.5 | 347.0 | 9.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,961.5 | 322.0 | 9.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,924.0 | 317.0 | 9.22× faster |
| unique: return index | 8 elements | 5,217.4 | 565.1 | 9.23× faster |
| determinant | 3 × 3 | 2,429.8 | 262.3 | 9.26× faster |
| 2D vector squared length | pre-existing rows | 590.4 | 63.7 | 9.27× faster |
| 3D vector squared length | pre-existing rows | 590.3 | 63.4 | 9.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,187.1 | 2,149.5 | 9.39× faster |
| squared length | 3 elements | 593.7 | 63.0 | 9.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,343.0 | 3,004.5 | 9.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,309.3 | 2,152.6 | 9.43× faster |
| linalg.det | 3 × 3 | 2,488.0 | 262.6 | 9.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,824.0 | 614.5 | 9.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,484.0 | 575.5 | 9.53× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,321.0 | 242.5 | 9.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,387.0 | 353.0 | 9.59× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,818.0 | 188.2 | 9.66× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,407.5 | 971.9 | 9.68× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,333.0 | 241.0 | 9.68× faster |
| linspace: dtype=bool | 8 samples | 5,503.1 | 567.7 | 9.69× faster |
| linspace: dtype=float64 | 8 samples | 4,970.3 | 511.3 | 9.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,422.0 | 248.0 | 9.77× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,129.9 | 626.9 | 9.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,501.0 | 255.0 | 9.81× faster |
| any | 1,024 elements | 2,095.2 | 213.6 | 9.81× faster |
| linspace: endpoint=False | 8 samples | 3,937.0 | 400.3 | 9.84× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,259.8 | 526.6 | 9.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,476.0 | 245.0 | 10.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,749.5 | 271.5 | 10.13× faster |
| isposinf | 3 elements | 1,552.1 | 153.1 | 10.14× faster |
| allclose | 1,024 elements | 18,509.3 | 1,811.4 | 10.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,119.5 | 305.0 | 10.23× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,784.2 | 174.4 | 10.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,193.0 | 311.5 | 10.25× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,988.1 | 192.3 | 10.34× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,798.9 | 265.9 | 10.53× faster |
| Output reuse: any | 512 × 3, float64 | 7,772.8 | 734.3 | 10.59× faster |
| amax | 3 elements | 1,206.1 | 112.3 | 10.74× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,621.5 | 150.5 | 10.77× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,773.5 | 347.5 | 10.86× faster |
| amin | 3 elements | 1,218.0 | 111.1 | 10.96× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,792.5 | 343.8 | 11.03× faster |
| linspace: retstep=True | 8 samples | 4,623.5 | 416.3 | 11.11× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,078.8 | 275.9 | 11.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,382.5 | 1,377.5 | 11.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,352.5 | 1,365.0 | 11.25× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,171.4 | 192.6 | 11.27× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,027.8 | 266.8 | 11.35× faster |
| sum | 3 elements | 1,273.4 | 112.0 | 11.37× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,792.4 | 586.5 | 11.58× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,150.8 | 1,530.9 | 11.86× faster |
| nansum | 3 elements, finite/NaN | 3,500.8 | 292.6 | 11.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,649.5 | 5,038.2 | 12.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,726.3 | 5,023.0 | 12.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,663.0 | 384.5 | 12.13× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,245.0 | 267.4 | 12.14× faster |
| roll | 1,024 elements | 6,239.5 | 511.1 | 12.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,901.5 | 401.0 | 12.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,529.2 | 5,019.4 | 12.26× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,211.6 | 260.9 | 12.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,437.6 | 5,147.0 | 12.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,068.5 | 1,057.0 | 12.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,468.0 | 2,211.0 | 12.42× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,589.5 | 2,360.0 | 12.54× faster |
| mean | 3 elements | 2,278.7 | 181.7 | 12.54× faster |
| integer remainder | 1,024 elements, int64 | 8,376.1 | 667.8 | 12.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,098.5 | 5,110.1 | 12.54× faster |
| integer mod | 1,024 elements, int64 | 8,378.0 | 667.8 | 12.55× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,691.3 | 5,070.8 | 12.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,356.5 | 1,060.5 | 12.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,254.0 | 1,045.5 | 12.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,243.5 | 1,039.0 | 12.75× faster |
| tile | 3 elements | 2,438.2 | 191.1 | 12.76× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,521.3 | 5,036.2 | 12.81× faster |
| linalg.norm | 3 elements | 1,034.2 | 80.6 | 12.83× faster |
| 3D vector length (norm) | pre-existing rows | 1,058.6 | 82.1 | 12.89× faster |
| random.seed | seed value | 1,374.4 | 105.5 | 13.03× faster |
| integer floor divide | 1,024 elements, int64 | 8,389.2 | 643.0 | 13.05× faster |
| 2D vector length (norm) | pre-existing rows | 1,058.0 | 80.9 | 13.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,065.5 | 1,066.0 | 13.19× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,509.5 | 643.1 | 13.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,225.0 | 1,058.0 | 13.45× faster |
| unique: axis=0, return counts | 512 × 2 | 198,634.2 | 14,652.3 | 13.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,000.5 | 1,103.0 | 13.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,068.0 | 1,104.5 | 13.64× faster |
| all | 3 elements | 1,749.7 | 127.5 | 13.72× faster |
| argwhere | 3 elements | 2,023.9 | 147.0 | 13.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,742.5 | 1,213.8 | 13.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,607.5 | 1,057.5 | 13.81× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,283.0 | 4,553.0 | 13.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,215.5 | 1,022.5 | 13.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,742.5 | 338.0 | 14.03× faster |
| 3D vector squared distance | pre-existing rows | 1,027.2 | 72.9 | 14.09× faster |
| operator.floordiv | 1,024 elements | 8,518.9 | 602.7 | 14.13× faster |
| 2D vector squared distance | pre-existing rows | 1,028.9 | 72.5 | 14.19× faster |
| unravel index | 1,024 elements | 15,406.5 | 1,084.7 | 14.20× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,492.2 | 4,499.8 | 14.33× faster |
| unique: axis=0, return index | 512 × 2 | 209,938.2 | 14,569.8 | 14.41× faster |
| squared distance | 3 elements | 1,035.4 | 71.8 | 14.42× faster |
| distance | 3 elements | 1,593.1 | 110.2 | 14.46× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 278,850.5 | 19,168.3 | 14.55× faster |
| random.randint | 3 elements | 4,192.2 | 282.8 | 14.82× faster |
| 2D vector distance | pre-existing rows | 1,629.4 | 109.9 | 14.83× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,926.8 | 4,628.5 | 14.89× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,164.4 | 4,977.2 | 14.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,799.5 | 322.0 | 14.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,046.0 | 338.5 | 14.91× faster |
| 3D vector distance | pre-existing rows | 1,656.8 | 110.9 | 14.94× faster |
| normalize | 3 elements | 1,785.1 | 119.1 | 14.99× faster |
| Output reuse: mean | 8 × 3, float64 | 4,160.6 | 276.3 | 15.06× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,530.9 | 167.9 | 15.07× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,827.5 | 1,911.5 | 15.08× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,988.2 | 1,580.1 | 15.18× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,838.5 | 1,899.0 | 15.19× faster |
| roll | 3 elements | 5,512.3 | 362.2 | 15.22× faster |
| 3D vector normalization | pre-existing rows | 1,846.2 | 121.1 | 15.25× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,717.1 | 4,554.9 | 15.31× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,073.3 | 200.2 | 15.35× faster |
| 2D vector normalization | pre-existing rows | 1,851.8 | 120.2 | 15.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 232,245.7 | 15,064.8 | 15.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,659.5 | 816.5 | 15.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,903.5 | 892.9 | 15.57× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,669.0 | 3,774.0 | 16.34× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,959.0 | 303.0 | 16.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,734.0 | 775.5 | 16.42× faster |
| linspace | 3 elements | 4,177.1 | 254.1 | 16.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,840.0 | 352.5 | 16.57× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,168.8 | 190.5 | 16.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,902.0 | 234.0 | 16.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,552.0 | 749.5 | 16.75× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,210.8 | 3,703.8 | 16.80× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,958.7 | 2,192.9 | 16.85× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,306.6 | 3,684.8 | 16.91× faster |
| Output reuse: var | 8 × 3, float64 | 10,298.3 | 598.1 | 17.22× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,013.7 | 3,645.9 | 17.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,157.0 | 352.5 | 17.47× faster |
| nanmax | 3 elements, finite/NaN | 2,379.9 | 136.0 | 17.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,505.5 | 711.0 | 17.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,488.0 | 762.5 | 17.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,070.5 | 228.0 | 17.85× faster |
| unique | 1,024 elements | 10,655.3 | 594.4 | 17.93× faster |
| nanmin | 3 elements, finite/NaN | 2,480.8 | 137.7 | 18.02× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,785.5 | 318.0 | 18.19× faster |
| Output reuse: std | 8 × 3, float64 | 10,829.7 | 591.1 | 18.32× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,554.1 | 3,156.6 | 18.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,597.5 | 726.0 | 18.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,316.0 | 229.5 | 18.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,743.0 | 728.5 | 18.86× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,997.7 | 782.1 | 19.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,992.0 | 311.0 | 19.27× faster |
| unique: return counts | 8 elements | 9,687.5 | 500.1 | 19.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,701.5 | 699.5 | 19.59× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,220.2 | 262.2 | 19.91× faster |
| Arguments: unique equal nan | 8 elements | 9,384.6 | 465.1 | 20.18× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,262.5 | 1,191.0 | 20.37× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,598.6 | 515.1 | 20.58× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,932.5 | 1,184.0 | 21.06× faster |
| Array protocol: contains | 3 int64 elements | 1,473.0 | 67.8 | 21.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,738.0 | 533.5 | 22.00× faster |
| Arguments: var correction | 8 × 3, float64 | 10,550.6 | 467.5 | 22.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,446.0 | 502.5 | 22.78× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,073.5 | 479.0 | 23.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,395.5 | 519.5 | 23.86× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,565.1 | 805.6 | 24.29× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,606.0 | 427.0 | 24.84× faster |
| Arguments: std correction | 8 × 3, float64 | 11,020.6 | 438.8 | 25.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,332.0 | 487.5 | 25.30× faster |
| Arguments: unique options | 8 elements | 19,572.9 | 765.3 | 25.58× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,149.4 | 433.9 | 25.70× faster |
| in-place mod | 1,024 elements | 9,054.0 | 346.0 | 26.17× faster |
| isclose | 3 elements | 13,289.1 | 505.8 | 26.27× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,709.2 | 2,183.5 | 26.43× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,218.3 | 2,151.1 | 27.06× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,433.5 | 489.5 | 27.44× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,879.1 | 2,107.7 | 27.94× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,839.5 | 483.5 | 28.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,306.0 | 515.5 | 29.69× faster |
| unique | 3 elements | 8,173.0 | 273.8 | 29.85× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,344.5 | 491.5 | 31.22× faster |
| allclose | 3 elements | 14,970.4 | 350.3 | 42.74× faster |
| std | 3 elements | 9,679.1 | 201.3 | 48.08× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,792.2 | 884.6 | 49.51× faster |
| unique: axis=0, return index | 8 × 2 | 34,685.6 | 674.9 | 51.39× faster |
| var | 3 elements | 8,932.6 | 155.1 | 57.59× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,817.6 | 920.9 | 58.44× faster |
| unique: axis=0, return counts | 8 × 2 | 40,494.9 | 686.8 | 58.96× faster |
| 3D vector cross product | pre-existing rows | 15,679.0 | 127.7 | 122.78× faster |
| cross | 3 elements | 15,824.8 | 124.5 | 127.11× faster |
| Array protocol: repr | 3 int64 elements | 19,178.5 | 102.6 | 186.92× faster |
| coplanar | 4 points | 20,211.9 | 67.4 | 299.88× faster |
| coplanar | 1,024 points | 1,089,195.0 | 2,326.9 | 468.09× faster |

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
