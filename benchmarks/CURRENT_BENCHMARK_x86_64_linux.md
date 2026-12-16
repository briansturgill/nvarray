# nvarray full benchmark (x86_64, linux)

**2026-12-16 03:15 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.95× faster** · Average nvarray vs NumPy: **4.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.5 | 52.4 | 1.10× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.6 | 52.1 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 82.3 | 87.6 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 87.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.0 | 87.1 | 1.05× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,187.5 | 18,938.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 85.9 | 1.04× slower |
| Array method: tolist **NumPy wins** | 3 elements | 124.4 | 128.6 | 1.03× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,151.0 | 1,152.5 | 1.00× slower |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,174.0 | 27,539.5 | 1.02× faster |
| pow | 1,024 elements | 16,745.0 | 16,296.2 | 1.03× faster |
| power | 1,024 elements | 16,754.0 | 16,284.9 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,691.6 | 22,019.7 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,126.9 | 24,317.4 | 1.03× faster |
| integer remainder | 1,024 elements, int64 | 8,443.2 | 8,106.8 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,440.5 | 8,102.3 | 1.04× faster |
| divmod | 1,024 elements | 10,224.1 | 9,756.8 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,685.5 | 68,119.5 | 1.05× faster |
| integer mod | 1,024 elements, int64 | 8,536.4 | 8,103.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,680.0 | 20,412.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,103.1 | 61,287.3 | 1.06× faster |
| normalize | 1,024 elements | 2,697.4 | 2,532.3 | 1.07× faster |
| trunc | 1,024 elements | 647.1 | 605.6 | 1.07× faster |
| Output reuse: arctan | 8 × 3, float64 | 546.2 | 509.3 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,828.8 | 12,886.0 | 1.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,752.9 | 16,417.3 | 1.08× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,011.3 | 3,709.1 | 1.08× faster |
| in-place mod | 1,024 elements | 9,085.5 | 8,372.5 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,716.2 | 2,489.9 | 1.09× faster |
| Output reuse: arcsin | 8 × 3, float64 | 561.1 | 510.2 | 1.10× faster |
| Output reuse: trunc | 512 × 3, float64 | 792.4 | 715.3 | 1.11× faster |
| Array method: transpose | 1,024 elements | 234.8 | 211.6 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 223.9 | 201.6 | 1.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,890.0 | 3,478.5 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.9 | 126.8 | 1.12× faster |
| floor divide | 1,024 elements | 9,020.7 | 8,020.5 | 1.12× faster |
| unique | 1,024 elements | 10,552.8 | 9,377.6 | 1.13× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,851.5 | 3,422.0 | 1.13× faster |
| fmin | 1,024 elements | 712.3 | 630.1 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.7 | 122.5 | 1.13× faster |
| fmax | 1,024 elements | 715.6 | 629.7 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 142.1 | 124.8 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 283.8 | 248.8 | 1.14× faster |
| fmin.different | 1,024 elements | 660.4 | 578.1 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 905.5 | 792.5 | 1.14× faster |
| Array method: transpose | 3 elements | 237.3 | 207.5 | 1.14× faster |
| remainder | 1,024 elements | 8,094.7 | 7,048.5 | 1.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,742.5 | 1,510.0 | 1.15× faster |
| mod | 1,024 elements | 8,133.7 | 7,048.1 | 1.15× faster |
| multiply | 1,024 elements | 752.5 | 648.9 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 145.2 | 125.1 | 1.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,333.0 | 3,730.5 | 1.16× faster |
| around.decimals | 1,024 elements | 3,526.6 | 3,021.7 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.0 | 151.5 | 1.17× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 902.5 | 772.0 | 1.17× faster |
| round.decimals | 1,024 elements | 3,554.0 | 3,002.9 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 144.4 | 121.8 | 1.19× faster |
| isnan | 1,024 elements | 567.5 | 477.2 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,612.8 | 1,345.2 | 1.20× faster |
| trunc | 3 elements | 377.8 | 314.5 | 1.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.5 | 3,194.5 | 1.21× faster |
| power | 3 elements | 452.9 | 372.6 | 1.22× faster |
| Array method: tobytes | 3 elements | 106.7 | 87.7 | 1.22× faster |
| Array method: astype | 1,024 elements | 784.9 | 644.7 | 1.22× faster |
| pow | 3 elements | 452.6 | 371.1 | 1.22× faster |
| Arguments: bincount weights | 512 elements | 1,050.0 | 856.2 | 1.23× faster |
| mod | 3 elements | 429.3 | 347.5 | 1.24× faster |
| Output reuse: signbit | 512 × 3, float64 | 631.4 | 510.3 | 1.24× faster |
| remainder | 3 elements | 432.9 | 348.7 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,922.5 | 3,159.5 | 1.24× faster |
| Array method: reshape | 1,024 elements | 223.1 | 179.3 | 1.24× faster |
| in-place power | 1,024 elements | 805.0 | 643.5 | 1.25× faster |
| square | 3 elements | 378.9 | 301.8 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,564.7 | 10,000.5 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,051.5 | 3,209.5 | 1.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,037.0 | 3,192.0 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,094.3 | 51,224.5 | 1.27× faster |
| Output reuse: degrees | 8 × 3, float64 | 434.7 | 342.0 | 1.27× faster |
| logical xor | 1,024 elements | 1,657.6 | 1,303.0 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,170.7 | 2,490.5 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,138.0 | 45,598.4 | 1.28× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,128.5 | 3,233.0 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,589.7 | 9,791.8 | 1.29× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 818.0 | 635.2 | 1.29× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,090.9 | 840.3 | 1.30× faster |
| subtract | 1,024 elements | 675.3 | 518.8 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,697.9 | 9,746.0 | 1.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,207.5 | 3,227.5 | 1.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,089.0 | 4,668.0 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,347.4 | 1,031.2 | 1.31× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,420.3 | 1,846.2 | 1.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,299.0 | 3,271.0 | 1.31× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,395.3 | 1,814.9 | 1.32× faster |
| square | 1,024 elements | 642.3 | 484.7 | 1.33× faster |
| signbit | 1,024 elements | 541.9 | 408.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,619.0 | 3,442.0 | 1.34× faster |
| logical not | 1,024 elements | 1,117.7 | 832.7 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 799.4 | 594.9 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,686.0 | 3,483.0 | 1.35× faster |
| Output reuse: square | 512 × 3, float64 | 783.4 | 579.2 | 1.35× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,411.0 | 1,040.8 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.8 | 117.6 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 788.8 | 579.6 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.3 | 117.5 | 1.36× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,475.9 | 1,080.4 | 1.37× faster |
| Output reuse: square | 8 × 3, float64 | 418.1 | 306.0 | 1.37× faster |
| true divide | 1,024 elements | 978.4 | 714.8 | 1.37× faster |
| divide | 1,024 elements | 976.2 | 712.4 | 1.37× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,299.7 | 946.7 | 1.37× faster |
| sqrt | 1,024 elements | 1,180.6 | 858.1 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 956.0 | 693.5 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,380.0 | 2,449.0 | 1.38× faster |
| Output reuse: trunc | 8 × 3, float64 | 419.9 | 302.7 | 1.39× faster |
| floor divide | 3 elements | 434.2 | 312.2 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,482.0 | 2,502.5 | 1.39× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 972.0 | 697.5 | 1.39× faster |
| sign | 1,024 elements | 1,245.8 | 890.4 | 1.40× faster |
| isfinite | 1,024 elements | 613.3 | 437.7 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,906.3 | 1,353.9 | 1.41× faster |
| Output reuse: divide | 512 × 3, float64 | 1,505.4 | 1,068.6 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,663.5 | 1,180.0 | 1.41× faster |
| hypot | 1,024 elements | 9,111.7 | 6,450.2 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,668.5 | 6,127.5 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,027.0 | 723.0 | 1.42× faster |
| squeeze | 1 × 3 | 289.6 | 203.8 | 1.42× faster |
| Output reuse: abs | 512 × 3, float64 | 777.0 | 545.1 | 1.43× faster |
| Array method: ravel | 3 elements | 139.6 | 97.8 | 1.43× faster |
| Array method: all | 1,024 elements | 1,325.2 | 927.1 | 1.43× faster |
| Array method: ravel | 1,024 elements | 139.6 | 97.4 | 1.43× faster |
| integer multiply | 1,024 elements, int64 | 786.7 | 548.6 | 1.43× faster |
| Output reuse: sinh | 8 × 3, float64 | 738.7 | 511.8 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,118.5 | 774.0 | 1.45× faster |
| Array method: reshape | 3 elements | 223.6 | 154.6 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 560.1 | 386.3 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,732.0 | 2,544.5 | 1.47× faster |
| atleast 1d | 3 elements | 243.8 | 165.3 | 1.47× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,002.5 | 679.0 | 1.48× faster |
| atleast 1d | 1,024 elements | 243.5 | 164.9 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,447.3 | 3,686.5 | 1.48× faster |
| Output reuse: cos | 8 × 3, float64 | 558.4 | 377.9 | 1.48× faster |
| iterable | 1,024 elements | 124.3 | 84.1 | 1.48× faster |
| float64 | scalar 1,024 | 134.5 | 90.8 | 1.48× faster |
| frombuffer.writable | 3 elements | 243.3 | 164.2 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,085.0 | 6,117.0 | 1.49× faster |
| float64 | scalar 3 | 134.9 | 90.7 | 1.49× faster |
| iterable | 3 elements | 126.4 | 84.8 | 1.49× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,433.3 | 1,611.1 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 878.0 | 580.6 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.7 | 308.6 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 471.3 | 311.3 | 1.51× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,434.0 | 945.5 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,844.5 | 3,175.0 | 1.53× faster |
| frombuffer.writable | 1,024 elements | 252.2 | 165.0 | 1.53× faster |
| integer maximum | 1,024 elements, int64 | 818.5 | 535.2 | 1.53× faster |
| Output reuse: tan | 8 × 3, float64 | 579.3 | 378.7 | 1.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,925.5 | 3,213.0 | 1.53× faster |
| floor | 1,024 elements | 655.0 | 426.6 | 1.54× faster |
| frombuffer | 1,024 elements | 250.4 | 162.9 | 1.54× faster |
| integer divide | 1,024 elements, int64 | 2,385.7 | 1,550.2 | 1.54× faster |
| frombuffer | 3 elements | 251.4 | 163.2 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,757.0 | 5,684.0 | 1.54× faster |
| zeros | 1,024 elements | 286.4 | 185.3 | 1.55× faster |
| ceil | 1,024 elements | 653.5 | 421.7 | 1.55× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,274.5 | 1,466.5 | 1.55× faster |
| integer true divide | 1,024 elements, int64 | 2,411.4 | 1,549.4 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 577.9 | 370.4 | 1.56× faster |
| zeros | 3 elements | 169.6 | 108.7 | 1.56× faster |
| Output reuse: power | 8 × 3, float64 | 1,078.2 | 690.2 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,973.0 | 5,730.0 | 1.57× faster |
| sqrt out | 512 elements | 820.2 | 523.7 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,854.5 | 1,181.5 | 1.57× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,361.0 | 2,134.0 | 1.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,080.2 | 17,188.8 | 1.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,974.8 | 17,111.0 | 1.58× faster |
| flip | 1,024 elements | 408.4 | 258.1 | 1.58× faster |
| integer operator.multiply | 1,024 elements, int64 | 861.1 | 541.3 | 1.59× faster |
| flip | 3 elements | 412.7 | 258.8 | 1.59× faster |
| repeat | 1,024 elements | 2,808.8 | 1,757.0 | 1.60× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 18,589.5 | 11,601.5 | 1.60× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,670.4 | 17,266.7 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,912.5 | 4,311.0 | 1.60× faster |
| arange | 1,024 elements | 682.9 | 425.3 | 1.61× faster |
| add | 1,024 elements | 786.2 | 487.9 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.4 | 248.4 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,483.9 | 1,536.5 | 1.62× faster |
| empty | 3 elements | 167.6 | 103.6 | 1.62× faster |
| nvarray | 3 elements | 169.6 | 104.7 | 1.62× faster |
| integer minimum | 1,024 elements, int64 | 845.8 | 518.7 | 1.63× faster |
| where(condition): 1d | 8 elements | 371.7 | 227.8 | 1.63× faster |
| Output reuse: isnan | 512 × 3, float64 | 666.0 | 404.2 | 1.65× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,228.5 | 745.0 | 1.65× faster |
| Output reuse: invert | 512 × 3, int64 | 713.5 | 432.0 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 538.0 | 324.9 | 1.66× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 901.9 | 544.3 | 1.66× faster |
| log | 1,024 elements | 6,084.2 | 3,665.2 | 1.66× faster |
| Output reuse: remainder | 8 × 3, float64 | 854.4 | 512.9 | 1.67× faster |
| indices | 32 × 32 | 3,090.2 | 1,853.6 | 1.67× faster |
| integer subtract | 1,024 elements, int64 | 754.8 | 452.0 | 1.67× faster |
| Output reuse: round | 512 × 3, float64 | 1,505.5 | 901.3 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,696.0 | 1,014.0 | 1.67× faster |
| var | 1,024 elements | 10,143.5 | 6,049.2 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,859.7 | 5,267.1 | 1.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,103.2 | 654.2 | 1.69× faster |
| diagonal | 32 × 32 | 604.7 | 357.3 | 1.69× faster |
| Output reuse: add | 512 × 3, float64 | 1,052.0 | 621.1 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,313.0 | 775.0 | 1.69× faster |
| Arguments: take clip | 512 × 3, float64 | 2,464.3 | 1,449.1 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 535.8 | 313.9 | 1.71× faster |
| operator.xor | 1,024 elements | 703.1 | 410.5 | 1.71× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,560.5 | 910.0 | 1.71× faster |
| ndim | 3 elements | 181.5 | 105.8 | 1.72× faster |
| integer negative | 1,024 elements, int64 | 562.0 | 327.5 | 1.72× faster |
| ndim | 1,024 elements | 181.4 | 105.4 | 1.72× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,509.5 | 2,038.5 | 1.72× faster |
| nvarray | 1,024 elements | 291.1 | 168.7 | 1.73× faster |
| Output reuse: logical not | 8 × 3, float64 | 436.2 | 251.9 | 1.73× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,003.4 | 579.3 | 1.73× faster |
| random.rand | 1,024 elements | 6,168.9 | 3,556.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,620.0 | 931.5 | 1.74× faster |
| diagonal | 1 × 3 | 627.3 | 360.6 | 1.74× faster |
| Array method: min | 1,024 elements | 731.8 | 419.7 | 1.74× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.5 | 817.0 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 738.0 | 422.3 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,928.5 | 1,675.0 | 1.75× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,794.2 | 2,166.4 | 1.75× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,208.0 | 688.8 | 1.75× faster |
| bitwise xor | 1,024 elements | 730.8 | 416.7 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 977.0 | 557.0 | 1.75× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,047.2 | 597.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,039.0 | 2,872.5 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,256.0 | 715.5 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 736.4 | 419.5 | 1.76× faster |
| empty like | 3 elements | 280.0 | 159.5 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,317.4 | 1,319.3 | 1.76× faster |
| copysign | 3 elements | 401.6 | 228.3 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,464.5 | 831.5 | 1.76× faster |
| isinf | 1,024 elements | 601.6 | 340.2 | 1.77× faster |
| exp | 1,024 elements | 6,028.0 | 3,400.7 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,679.0 | 3,202.5 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,509.5 | 851.0 | 1.77× faster |
| logical or | 1,024 elements | 1,687.5 | 951.2 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,436.0 | 808.5 | 1.78× faster |
| bitwise and | 1,024 elements | 741.8 | 416.7 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,697.5 | 3,200.0 | 1.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,243.5 | 697.0 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 8,677.5 | 4,863.6 | 1.78× faster |
| in-place floor divide | 1,024 elements | 2,080.0 | 1,164.0 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,935.5 | 9,477.0 | 1.79× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,418.5 | 793.5 | 1.79× faster |
| bitwise or | 1,024 elements | 744.3 | 416.3 | 1.79× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,163.6 | 650.6 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,903.9 | 1,623.0 | 1.79× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 449.2 | 251.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 781.0 | 436.4 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 455.4 | 254.2 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,728.0 | 2,639.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,673.0 | 932.5 | 1.79× faster |
| column stack | 1,024 elements | 2,626.3 | 1,460.9 | 1.80× faster |
| size | 3 elements | 217.9 | 121.1 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,069.0 | 2,816.5 | 1.80× faster |
| not equal | 1,024 elements | 569.5 | 316.4 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,888.5 | 2,715.0 | 1.80× faster |
| size | 1,024 elements | 218.8 | 121.5 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,780.5 | 2,640.0 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,668.0 | 921.0 | 1.81× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,060.8 | 584.4 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,961.0 | 1,631.0 | 1.82× faster |
| fromiter | 3 elements | 531.4 | 292.2 | 1.82× faster |
| Array method: max | 1,024 elements | 732.7 | 402.8 | 1.82× faster |
| fabs | 3 elements | 360.8 | 198.3 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,288.5 | 1,805.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 456.7 | 250.6 | 1.82× faster |
| concatenate | 1,024 elements | 1,039.7 | 570.1 | 1.82× faster |
| fmax | 3 elements | 433.1 | 237.4 | 1.82× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,144.5 | 627.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,538.5 | 3,032.5 | 1.83× faster |
| less | 1,024 elements | 576.6 | 314.8 | 1.83× faster |
| integer operator.negative | 1,024 elements, int64 | 614.9 | 335.4 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,074.5 | 586.0 | 1.83× faster |
| fmin | 3 elements | 433.6 | 236.4 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,134.0 | 618.2 | 1.83× faster |
| equal | 1,024 elements | 587.2 | 319.9 | 1.84× faster |
| array | 3 elements | 340.6 | 185.5 | 1.84× faster |
| sinh | 3 elements | 396.0 | 215.6 | 1.84× faster |
| greater equal | 1,024 elements | 585.3 | 318.2 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,294.5 | 1,789.5 | 1.84× faster |
| Output reuse: clip | 512 × 3, float64 | 2,627.6 | 1,426.8 | 1.84× faster |
| Output reuse: isinf | 512 × 3, float64 | 697.5 | 378.7 | 1.84× faster |
| var | 3 elements | 8,501.4 | 4,613.1 | 1.84× faster |
| empty | 1,024 elements | 218.8 | 118.7 | 1.84× faster |
| bincount | 3 elements | 358.2 | 194.2 | 1.84× faster |
| rint | 1,024 elements | 612.1 | 331.4 | 1.85× faster |
| less equal | 1,024 elements | 581.0 | 313.7 | 1.85× faster |
| atleast 2d | 3 elements | 472.3 | 254.4 | 1.86× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,346.0 | 724.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 526.4 | 283.1 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,246.0 | 2,821.0 | 1.86× faster |
| greater | 1,024 elements | 594.5 | 319.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,524.0 | 2,427.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,253.5 | 2,280.5 | 1.87× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 977.5 | 524.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.5 | 812.0 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,570.0 | 839.5 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,983.5 | 2,129.5 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,726.5 | 922.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,498.0 | 799.0 | 1.87× faster |
| atleast 2d | 1,024 elements | 476.8 | 254.2 | 1.88× faster |
| arcsinh | 3 elements | 403.4 | 214.7 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,828.5 | 2,034.5 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,282.0 | 11,309.0 | 1.88× faster |
| Output reuse: log2 | 8 × 3, float64 | 569.8 | 302.7 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,486.0 | 788.5 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 710.0 | 376.5 | 1.89× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,451.0 | 9,245.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,072.5 | 11,150.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,540.0 | 813.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,584.0 | 836.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,433.0 | 11,838.0 | 1.89× faster |
| Array method: copy | 3 elements | 242.9 | 128.1 | 1.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,493.7 | 13,969.7 | 1.90× faster |
| add | 3 elements | 409.9 | 216.1 | 1.90× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,249.0 | 1,185.0 | 1.90× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,022.5 | 538.5 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 599.8 | 315.8 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,530.5 | 804.5 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,362.5 | 11,733.5 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,737.0 | 1,957.5 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,743.5 | 1,435.5 | 1.91× faster |
| Array method: flatten | 3 elements | 248.0 | 129.7 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,976.5 | 2,599.5 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,895.5 | 2,030.0 | 1.92× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,161.0 | 603.5 | 1.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 404.3 | 210.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,032.0 | 2,609.5 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,289.0 | 1,698.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,570.0 | 11,644.5 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,775.1 | 2,462.6 | 1.94× faster |
| rint | 3 elements | 359.6 | 185.4 | 1.94× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 712.0 | 366.5 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,258.5 | 11,955.5 | 1.95× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,905.5 | 2,007.5 | 1.95× faster |
| Output reuse: rint | 512 × 3, float64 | 788.1 | 404.6 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 713.7 | 366.0 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,292.0 | 1,175.0 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,023.7 | 524.8 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,555.0 | 2,845.5 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,834.0 | 3,498.5 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,450.7 | 742.2 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,584.5 | 11,545.0 | 1.96× faster |
| Output reuse: isfinite | 512 × 3, float64 | 753.6 | 385.0 | 1.96× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,013.8 | 517.9 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,070.0 | 2,589.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,219.5 | 11,844.5 | 1.96× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 720.0 | 367.0 | 1.96× faster |
| arctan | 3 elements | 375.8 | 191.4 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,813.0 | 3,469.5 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,229.5 | 11,304.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,366.5 | 1,711.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,247.5 | 1,650.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,124.5 | 2,600.0 | 1.97× faster |
| Output reuse: expm1 | 8 × 3, float64 | 578.7 | 293.4 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,814.0 | 11,049.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,155.5 | 10,713.0 | 1.97× faster |
| expm1 | 3 elements | 376.2 | 190.4 | 1.98× faster |
| log10 | 3 elements | 387.7 | 196.2 | 1.98× faster |
| multiply | 3 elements | 407.1 | 205.7 | 1.98× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,108.0 | 2,073.5 | 1.98× faster |
| log1p | 3 elements | 381.4 | 192.5 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,393.0 | 2,721.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,331.0 | 4,704.0 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,586.0 | 799.0 | 1.98× faster |
| where(condition): 2d | 8 × 2 | 668.7 | 336.5 | 1.99× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,199.5 | 602.5 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,556.5 | 11,295.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,548.0 | 774.5 | 2.00× faster |
| fmin.different | 3 elements | 391.0 | 195.6 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,276.0 | 2,637.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,669.0 | 1,833.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,650.5 | 4,809.0 | 2.01× faster |
| empty like | 1,024 elements | 314.9 | 156.9 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,351.5 | 2,167.5 | 2.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,514.0 | 6,232.0 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 293.9 | 146.3 | 2.01× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,364.5 | 679.0 | 2.01× faster |
| log | 3 elements | 373.7 | 185.7 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,610.5 | 11,226.0 | 2.01× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,141.5 | 2,055.0 | 2.02× faster |
| subtract | 3 elements | 405.8 | 201.3 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,187.5 | 2,076.0 | 2.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,175.0 | 582.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,753.0 | 868.0 | 2.02× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,203.0 | 2,078.5 | 2.02× faster |
| Output reuse: radians | 8 × 3, float64 | 434.1 | 214.6 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,316.5 | 1,629.0 | 2.04× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,412.5 | 693.0 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,025.0 | 1,482.5 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,536.5 | 2,712.0 | 2.04× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,074.5 | 526.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,490.5 | 1,708.0 | 2.04× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 458.0 | 224.0 | 2.04× faster |
| log2 | 3 elements | 377.9 | 184.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,704.5 | 2,299.5 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,612.5 | 787.5 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,992.5 | 2,432.5 | 2.05× faster |
| Output reuse: greater equal | 512 × 3, float64 | 863.6 | 420.6 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,248.5 | 608.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,628.0 | 2,740.0 | 2.05× faster |
| cumprod | 1,024 elements | 5,205.1 | 2,533.3 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,118.5 | 2,487.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,480.5 | 1,691.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,819.5 | 2,826.5 | 2.06× faster |
| signbit | 3 elements | 366.1 | 177.8 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,299.0 | 1,601.5 | 2.06× faster |
| arcsin | 3 elements | 375.6 | 181.6 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,566.0 | 2,690.0 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,271.5 | 614.5 | 2.07× faster |
| negative | 1,024 elements | 621.6 | 300.1 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,229.5 | 593.0 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 534.9 | 257.9 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,385.0 | 667.5 | 2.07× faster |
| integer operator.subtract | 1,024 elements, int64 | 751.7 | 362.1 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 647.5 | 311.0 | 2.08× faster |
| take | 1,024 elements | 2,237.6 | 1,074.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,841.0 | 2,804.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,331.5 | 10,712.0 | 2.08× faster |
| isnan | 3 elements | 377.5 | 181.0 | 2.09× faster |
| Arguments: interp period | 512 elements | 16,630.6 | 7,970.0 | 2.09× faster |
| interp.periodic | 1,024 elements | 37,901.7 | 18,140.7 | 2.09× faster |
| Output reuse: divide | 8 × 3, float64 | 675.2 | 322.6 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 707.0 | 337.7 | 2.09× faster |
| integer less equal | 1,024 elements, int64 | 694.4 | 331.5 | 2.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 629.1 | 300.2 | 2.10× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,158.5 | 1,505.5 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,583.0 | 2,184.0 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 736.0 | 350.0 | 2.10× faster |
| random.uniform | 1,024 elements | 7,747.3 | 3,678.9 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,630.5 | 1,723.5 | 2.11× faster |
| Output reuse: greater | 512 × 3, float64 | 886.9 | 420.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,212.5 | 574.0 | 2.11× faster |
| sin out | 8 elements | 468.0 | 221.3 | 2.11× faster |
| abs | 1,024 elements | 627.9 | 296.9 | 2.11× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,054.5 | 971.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,294.5 | 1,553.5 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,436.0 | 677.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,818.0 | 1,796.0 | 2.13× faster |
| Array method: copy | 1,024 elements | 416.2 | 195.5 | 2.13× faster |
| Array method: astype | 3 elements | 309.4 | 145.3 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,423.5 | 2,545.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,119.0 | 1,463.0 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 576.5 | 2.13× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,210.0 | 1,504.5 | 2.13× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.5 | 580.5 | 2.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,492.3 | 698.2 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.0 | 536.5 | 2.14× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,544.5 | 5,849.5 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.5 | 599.5 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,351.5 | 1,560.5 | 2.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,183.0 | 550.0 | 2.15× faster |
| isfinite | 3 elements | 383.5 | 178.2 | 2.15× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 771.7 | 358.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,300.5 | 2,461.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,068.5 | 8,851.5 | 2.15× faster |
| copy | 3 elements | 432.7 | 200.8 | 2.15× faster |
| integer less | 1,024 elements, int64 | 714.2 | 331.1 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,262.0 | 585.0 | 2.16× faster |
| integer greater equal | 1,024 elements, int64 | 716.8 | 332.1 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.5 | 552.0 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.5 | 926.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,554.5 | 2,107.0 | 2.16× faster |
| integer divmod | 3 elements, int64 | 970.9 | 449.0 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,237.0 | 571.5 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,014.5 | 1,392.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,182.5 | 1,468.5 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.5 | 576.5 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,385.5 | 1,561.5 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,252.5 | 1,500.0 | 2.17× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.3 | 355.2 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 691.5 | 318.8 | 2.17× faster |
| argmax | 1,024 elements | 1,111.2 | 511.9 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,701.5 | 1,704.5 | 2.17× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 776.0 | 357.1 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,319.0 | 1,526.5 | 2.17× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 652.5 | 300.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,534.0 | 2,084.5 | 2.18× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,028.5 | 1,850.1 | 2.18× faster |
| isinf | 3 elements | 380.7 | 174.8 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 565.5 | 2.18× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,202.1 | 1,467.2 | 2.18× faster |
| 2D vector addition | pre-existing rows | 437.7 | 200.4 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.0 | 593.5 | 2.19× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 456.5 | 208.5 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,379.5 | 630.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,672.5 | 2,133.0 | 2.19× faster |
| arcsinh | 1,024 elements | 17,010.6 | 7,760.8 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 755.0 | 344.0 | 2.19× faster |
| arange | 3 elements | 373.9 | 170.3 | 2.20× faster |
| arctan2 | 3 elements | 443.3 | 201.9 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,722.0 | 2,150.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.5 | 591.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 662.5 | 301.5 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,404.5 | 1,546.5 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,967.5 | 893.0 | 2.20× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,465.2 | 664.1 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 660.0 | 299.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,810.5 | 1,726.0 | 2.21× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 457.0 | 207.0 | 2.21× faster |
| integer operator.less | 1,024 elements, int64 | 717.3 | 324.8 | 2.21× faster |
| 3D vector addition | pre-existing rows | 439.8 | 199.1 | 2.21× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,259.0 | 569.0 | 2.21× faster |
| operator.divmod | 3 elements | 1,038.9 | 469.5 | 2.21× faster |
| absolute | 1,024 elements | 660.8 | 298.5 | 2.21× faster |
| searchsorted | 1,024 elements | 13,597.6 | 6,140.5 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 587.5 | 265.3 | 2.21× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 680.0 | 307.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,544.0 | 8,370.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,712.0 | 2,126.5 | 2.22× faster |
| 2D vector subtraction | pre-existing rows | 435.1 | 196.3 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,939.5 | 2,228.0 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.0 | 600.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,607.0 | 22,813.0 | 2.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,702.0 | 2,570.0 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,468.0 | 1,563.0 | 2.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,169.5 | 527.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,561.5 | 8,811.5 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.0 | 565.5 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,309.5 | 589.5 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,263.5 | 22,626.5 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,280.5 | 576.0 | 2.22× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,810.8 | 5,306.0 | 2.23× faster |
| integer operator.less equal | 1,024 elements, int64 | 724.1 | 325.3 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,186.5 | 533.0 | 2.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.5 | 310.1 | 2.23× faster |
| 3D vector subtraction | pre-existing rows | 436.1 | 195.7 | 2.23× faster |
| integer add | 3 elements, int64 | 407.4 | 182.7 | 2.23× faster |
| concatenate | 3 elements | 585.7 | 262.4 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,810.5 | 811.0 | 2.23× faster |
| Output reuse: concatenate | 8 × 3, float64 | 860.3 | 385.2 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,515.5 | 4,257.0 | 2.24× faster |
| Array method: flatten | 1,024 elements | 428.9 | 191.6 | 2.24× faster |
| 2D vector component-wise multiplication | pre-existing rows | 436.9 | 194.8 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,566.0 | 8,271.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,869.5 | 2,169.0 | 2.25× faster |
| 3D vector component-wise multiplication | pre-existing rows | 437.0 | 194.5 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.0 | 518.5 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,293.0 | 1,461.5 | 2.25× faster |
| bitwise not | 1,024 elements | 585.0 | 259.4 | 2.26× faster |
| divide | 3 elements | 396.8 | 175.7 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,247.0 | 550.5 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,055.0 | 1,348.5 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,598.5 | 2,028.0 | 2.27× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,386.5 | 611.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,938.0 | 2,176.0 | 2.27× faster |
| degrees | 3 elements | 374.5 | 164.6 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 479.0 | 210.5 | 2.28× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 676.0 | 297.0 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,243.0 | 546.0 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,178.5 | 517.5 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,281.0 | 562.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,987.0 | 2,188.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,930.0 | 8,302.0 | 2.28× faster |
| integer operator.greater | 1,024 elements, int64 | 741.6 | 324.9 | 2.28× faster |
| true divide | 3 elements | 400.7 | 175.5 | 2.28× faster |
| integer operator.greater equal | 1,024 elements, int64 | 740.0 | 324.1 | 2.28× faster |
| integer equal | 1,024 elements, int64 | 621.1 | 271.9 | 2.28× faster |
| Output reuse: less | 512 × 3, float64 | 858.1 | 375.4 | 2.29× faster |
| all | 1,024 elements | 1,998.1 | 873.7 | 2.29× faster |
| full | 1,024 elements | 967.7 | 422.2 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 4,181.1 | 1,824.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 956.0 | 417.0 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 481.5 | 210.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,571.0 | 1,993.5 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,881.5 | 7,794.0 | 2.29× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 882.9 | 384.7 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,552.0 | 4,158.5 | 2.30× faster |
| where | 1,024 elements | 1,673.7 | 728.6 | 2.30× faster |
| Output reuse: multiply | 8 × 3, float64 | 705.0 | 306.8 | 2.30× faster |
| Output reuse: not equal | 512 × 3, float64 | 861.3 | 374.3 | 2.30× faster |
| reshape | 1,024 elements | 632.5 | 274.7 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,734.5 | 1,186.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,025.0 | 2,179.0 | 2.31× faster |
| Output reuse: ceil | 8 × 3, float64 | 422.1 | 183.0 | 2.31× faster |
| Output reuse: equal | 512 × 3, float64 | 866.6 | 374.5 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,355.5 | 1,447.5 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,445.5 | 623.5 | 2.32× faster |
| Output reuse: less equal | 512 × 3, float64 | 868.8 | 373.5 | 2.33× faster |
| rad2deg | 3 elements | 380.8 | 163.5 | 2.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,255.0 | 1,397.4 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,640.5 | 11,430.3 | 2.33× faster |
| logical xor | 3 elements | 441.2 | 189.3 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,629.5 | 1,985.5 | 2.33× faster |
| unique: return counts | 512 elements | 12,479.2 | 5,350.7 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 748.0 | 320.5 | 2.33× faster |
| bitwise invert | 1,024 elements | 605.1 | 259.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,850.5 | 8,485.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,291.0 | 8,242.5 | 2.34× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,636.0 | 699.0 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.5 | 573.0 | 2.34× faster |
| squared distance | 1,024 elements | 1,528.5 | 652.2 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,747.5 | 8,415.5 | 2.35× faster |
| integer remainder | 3 elements, int64 | 420.1 | 178.9 | 2.35× faster |
| radians | 3 elements | 379.5 | 161.6 | 2.35× faster |
| integer mod | 3 elements, int64 | 420.6 | 178.7 | 2.35× faster |
| copy | 1,024 elements | 642.1 | 272.8 | 2.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,987.0 | 1,269.0 | 2.35× faster |
| copysign | 1,024 elements | 1,243.9 | 528.3 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.5 | 556.0 | 2.36× faster |
| deg2rad | 3 elements | 380.5 | 161.3 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,454.5 | 616.0 | 2.36× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,418.5 | 600.5 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,770.5 | 1,172.5 | 2.36× faster |
| integer not equal | 1,024 elements, int64 | 647.2 | 273.8 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,817.5 | 2,037.5 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,416.5 | 1,442.0 | 2.37× faster |
| integer multiply | 3 elements, int64 | 406.0 | 171.3 | 2.37× faster |
| integer floor divide | 3 elements, int64 | 421.5 | 177.5 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,150.0 | 1,746.5 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.5 | 550.5 | 2.38× faster |
| Output reuse: sign | 8 × 3, float64 | 437.7 | 183.9 | 2.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 463.0 | 194.5 | 2.38× faster |
| left shift | 1,024 elements | 726.5 | 305.0 | 2.38× faster |
| invert | 1,024 elements | 615.3 | 258.3 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 731.6 | 306.8 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,110.0 | 8,013.5 | 2.38× faster |
| integer subtract | 3 elements, int64 | 404.8 | 169.7 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,302.5 | 546.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 953.0 | 399.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,650.5 | 7,808.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,880.5 | 2,042.0 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 626.2 | 262.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 954.5 | 399.0 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.5 | 560.5 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,404.5 | 7,266.5 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 694.5 | 289.5 | 2.40× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.8 | 162.9 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 947.0 | 394.0 | 2.40× faster |
| integer operator.invert | 1,024 elements, int64 | 606.0 | 251.7 | 2.41× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,233.0 | 1,339.5 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 409.2 | 169.3 | 2.42× faster |
| ceil | 3 elements | 365.7 | 151.3 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,373.0 | 568.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,844.0 | 1,176.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 897.5 | 371.0 | 2.42× faster |
| logical or | 3 elements | 455.1 | 188.0 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,910.5 | 7,389.5 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,348.0 | 556.0 | 2.42× faster |
| isscalar | 3 elements | 680.1 | 280.4 | 2.43× faster |
| vstack | 1,024 elements | 2,340.8 | 963.9 | 2.43× faster |
| floor | 3 elements | 366.8 | 151.0 | 2.43× faster |
| Output reuse: floor | 8 × 3, float64 | 423.2 | 174.1 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,939.5 | 2,031.0 | 2.43× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,255.0 | 926.8 | 2.43× faster |
| unravel index | 3 elements | 775.5 | 318.7 | 2.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,558.7 | 1,051.3 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,952.0 | 2,034.0 | 2.43× faster |
| diff | 1,024 elements | 2,391.3 | 982.2 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,324.0 | 543.0 | 2.44× faster |
| integer operator.power | 1,024 elements, int64 | 2,412.1 | 989.1 | 2.44× faster |
| integer operator.equal | 1,024 elements, int64 | 655.4 | 268.7 | 2.44× faster |
| integer pow | 1,024 elements, int64 | 2,424.5 | 993.1 | 2.44× faster |
| isscalar | 1,024 elements | 679.0 | 277.8 | 2.44× faster |
| divmod | 3 elements | 958.9 | 392.2 | 2.44× faster |
| integer power | 1,024 elements, int64 | 2,430.1 | 993.2 | 2.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,893.5 | 772.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,827.5 | 7,677.5 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,320.0 | 2,167.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,417.0 | 7,908.0 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 937.0 | 381.5 | 2.46× faster |
| right shift | 3 elements | 398.6 | 162.1 | 2.46× faster |
| transpose | 16 × 64 | 372.9 | 151.6 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,899.0 | 1,177.0 | 2.46× faster |
| nonzero | 3 elements | 523.1 | 212.2 | 2.47× faster |
| result type | 3 elements | 183.7 | 74.4 | 2.47× faster |
| tan | 3 elements | 369.4 | 149.6 | 2.47× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,053.5 | 831.5 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,361.0 | 1,765.5 | 2.47× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,302.3 | 526.8 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,258.5 | 509.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,108.5 | 10,961.0 | 2.47× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,811.0 | 731.5 | 2.48× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,132.5 | 1,668.5 | 2.48× faster |
| result type | 1,024 elements | 183.8 | 74.2 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,873.0 | 10,845.5 | 2.48× faster |
| full like | 1,024 elements | 1,147.4 | 463.0 | 2.48× faster |
| bitwise xor | 3 elements | 400.5 | 161.5 | 2.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,845.5 | 1,146.5 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,016.0 | 2,020.5 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.5 | 537.0 | 2.48× faster |
| Output reuse: sqrt | 8 × 3, float64 | 411.8 | 165.8 | 2.48× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,353.0 | 2,155.0 | 2.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,318.0 | 530.5 | 2.48× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,979.0 | 1,198.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 906.5 | 364.5 | 2.49× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,352.5 | 1,749.5 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,956.0 | 10,432.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 943.0 | 379.0 | 2.49× faster |
| shape | 3 elements | 205.4 | 82.5 | 2.49× faster |
| integer abs | 1,024 elements, int64 | 651.4 | 261.6 | 2.49× faster |
| Output reuse: vecdot | 8 × 3, float64 | 951.0 | 381.4 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,224.5 | 7,709.5 | 2.49× faster |
| interp.unordered | 3 elements | 779.0 | 312.2 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,494.5 | 2,199.0 | 2.50× faster |
| integer operator.not equal | 1,024 elements, int64 | 678.5 | 271.4 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,076.5 | 430.5 | 2.50× faster |
| shape | 1,024 elements | 204.8 | 81.9 | 2.50× faster |
| arctan | 1,024 elements | 6,248.1 | 2,498.3 | 2.50× faster |
| sin | 3 elements | 370.5 | 148.1 | 2.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,144.5 | 856.9 | 2.50× faster |
| log1p | 1,024 elements | 8,351.7 | 3,334.4 | 2.50× faster |
| left shift | 3 elements | 405.1 | 161.7 | 2.51× faster |
| bitwise and | 3 elements | 406.4 | 162.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 913.5 | 364.0 | 2.51× faster |
| bitwise or | 3 elements | 406.5 | 161.9 | 2.51× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,171.5 | 466.5 | 2.51× faster |
| transpose | 1 × 3 | 384.9 | 153.2 | 2.51× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,962.5 | 1,178.5 | 2.51× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,174.4 | 467.1 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,060.5 | 7,174.5 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,263.5 | 10,429.5 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 925.5 | 367.5 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,979.0 | 1,182.5 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,459.5 | 579.0 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 919.5 | 364.5 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 897.0 | 355.5 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,419.5 | 1,750.5 | 2.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,925.6 | 3,535.3 | 2.52× faster |
| Output reuse: invert | 8 × 3, int64 | 412.0 | 163.1 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,326.0 | 524.5 | 2.53× faster |
| integer pow | 3 elements, int64 | 400.4 | 158.2 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,558.4 | 1,010.7 | 2.53× faster |
| integer power | 3 elements, int64 | 400.3 | 158.1 | 2.53× faster |
| minimum | 1,024 elements | 738.5 | 291.5 | 2.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 415.3 | 163.9 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,445.5 | 1,753.5 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,214.0 | 5,209.0 | 2.54× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 628.6 | 247.4 | 2.54× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,478.1 | 581.3 | 2.54× faster |
| arcsin | 1,024 elements | 6,175.0 | 2,428.2 | 2.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,723.0 | 3,035.0 | 2.54× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 724.0 | 284.5 | 2.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,736.0 | 3,036.5 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,683.5 | 9,674.0 | 2.55× faster |
| integer add | 1,024 elements, int64 | 802.2 | 314.1 | 2.55× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,197.0 | 467.5 | 2.56× faster |
| reshape | 3 elements | 649.5 | 253.4 | 2.56× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 975.4 | 380.5 | 2.56× faster |
| minimum | 3 elements | 421.6 | 164.4 | 2.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,007.5 | 1,561.0 | 2.57× faster |
| Output reuse: abs | 8 × 3, float64 | 426.3 | 166.0 | 2.57× faster |
| Output reuse: negative | 8 × 3, float64 | 426.0 | 165.8 | 2.57× faster |
| maximum | 1,024 elements | 731.9 | 284.8 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,512.0 | 588.0 | 2.57× faster |
| maximum | 3 elements | 421.4 | 163.7 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,224.5 | 2,029.5 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,799.5 | 1,475.5 | 2.58× faster |
| hypot | 3 elements | 440.1 | 170.9 | 2.58× faster |
| operator.right shift | 1,024 elements | 815.7 | 316.6 | 2.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,915.0 | 741.5 | 2.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,432.5 | 554.0 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,089.5 | 6,992.5 | 2.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,953.0 | 9,644.0 | 2.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,170.5 | 8,181.5 | 2.59× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,378.0 | 532.5 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,480.0 | 571.0 | 2.59× faster |
| integer operator.remainder | 3 elements, int64 | 443.4 | 171.0 | 2.59× faster |
| sqrt out | 8 elements | 414.1 | 159.7 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,578.5 | 2,151.0 | 2.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,374.5 | 9,784.0 | 2.59× faster |
| logical and | 1,024 elements | 1,672.4 | 644.8 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,592.5 | 10,246.0 | 2.60× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,991.3 | 767.1 | 2.60× faster |
| Output reuse: round | 8 × 3, float64 | 1,018.5 | 392.3 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,421.5 | 547.5 | 2.60× faster |
| Output reuse: isnan | 8 × 3, float64 | 428.8 | 164.9 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,366.5 | 525.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,151.5 | 1,211.5 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,987.5 | 1,532.0 | 2.60× faster |
| interp | 3 elements | 799.4 | 306.9 | 2.60× faster |
| arccos | 3 elements | 371.2 | 142.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,473.0 | 1,716.0 | 2.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,446.0 | 554.5 | 2.61× faster |
| integer operator.subtract | 3 elements, int64 | 432.7 | 165.9 | 2.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,923.0 | 1,503.5 | 2.61× faster |
| exp | 3 elements | 486.8 | 186.3 | 2.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,555.0 | 595.0 | 2.61× faster |
| around.decimals | 3 elements | 2,216.9 | 847.9 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 703.5 | 269.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,529.5 | 3,259.5 | 2.62× faster |
| log2 | 1,024 elements | 7,411.0 | 2,831.9 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,975.5 | 9,538.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,082.5 | 1,559.0 | 2.62× faster |
| Output reuse: positive | 8 × 3, float64 | 427.9 | 163.3 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,457.0 | 2,081.0 | 2.62× faster |
| frombuffer.offset | 3 elements | 471.5 | 179.8 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,743.5 | 10,183.5 | 2.63× faster |
| right shift | 1,024 elements | 849.2 | 323.2 | 2.63× faster |
| operator.floordiv | 3 elements | 452.3 | 172.1 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,111.0 | 6,510.5 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,465.5 | 557.5 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 424.3 | 161.4 | 2.63× faster |
| 3D vector component-wise division | pre-existing rows | 424.6 | 161.5 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,661.5 | 3,293.5 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,101.5 | 1,179.0 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,002.5 | 6,458.0 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,345.5 | 511.0 | 2.63× faster |
| Output reuse: hypot | 8 × 3, float64 | 869.8 | 330.1 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,388.0 | 526.5 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.5 | 419.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 5,489.9 | 2,080.2 | 2.64× faster |
| integer operator.absolute | 1,024 elements, int64 | 669.3 | 253.5 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 432.0 | 163.6 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,414.5 | 534.5 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,475.5 | 2,068.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,293.5 | 1,243.5 | 2.65× faster |
| Output reuse: isfinite | 8 × 3, float64 | 433.1 | 163.3 | 2.65× faster |
| cos | 3 elements | 391.5 | 147.0 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 417.5 | 2.66× faster |
| Output reuse: isinf | 8 × 3, float64 | 429.4 | 161.2 | 2.66× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,454.5 | 546.0 | 2.66× faster |
| integer operator.multiply | 3 elements, int64 | 434.5 | 163.1 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,471.5 | 552.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,523.0 | 2,070.0 | 2.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,985.7 | 743.6 | 2.67× faster |
| operator.left shift | 1,024 elements | 764.9 | 286.4 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,498.0 | 2,058.5 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,502.5 | 562.5 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,438.5 | 538.5 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,472.0 | 551.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,524.0 | 2,067.5 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,415.0 | 529.5 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,105.5 | 9,016.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,054.0 | 2,638.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,378.5 | 515.5 | 2.67× faster |
| Output reuse: sign | 512 × 3, float64 | 1,651.9 | 617.7 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,911.0 | 9,688.5 | 2.67× faster |
| bitwise not | 3 elements | 357.1 | 133.5 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,251.7 | 3,458.7 | 2.67× faster |
| integer negative | 3 elements, int64 | 366.5 | 137.0 | 2.68× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,336.5 | 499.5 | 2.68× faster |
| invert | 3 elements | 357.3 | 133.5 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,354.5 | 9,464.0 | 2.68× faster |
| integer less equal | 3 elements, int64 | 405.4 | 151.3 | 2.68× faster |
| frombuffer.offset | 1,024 elements | 479.5 | 178.4 | 2.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,032.0 | 2,615.5 | 2.69× faster |
| integer not equal | 3 elements, int64 | 406.0 | 151.0 | 2.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,377.0 | 512.0 | 2.69× faster |
| integer operator.add | 3 elements, int64 | 455.4 | 169.3 | 2.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,827.0 | 4,024.2 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,610.0 | 8,770.5 | 2.69× faster |
| bitwise invert | 3 elements | 360.5 | 133.8 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,735.0 | 2,127.0 | 2.70× faster |
| integer less | 3 elements, int64 | 405.8 | 150.5 | 2.70× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,876.0 | 4,770.8 | 2.70× faster |
| integer greater | 3 elements, int64 | 405.4 | 150.2 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,731.0 | 2,122.0 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,309.0 | 484.5 | 2.70× faster |
| argwhere | 1,024 elements | 5,077.5 | 1,879.3 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,255.0 | 464.5 | 2.70× faster |
| equal | 3 elements | 417.8 | 154.6 | 2.70× faster |
| integer equal | 3 elements, int64 | 406.2 | 150.3 | 2.70× faster |
| integer greater equal | 3 elements, int64 | 408.8 | 151.2 | 2.70× faster |
| integer positive | 3 elements, int64 | 360.1 | 133.1 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.5 | 463.5 | 2.71× faster |
| in-place right shift | 1,024 elements | 1,370.5 | 505.5 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,337.5 | 8,958.5 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.5 | 461.5 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,182.5 | 6,316.5 | 2.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,074.0 | 6,275.0 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,114.5 | 1,510.5 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,899.0 | 6,936.5 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 488.0 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,945.5 | 1,447.5 | 2.73× faster |
| matmul | 1,024 elements | 887.4 | 325.4 | 2.73× faster |
| positive | 3 elements | 362.1 | 132.5 | 2.73× faster |
| 2D vector unary plus | pre-existing rows | 383.7 | 140.4 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,426.0 | 1,253.0 | 2.73× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,530.8 | 559.8 | 2.73× faster |
| sign | 3 elements | 368.4 | 134.7 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,377.5 | 2,330.0 | 2.74× faster |
| integer operator.power | 3 elements, int64 | 424.6 | 154.9 | 2.74× faster |
| round.decimals | 3 elements | 2,234.7 | 815.2 | 2.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 423.9 | 154.4 | 2.75× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,483.5 | 5,639.5 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.0 | 417.0 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,131.5 | 411.5 | 2.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,131.5 | 6,956.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.0 | 411.5 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 410.5 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.5 | 413.0 | 2.75× faster |
| not equal | 3 elements | 415.4 | 150.9 | 2.75× faster |
| integer absolute | 3 elements, int64 | 358.7 | 130.3 | 2.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,067.5 | 2,930.0 | 2.75× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,529.2 | 554.1 | 2.76× faster |
| integer abs | 3 elements, int64 | 359.8 | 130.3 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.5 | 461.5 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,327.0 | 1,566.0 | 2.76× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,448.0 | 524.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,725.0 | 8,936.5 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,460.0 | 527.5 | 2.77× faster |
| operator.right shift | 3 elements | 431.6 | 155.9 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,513.5 | 2,351.5 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.5 | 469.5 | 2.77× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,999.5 | 4,691.3 | 2.77× faster |
| vstack | 3 elements | 1,791.3 | 646.4 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,227.0 | 1,163.5 | 2.77× faster |
| greater equal | 3 elements | 420.6 | 151.6 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,522.0 | 548.0 | 2.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,537.5 | 1,631.0 | 2.78× faster |
| less equal | 3 elements | 418.8 | 150.5 | 2.78× faster |
| fliplr | 1,024 elements | 347.1 | 124.7 | 2.78× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 420.7 | 151.1 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,494.5 | 536.5 | 2.79× faster |
| arccos | 1,024 elements | 6,388.7 | 2,292.1 | 2.79× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,924.0 | 5,348.0 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.0 | 452.5 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,156.0 | 414.0 | 2.79× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,852.0 | 6,745.5 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 453.5 | 2.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,992.5 | 712.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,439.5 | 2,300.5 | 2.80× faster |
| less | 3 elements | 419.7 | 149.8 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,376.0 | 1,561.5 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,003.0 | 6,780.5 | 2.80× faster |
| sort | 3 elements, non-monotonic | 793.5 | 283.0 | 2.80× faster |
| count nonzero | 3 elements | 276.4 | 98.5 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,439.0 | 512.5 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,608.0 | 2,350.0 | 2.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 1,137.0 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,179.5 | 419.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,373.5 | 1,553.5 | 2.82× faster |
| vecdot | 1,024 elements | 770.2 | 273.2 | 2.82× faster |
| operator.left shift | 3 elements | 435.9 | 154.5 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.5 | 403.0 | 2.82× faster |
| ones | 1,024 elements | 1,074.8 | 380.7 | 2.82× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,258.5 | 2,566.4 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,286.0 | 4,696.5 | 2.83× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,572.4 | 555.6 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,401.5 | 1,555.0 | 2.83× faster |
| integer maximum | 3 elements, int64 | 411.8 | 145.4 | 2.83× faster |
| integer minimum | 3 elements, int64 | 412.8 | 145.7 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,375.5 | 1,543.5 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,420.5 | 501.0 | 2.84× faster |
| inner | 1,024 elements | 794.1 | 280.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.5 | 466.0 | 2.84× faster |
| integer operator.bitwise or | 3 elements, int64 | 437.0 | 153.8 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,175.0 | 413.5 | 2.84× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 574.2 | 201.6 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,284.0 | 450.5 | 2.85× faster |
| operator.xor | 3 elements | 443.0 | 155.3 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,296.8 | 1,155.5 | 2.85× faster |
| ix  | 1,024 elements | 1,877.4 | 657.9 | 2.85× faster |
| array equiv | 1,024 elements | 1,896.8 | 663.7 | 2.86× faster |
| greater | 3 elements | 430.2 | 150.4 | 2.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,007.1 | 701.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,472.5 | 8,203.5 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,568.5 | 1,594.0 | 2.87× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.0 | 397.0 | 2.87× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,598.3 | 3,348.4 | 2.87× faster |
| random.randint | 1,024 elements | 11,318.3 | 3,947.4 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 442.4 | 154.2 | 2.87× faster |
| argmin | 1,024 elements | 1,094.3 | 381.3 | 2.87× faster |
| logical not | 3 elements | 390.9 | 136.1 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,419.5 | 1,190.5 | 2.87× faster |
| logical and | 3 elements | 456.8 | 158.7 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,379.5 | 1,173.0 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,415.0 | 491.0 | 2.88× faster |
| fliplr | 3 elements | 354.0 | 122.8 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.5 | 462.5 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,361.0 | 472.0 | 2.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,768.5 | 5,114.0 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,651.5 | 1,608.5 | 2.89× faster |
| column stack | 3 elements | 1,684.8 | 582.5 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.5 | 429.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,690.5 | 5,421.5 | 2.89× faster |
| isposinf | 1,024 elements | 2,223.8 | 766.8 | 2.90× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,514.1 | 521.8 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.0 | 429.0 | 2.90× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,474.5 | 1,540.5 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,442.5 | 496.5 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,542.5 | 1,562.5 | 2.91× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,255.5 | 431.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,494.0 | 1,543.5 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,255.0 | 431.0 | 2.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,572.5 | 1,226.5 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,240.0 | 1,455.5 | 2.91× faster |
| Arguments: index range | 512 × 3, float64 | 26,750.5 | 9,167.9 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.5 | 426.5 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,671.0 | 1,596.5 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,139.5 | 1,755.5 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,512.0 | 516.0 | 2.93× faster |
| diag | 3 elements | 1,043.5 | 356.1 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,421.5 | 484.5 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,692.0 | 1,599.0 | 2.93× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,340.0 | 456.5 | 2.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,921.5 | 6,095.0 | 2.94× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,160.5 | 394.5 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,420.0 | 482.5 | 2.94× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,700.5 | 3,292.7 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,876.5 | 6,063.5 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.5 | 390.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,240.5 | 8,209.0 | 2.95× faster |
| sqrt | 3 elements | 355.6 | 120.4 | 2.95× faster |
| array equal | 1,024 elements | 1,660.5 | 561.0 | 2.96× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,537.8 | 519.5 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,803.5 | 1,284.0 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,461.0 | 1,505.5 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,285.4 | 771.1 | 2.96× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,069.5 | 1,708.5 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,398.0 | 471.0 | 2.97× faster |
| operator.matmul | 1,024 elements | 873.2 | 293.5 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,342.0 | 1,459.0 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,102.7 | 369.8 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,157.0 | 388.0 | 2.98× faster |
| 2D vector absolute value | pre-existing rows | 369.8 | 123.9 | 2.98× faster |
| integer operator.less | 3 elements, int64 | 430.7 | 144.3 | 2.98× faster |
| integer operator.greater equal | 3 elements, int64 | 431.5 | 144.4 | 2.99× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,555.0 | 2,192.5 | 2.99× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,952.0 | 5,000.7 | 2.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,345.0 | 449.5 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,277.0 | 1,428.5 | 2.99× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,596.5 | 1,200.0 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,154.8 | 718.7 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 382.5 | 127.5 | 3.00× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,333.4 | 1,775.9 | 3.00× faster |
| integer operator.equal | 3 elements, int64 | 435.6 | 144.9 | 3.01× faster |
| integer operator.less equal | 3 elements, int64 | 435.5 | 144.8 | 3.01× faster |
| broadcast arrays | 1,024 elements | 1,061.4 | 352.3 | 3.01× faster |
| dot | 1,024 elements | 695.1 | 230.7 | 3.01× faster |
| negative | 3 elements | 371.3 | 123.2 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.0 | 379.5 | 3.01× faster |
| 3D vector absolute value | pre-existing rows | 370.7 | 122.9 | 3.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,728.5 | 1,236.0 | 3.02× faster |
| integer operator.positive | 3 elements, int64 | 381.6 | 126.5 | 3.02× faster |
| integer operator.not equal | 3 elements, int64 | 435.4 | 144.3 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,264.3 | 418.9 | 3.02× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,762.5 | 1,246.5 | 3.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,662.5 | 7,174.5 | 3.02× faster |
| random.rand | 3 elements | 533.3 | 176.5 | 3.02× faster |
| integer positive | 1,024 elements, int64 | 601.9 | 199.2 | 3.02× faster |
| in-place mod | 3 elements | 958.5 | 317.0 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,155.5 | 382.0 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,190.5 | 393.5 | 3.03× faster |
| integer divide | 3 elements, int64 | 875.4 | 289.2 | 3.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,209.9 | 730.0 | 3.03× faster |
| Output reuse: concatenate | 512 × 3, float64 | 8,196.3 | 2,706.7 | 3.03× faster |
| integer true divide | 3 elements, int64 | 876.9 | 289.2 | 3.03× faster |
| absolute | 3 elements | 373.2 | 122.9 | 3.04× faster |
| integer operator.negative | 3 elements, int64 | 388.1 | 127.8 | 3.04× faster |
| Output reuse: radians | 512 × 3, float64 | 2,443.4 | 804.5 | 3.04× faster |
| abs | 3 elements | 373.0 | 122.8 | 3.04× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,019.2 | 335.4 | 3.04× faster |
| broadcast arrays | 3 elements | 1,075.9 | 353.9 | 3.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,741.0 | 1,230.5 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 438.0 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,441.0 | 473.5 | 3.04× faster |
| bool | scalar 1,024 | 255.8 | 84.0 | 3.05× faster |
| bool | scalar 3 | 256.3 | 84.1 | 3.05× faster |
| integer operator.greater | 3 elements, int64 | 440.9 | 144.5 | 3.05× faster |
| linspace: endpoint=False | 512 samples | 4,733.5 | 1,550.0 | 3.05× faster |
| expm1 | 1,024 elements | 7,450.3 | 2,439.1 | 3.05× faster |
| ptp | 1,024 elements | 2,441.2 | 798.8 | 3.06× faster |
| 3D vector unary plus | pre-existing rows | 383.8 | 125.5 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,676.1 | 4,470.9 | 3.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.5 | 440.5 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,421.0 | 464.0 | 3.06× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 790.0 | 257.5 | 3.07× faster |
| flatnonzero | 3 elements | 905.3 | 295.0 | 3.07× faster |
| isneginf | 1,024 elements | 1,753.2 | 571.1 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,836.5 | 1,248.5 | 3.07× faster |
| stack | 1,024 elements | 2,631.7 | 855.8 | 3.08× faster |
| operator.divmod | 1,024 elements | 10,162.7 | 3,303.8 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,752.0 | 1,544.5 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,203.5 | 1,041.0 | 3.08× faster |
| nanmax | 1,024 elements, finite/NaN | 2,850.4 | 926.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,862.5 | 1,253.5 | 3.08× faster |
| Arguments: unique equal nan | 512 elements | 11,101.4 | 3,599.0 | 3.08× faster |
| Arguments: take clip | 8 × 3, float64 | 1,014.6 | 328.6 | 3.09× faster |
| array equiv | 3 elements | 1,473.3 | 477.1 | 3.09× faster |
| ix  | 3 elements | 1,874.4 | 606.3 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.5 | 437.0 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,457.5 | 6,928.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,494.0 | 482.0 | 3.10× faster |
| linspace: dtype=bool | 512 samples | 6,187.4 | 1,995.2 | 3.10× faster |
| integer operator.absolute | 3 elements, int64 | 382.2 | 123.2 | 3.10× faster |
| linspace: dtype=int64 | 512 samples | 6,950.8 | 2,240.0 | 3.10× faster |
| integer divmod | 1,024 elements, int64 | 10,178.1 | 3,279.4 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,841.5 | 2,844.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,492.5 | 1,444.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,822.5 | 1,228.0 | 3.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,852.5 | 1,235.0 | 3.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,399.5 | 448.5 | 3.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,351.5 | 432.5 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.0 | 429.0 | 3.13× faster |
| Arguments: searchsorted right | 512 elements | 1,015.5 | 324.3 | 3.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.5 | 1,277.5 | 3.13× faster |
| operator.floordiv | 1,024 elements | 8,338.4 | 2,661.6 | 3.13× faster |
| nanmin | 1,024 elements, finite/NaN | 2,794.0 | 890.7 | 3.14× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 8,461.3 | 2,694.7 | 3.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,467.0 | 467.0 | 3.14× faster |
| in-place floor divide | 3 elements | 978.0 | 311.0 | 3.14× faster |
| eye | 2 × 2 | 1,042.4 | 331.4 | 3.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,516.5 | 482.0 | 3.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,322.5 | 420.0 | 3.15× faster |
| squared length | 1,024 elements | 714.6 | 226.9 | 3.15× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.0 | 417.0 | 3.15× faster |
| integer floor divide | 1,024 elements, int64 | 8,402.9 | 2,665.0 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,909.0 | 1,239.5 | 3.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,858.5 | 1,223.0 | 3.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,896.9 | 600.9 | 3.16× faster |
| Output reuse: clip | 8 × 3, float64 | 1,991.5 | 628.6 | 3.17× faster |
| ones like | 1,024 elements | 1,326.3 | 418.2 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,055.5 | 1,276.0 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,626.5 | 1,451.5 | 3.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,402.5 | 440.0 | 3.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,596.0 | 1,127.5 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,659.5 | 2,712.5 | 3.19× faster |
| in-place left shift | 1,024 elements | 1,177.0 | 368.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,102.0 | 2,217.5 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,434.0 | 5,754.0 | 3.20× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,279.0 | 1,023.5 | 3.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,365.0 | 5,731.5 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,352.5 | 422.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,836.5 | 1,507.0 | 3.21× faster |
| Arguments: index range | 8 × 3, float64 | 2,109.1 | 656.9 | 3.21× faster |
| diag | 32 elements | 1,447.9 | 450.8 | 3.21× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,208.0 | 376.0 | 3.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,782.5 | 7,084.5 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,684.0 | 1,456.5 | 3.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,144.0 | 1,908.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,458.5 | 452.5 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,840.5 | 1,501.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,133.0 | 1,281.5 | 3.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,425.5 | 8,188.6 | 3.23× faster |
| linspace: dtype=float64 | 512 samples | 5,706.9 | 1,767.1 | 3.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,895.0 | 1,205.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,101.5 | 1,268.0 | 3.23× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,617.8 | 806.6 | 3.25× faster |
| Array method: prod | 3 elements | 668.6 | 206.0 | 3.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,330.0 | 409.5 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.0 | 414.0 | 3.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,728.0 | 1,145.5 | 3.25× faster |
| Array method: sum | 1,024 elements | 790.2 | 242.8 | 3.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 834.0 | 256.0 | 3.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,756.0 | 6,977.0 | 3.26× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,186.5 | 1,896.5 | 3.26× faster |
| distance | 1,024 elements | 2,300.7 | 704.4 | 3.27× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.5 | 116.4 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,930.5 | 1,202.0 | 3.27× faster |
| array equal | 3 elements | 1,244.0 | 380.2 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,714.5 | 1,135.0 | 3.27× faster |
| trace | 32 × 32 | 1,012.4 | 308.8 | 3.28× faster |
| cumsum | 1,024 elements | 3,834.7 | 1,168.9 | 3.28× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,452.0 | 441.0 | 3.29× faster |
| integer operator.true divide | 3 elements, int64 | 916.3 | 277.9 | 3.30× faster |
| log10 | 1,024 elements | 9,344.8 | 2,830.9 | 3.30× faster |
| deg2rad | 1,024 elements | 1,786.0 | 541.0 | 3.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,028.5 | 311.5 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,196.0 | 1,573.5 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,734.0 | 1,130.0 | 3.30× faster |
| radians | 1,024 elements | 1,793.7 | 542.6 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,059.0 | 1,224.5 | 3.31× faster |
| diff | 3 elements | 1,723.9 | 519.2 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,099.0 | 1,234.5 | 3.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,956.5 | 888.9 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,395.5 | 419.5 | 3.33× faster |
| Array method: min | 3 elements | 555.9 | 167.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,522.5 | 1,358.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,383.0 | 415.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,207.5 | 1,562.5 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,614.5 | 1,384.0 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,104.8 | 931.1 | 3.33× faster |
| Array method: prod | 1,024 elements | 1,725.6 | 516.8 | 3.34× faster |
| 2D vector negation | pre-existing rows | 392.3 | 117.4 | 3.34× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,474.5 | 441.0 | 3.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,028.5 | 1,503.0 | 3.35× faster |
| moveaxis | 1 × 3 | 2,118.7 | 631.5 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,374.0 | 409.5 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,089.5 | 1,218.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,051.0 | 1,205.0 | 3.36× faster |
| Output reuse: stack | 8 × 3, float64 | 2,249.7 | 669.1 | 3.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,172.0 | 348.0 | 3.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 709.3 | 210.4 | 3.37× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,588.4 | 3,431.5 | 3.38× faster |
| in-place bitwise and | 1,024 elements | 1,192.0 | 352.5 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,540.5 | 1,342.5 | 3.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,551.5 | 5,476.0 | 3.39× faster |
| hstack | 1,024 elements | 1,831.2 | 540.0 | 3.39× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,406.0 | 414.5 | 3.39× faster |
| take | 3 elements | 851.2 | 250.8 | 3.39× faster |
| integer operator.positive | 1,024 elements, int64 | 649.3 | 191.1 | 3.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,929.5 | 1,156.5 | 3.40× faster |
| in-place bitwise xor | 1,024 elements | 1,177.5 | 346.5 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,644.8 | 4,011.4 | 3.40× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,987.5 | 1,169.5 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,677.4 | 1,078.1 | 3.41× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,163.5 | 634.0 | 3.41× faster |
| Array method: max | 3 elements | 555.3 | 162.7 | 3.41× faster |
| moveaxis | 16 × 64 | 2,157.1 | 631.5 | 3.42× faster |
| Output reuse: minimum | 8 × 3, float64 | 711.6 | 208.0 | 3.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,253.5 | 1,242.5 | 3.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,965.7 | 574.0 | 3.42× faster |
| 3D vector negation | pre-existing rows | 393.9 | 115.0 | 3.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,416.5 | 413.5 | 3.43× faster |
| Output reuse: fmax | 8 × 3, float64 | 718.3 | 209.3 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,365.5 | 397.5 | 3.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,141.5 | 1,204.5 | 3.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,656.5 | 1,352.0 | 3.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 714.2 | 207.3 | 3.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,810.2 | 1,102.1 | 3.46× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,116.8 | 900.5 | 3.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,354.0 | 1,257.5 | 3.46× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 738.6 | 213.1 | 3.47× faster |
| Array protocol: contains | 1,024 int64 elements | 1,900.4 | 547.8 | 3.47× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,061.0 | 6,044.0 | 3.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 931.4 | 266.4 | 3.50× faster |
| Array method: any | 3 elements | 1,134.7 | 324.2 | 3.50× faster |
| eye | 32 × 32 | 1,485.0 | 424.0 | 3.50× faster |
| rollaxis | 16 × 64 | 617.2 | 176.2 | 3.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 711.8 | 203.2 | 3.50× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,877.4 | 535.6 | 3.51× faster |
| rollaxis | 1 × 3 | 623.6 | 177.9 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 919.0 | 262.1 | 3.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,623.0 | 1,318.0 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,064.5 | 1,439.5 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,650.5 | 5,561.0 | 3.53× faster |
| in-place bitwise or | 1,024 elements | 1,170.0 | 331.0 | 3.53× faster |
| stack | 3 elements | 1,829.0 | 517.4 | 3.53× faster |
| Output reuse: fmin | 8 × 3, float64 | 726.8 | 205.6 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,106.5 | 3,421.0 | 3.54× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,487.5 | 702.5 | 3.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,386.0 | 1,802.5 | 3.54× faster |
| trace | 1 × 3 | 1,025.8 | 289.4 | 3.54× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,620.1 | 456.4 | 3.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,441.7 | 404.3 | 3.57× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,216.5 | 5,387.5 | 3.57× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,270.0 | 356.0 | 3.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,923.8 | 539.1 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,483.0 | 1,254.5 | 3.57× faster |
| Output reuse: cos | 512 × 3, float64 | 10,738.4 | 3,001.8 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,637.0 | 1,575.0 | 3.58× faster |
| cross | 1,024 × 3 | 23,038.3 | 6,432.3 | 3.58× faster |
| intp | scalar 1,024 | 292.3 | 81.6 | 3.58× faster |
| in-place power | 3 elements | 491.5 | 137.0 | 3.59× faster |
| int64 | scalar 3 | 292.4 | 81.5 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,807.0 | 7,738.5 | 3.59× faster |
| int64 | scalar 1,024 | 291.9 | 81.2 | 3.59× faster |
| Output reuse: positive | 512 × 3, float64 | 1,046.0 | 290.8 | 3.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 688.0 | 191.2 | 3.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,991.0 | 5,555.5 | 3.60× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,586.5 | 5,998.0 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,065.5 | 296.0 | 3.60× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,446.5 | 401.8 | 3.60× faster |
| sin out | 512 elements | 4,036.1 | 1,120.7 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,706.0 | 1,028.5 | 3.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,610.4 | 446.9 | 3.60× faster |
| linspace: retstep=True | 512 samples | 5,246.2 | 1,450.9 | 3.62× faster |
| intp | scalar 3 | 292.3 | 80.8 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,706.5 | 1,300.5 | 3.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,665.5 | 1,559.0 | 3.63× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,441.7 | 670.8 | 3.64× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,468.9 | 403.1 | 3.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,423.0 | 1,762.5 | 3.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,701.0 | 5,402.5 | 3.65× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,075.0 | 6,051.5 | 3.65× faster |
| Array protocol: iter | 1,024 int64 elements | 29,129.9 | 7,972.4 | 3.65× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,476.5 | 403.2 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,575.5 | 1,245.5 | 3.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,777.5 | 1,299.0 | 3.68× faster |
| Arguments: fromiter count | 512 Python integers | 10,427.1 | 2,833.4 | 3.68× faster |
| rad2deg | 1,024 elements | 1,785.4 | 484.8 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,221.0 | 331.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,064.5 | 3,268.5 | 3.69× faster |
| degrees | 1,024 elements | 1,785.2 | 483.4 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,058.5 | 3,265.0 | 3.69× faster |
| ravel multi index | 3 elements | 974.5 | 263.7 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,312.5 | 3,599.5 | 3.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,732.0 | 1,816.5 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,205.7 | 325.2 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,719.5 | 1,542.5 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,651.0 | 1,250.5 | 3.72× faster |
| Output reuse: equal | 8 × 3, float64 | 692.4 | 186.1 | 3.72× faster |
| Output reuse: not equal | 8 × 3, float64 | 693.6 | 186.2 | 3.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,851.0 | 3,449.5 | 3.73× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,043.5 | 1,350.0 | 3.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,638.5 | 1,241.5 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,792.5 | 1,549.5 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,205.9 | 321.9 | 3.75× faster |
| fromiter | 1,024 elements | 19,668.9 | 5,234.9 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,950.5 | 3,178.5 | 3.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,692.0 | 1,247.5 | 3.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 687.2 | 182.6 | 3.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,720.5 | 1,254.0 | 3.76× faster |
| Output reuse: less | 8 × 3, float64 | 689.1 | 183.0 | 3.77× faster |
| Output reuse: sin | 512 × 3, float64 | 10,383.4 | 2,756.8 | 3.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,802.0 | 5,786.5 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,710.5 | 1,250.0 | 3.77× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,723.4 | 721.6 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,064.5 | 3,186.5 | 3.79× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,822.6 | 2,592.4 | 3.79× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,947.6 | 514.0 | 3.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,255.5 | 3,495.5 | 3.79× faster |
| cos | 1,024 elements | 7,682.1 | 2,022.2 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,738.5 | 1,246.5 | 3.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,396.0 | 3,520.5 | 3.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 693.5 | 182.0 | 3.81× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,374.8 | 885.4 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,698.5 | 1,232.5 | 3.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,774.5 | 1,252.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,067.5 | 3,678.0 | 3.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,844.3 | 1,004.5 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,538.0 | 399.5 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,732.0 | 1,228.0 | 3.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,578.0 | 1,443.5 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,873.0 | 1,261.0 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,195.5 | 309.0 | 3.87× faster |
| Output reuse: tan | 512 × 3, float64 | 11,108.2 | 2,866.3 | 3.88× faster |
| meshgrid | two 32-element vectors | 11,238.2 | 2,895.4 | 3.88× faster |
| Output reuse: greater | 8 × 3, float64 | 716.4 | 184.4 | 3.89× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,288.6 | 588.8 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,866.0 | 3,051.5 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,773.0 | 1,741.5 | 3.89× faster |
| outer | 1,024 elements | 12,166.4 | 3,098.2 | 3.93× faster |
| amin | 1,024 elements | 1,441.1 | 366.4 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,500.0 | 2,920.5 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,283.0 | 3,620.5 | 3.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,784.0 | 1,466.0 | 3.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,152.0 | 1,052.0 | 3.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,634.0 | 1,426.5 | 3.95× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,179.0 | 550.5 | 3.96× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,270.0 | 573.0 | 3.96× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 883.5 | 223.0 | 3.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,668.0 | 1,429.0 | 3.97× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,211.7 | 304.5 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,990.5 | 1,505.0 | 3.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,334.0 | 3,095.5 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,874.0 | 1,473.0 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,090.5 | 1,024.0 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 8,533.0 | 2,135.5 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,096.5 | 1,024.0 | 4.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,938.0 | 4,981.5 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,157.5 | 539.0 | 4.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,200.6 | 299.7 | 4.01× faster |
| Arguments: searchsorted right | 8 elements | 976.0 | 243.6 | 4.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,408.0 | 2,845.0 | 4.01× faster |
| expand dims | 1,024 elements | 1,300.5 | 324.3 | 4.01× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,564.0 | 2,882.0 | 4.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,603.5 | 3,137.0 | 4.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 8,575.5 | 2,133.0 | 4.02× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,260.0 | 1,305.5 | 4.03× faster |
| sin | 1,024 elements | 7,911.9 | 1,959.9 | 4.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,305.5 | 1,066.0 | 4.04× faster |
| expand dims | 3 elements | 1,313.1 | 324.7 | 4.04× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,327.5 | 328.0 | 4.05× faster |
| bincount | 1,024 elements | 1,280.6 | 316.4 | 4.05× faster |
| full like | 3 elements | 855.4 | 211.3 | 4.05× faster |
| amax | 1,024 elements | 1,417.9 | 349.6 | 4.06× faster |
| Array protocol: iter | 3 int64 elements | 573.4 | 141.3 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,274.0 | 558.5 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,301.5 | 563.5 | 4.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,642.0 | 3,094.5 | 4.09× faster |
| broadcast shapes | 1,024 elements | 1,114.0 | 272.4 | 4.09× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 813.0 | 198.0 | 4.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,078.0 | 3,427.0 | 4.11× faster |
| unique: return index | 512 elements | 14,571.6 | 3,543.4 | 4.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,057.5 | 3,414.0 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,608.0 | 2,818.5 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,298.5 | 2,739.5 | 4.12× faster |
| full | 3 elements | 699.9 | 169.6 | 4.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,643.5 | 3,060.5 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,812.5 | 1,642.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,941.0 | 1,672.0 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,437.0 | 587.0 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,195.2 | 287.3 | 4.16× faster |
| clip | 1,024 elements | 2,351.5 | 563.9 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,534.5 | 606.5 | 4.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,348.0 | 2,713.5 | 4.18× faster |
| tan | 1,024 elements | 8,169.1 | 1,951.9 | 4.19× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,387.0 | 570.0 | 4.19× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,900.0 | 1,642.0 | 4.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.5 | 1,213.0 | 4.20× faster |
| broadcast shapes | 3 elements | 1,144.6 | 272.1 | 4.21× faster |
| identity | 2 × 2 | 1,491.2 | 353.9 | 4.21× faster |
| Output reuse: std | 512 × 3, float64 | 29,872.0 | 7,087.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,319.0 | 1,260.5 | 4.22× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 907.5 | 215.0 | 4.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,558.5 | 606.0 | 4.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,452.5 | 579.5 | 4.23× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 913.1 | 215.5 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,390.5 | 3,157.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,609.5 | 614.5 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,788.0 | 1,832.5 | 4.25× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,868.3 | 439.2 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,211.5 | 1,225.0 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,866.8 | 438.7 | 4.26× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,128.5 | 499.7 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,208.5 | 518.0 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,220.0 | 520.5 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,198.0 | 6,364.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,590.0 | 1,774.0 | 4.28× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 916.3 | 213.6 | 4.29× faster |
| fabs | 1,024 elements | 1,777.0 | 414.2 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,557.0 | 596.0 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,135.5 | 264.5 | 4.29× faster |
| around | 1,024 elements | 1,369.1 | 318.8 | 4.29× faster |
| Array method: any | 1,024 elements | 1,400.9 | 326.2 | 4.29× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 939.3 | 218.7 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,338.0 | 543.5 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,422.0 | 563.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,406.0 | 559.0 | 4.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,530.1 | 6,858.5 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,455.5 | 569.5 | 4.31× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 917.2 | 212.7 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 579.5 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,651.0 | 6,407.5 | 4.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 941.4 | 218.0 | 4.32× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 931.5 | 215.5 | 4.32× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,368.5 | 316.5 | 4.32× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,246.0 | 519.0 | 4.33× faster |
| Output reuse: right shift | 8 × 3, int64 | 786.5 | 181.7 | 4.33× faster |
| 2D vector addition | indexed row, tuple as left operand | 944.8 | 218.2 | 4.33× faster |
| identity | 32 × 32 | 1,956.9 | 451.9 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,516.5 | 581.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,325.5 | 536.5 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,620.0 | 603.5 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,419.5 | 557.0 | 4.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,570.0 | 3,123.0 | 4.35× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 913.0 | 210.0 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,061.0 | 1,393.5 | 4.35× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 905.8 | 207.9 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,382.0 | 546.5 | 4.36× faster |
| broadcast to | 1,024 elements | 2,026.8 | 464.7 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,236.0 | 512.0 | 4.37× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 965.1 | 220.9 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,394.0 | 547.0 | 4.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 950.9 | 217.2 | 4.38× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,113.8 | 709.4 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,175.0 | 495.5 | 4.39× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,363.0 | 538.0 | 4.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,562.5 | 3,086.5 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,092.5 | 475.5 | 4.40× faster |
| 2D vector addition | indexed row, tuple as right operand | 943.6 | 214.2 | 4.41× faster |
| positive | 1,024 elements | 860.4 | 195.2 | 4.41× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,522.5 | 572.0 | 4.41× faster |
| Output reuse: left shift | 8 × 3, int64 | 785.9 | 178.2 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,453.5 | 329.5 | 4.41× faster |
| repeat | 3 elements | 866.6 | 196.4 | 4.41× faster |
| broadcast to | 3 elements | 2,050.5 | 463.6 | 4.42× faster |
| 3D vector addition | indexed row, tuple as right operand | 955.0 | 215.7 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,418.5 | 546.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,447.5 | 551.5 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,501.0 | 563.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,523.5 | 568.0 | 4.44× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 938.2 | 210.8 | 4.45× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 963.0 | 216.3 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,293.0 | 290.0 | 4.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 955.1 | 214.2 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,244.5 | 502.5 | 4.47× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,797.5 | 6,439.0 | 4.47× faster |
| interp | 1,024 elements | 7,372.4 | 1,646.7 | 4.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,613.0 | 3,040.5 | 4.48× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,774.0 | 6,425.5 | 4.48× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,356.5 | 525.5 | 4.48× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,562.0 | 571.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,549.0 | 568.0 | 4.49× faster |
| where | 3 elements | 786.6 | 175.1 | 4.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 985.2 | 219.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,579.0 | 572.5 | 4.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,435.3 | 539.6 | 4.51× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,291.0 | 285.5 | 4.52× faster |
| linalg.det | 32 × 32 | 9,716.0 | 2,147.5 | 4.52× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 984.5 | 217.5 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,424.0 | 535.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,411.0 | 532.0 | 4.53× faster |
| 3D vector addition | indexed row, tuple as left operand | 999.8 | 220.4 | 4.54× faster |
| Arguments: std correction | 512 × 3, float64 | 29,974.5 | 6,604.2 | 4.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,496.5 | 1,209.5 | 4.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,552.3 | 781.2 | 4.55× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,549.0 | 560.0 | 4.55× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,152.0 | 2,669.7 | 4.55× faster |
| Array protocol: repr | 1,024 int64 elements | 29,685.5 | 6,518.5 | 4.55× faster |
| vecdot | 3 elements | 694.8 | 152.3 | 4.56× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 981.0 | 215.0 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,170.5 | 256.5 | 4.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,474.9 | 761.2 | 4.57× faster |
| Output reuse: var | 512 × 3, float64 | 28,832.8 | 6,309.4 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,315.0 | 506.0 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,657.5 | 580.5 | 4.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,620.0 | 570.0 | 4.60× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,602.5 | 566.0 | 4.60× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,022.6 | 2,179.5 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,322.5 | 505.0 | 4.60× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,475.1 | 6,626.3 | 4.60× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,611.5 | 566.5 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,861.5 | 1,054.5 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,509.5 | 543.5 | 4.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,991.9 | 647.3 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,510.0 | 542.5 | 4.63× faster |
| determinant | 32 × 32 | 9,764.7 | 2,109.1 | 4.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,963.7 | 639.2 | 4.64× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,418.0 | 521.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,861.0 | 831.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,676.0 | 574.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,421.0 | 519.0 | 4.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,175.0 | 894.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,418.0 | 517.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,472.0 | 528.5 | 4.68× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,866.8 | 399.0 | 4.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,176.0 | 888.5 | 4.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,361.0 | 502.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,801.5 | 1,019.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,563.0 | 543.5 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,328.0 | 493.0 | 4.72× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,714.8 | 6,075.7 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,475.0 | 523.5 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,246.5 | 474.5 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,600.0 | 1,392.5 | 4.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,386.5 | 503.5 | 4.74× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,481.0 | 523.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,480.5 | 522.0 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,105.5 | 862.5 | 4.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,451.0 | 304.5 | 4.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,269.6 | 1,944.6 | 4.77× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,952.5 | 5,232.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,609.5 | 547.0 | 4.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,495.0 | 731.2 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,230.5 | 466.5 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,547.0 | 532.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,649.0 | 552.0 | 4.80× faster |
| Arguments: var correction | 512 × 3, float64 | 28,862.8 | 6,007.3 | 4.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 977.1 | 203.1 | 4.81× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,254.0 | 468.5 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,473.5 | 513.5 | 4.82× faster |
| count nonzero | 1,024 elements | 794.6 | 164.7 | 4.82× faster |
| round | 1,024 elements | 1,338.0 | 277.3 | 4.83× faster |
| interp.unordered | 1,024 elements | 61,076.7 | 12,644.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,191.5 | 246.5 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,445.0 | 505.5 | 4.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,106.0 | 1,468.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,382.5 | 492.0 | 4.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,367.4 | 2,758.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,479.5 | 511.0 | 4.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,745.0 | 2,008.1 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,509.0 | 517.0 | 4.85× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,429.1 | 6,057.0 | 4.86× faster |
| Output reuse: sum | 512 × 3, float64 | 8,921.2 | 1,835.9 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,286.0 | 468.5 | 4.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,881.0 | 793.8 | 4.89× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,089.6 | 1,038.4 | 4.90× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,056.6 | 827.5 | 4.90× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,237.0 | 251.5 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,451.5 | 498.0 | 4.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,521.5 | 309.0 | 4.92× faster |
| array | 1,024 elements | 29,944.1 | 6,079.2 | 4.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,534.9 | 717.1 | 4.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,979.0 | 806.5 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,475.5 | 501.5 | 4.94× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,402.0 | 486.5 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,160.5 | 235.0 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,183.0 | 239.5 | 4.94× faster |
| Array method: mean | 1,024 elements | 2,204.2 | 445.8 | 4.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,670.0 | 1,144.5 | 4.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,145.0 | 231.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,927.5 | 1,194.5 | 4.96× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,185.7 | 1,044.8 | 4.96× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,563.5 | 516.0 | 4.97× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,616.0 | 526.5 | 4.97× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,383.5 | 479.5 | 4.97× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,381.5 | 479.0 | 4.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,265.0 | 1,058.0 | 4.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,238.5 | 851.5 | 4.98× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,533.0 | 508.5 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,206.5 | 242.0 | 4.99× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,405.0 | 281.5 | 4.99× faster |
| 2D vector subtraction | existing row, tuple as left operand | 736.0 | 147.3 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,525.0 | 505.0 | 5.00× faster |
| matmul | 3 elements | 798.7 | 159.7 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,824.5 | 1,164.5 | 5.00× faster |
| nonzero | 1,024 elements | 2,943.9 | 588.1 | 5.01× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 717.8 | 143.3 | 5.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,170.0 | 233.5 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,540.5 | 507.0 | 5.01× faster |
| flatnonzero | 1,024 elements | 3,404.4 | 679.4 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,528.0 | 504.0 | 5.02× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,656.0 | 529.5 | 5.02× faster |
| meshgrid | two 3-element vectors | 10,024.6 | 1,997.5 | 5.02× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,748.4 | 1,742.9 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 239.0 | 5.02× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,683.0 | 534.0 | 5.02× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,647.5 | 526.5 | 5.03× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,423.0 | 481.5 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,547.0 | 1,101.0 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,524.0 | 500.5 | 5.04× faster |
| arctan2 | 1,024 elements | 16,684.5 | 3,306.4 | 5.05× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,234.5 | 244.5 | 5.05× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,416.0 | 477.0 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,506.5 | 494.5 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,589.5 | 510.5 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,647.5 | 521.5 | 5.08× faster |
| 2D vector addition | existing row, tuple as left operand | 741.6 | 146.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,346.5 | 461.5 | 5.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 740.6 | 145.4 | 5.09× faster |
| outer | 3 elements | 1,757.4 | 345.0 | 5.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,853.4 | 560.1 | 5.09× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,341.3 | 1,440.7 | 5.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,609.5 | 512.0 | 5.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,690.0 | 527.5 | 5.10× faster |
| prod | 1,024 elements | 2,372.5 | 463.9 | 5.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,589.5 | 1,092.5 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,868.0 | 1,146.0 | 5.12× faster |
| split | 1,024 elements | 6,407.1 | 1,250.1 | 5.13× faster |
| array split | 1,024 elements | 5,733.6 | 1,117.7 | 5.13× faster |
| zeros like: dtype=bool | 8 elements | 1,064.2 | 207.4 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,599.0 | 506.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,958.5 | 1,158.5 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,542.0 | 494.0 | 5.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,867.0 | 1,140.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,621.0 | 509.0 | 5.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,278.0 | 1,022.5 | 5.16× faster |
| linspace | 1,024 elements | 5,151.8 | 997.6 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,978.0 | 1,156.5 | 5.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,435.0 | 5,083.1 | 5.20× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,218.2 | 426.3 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,703.0 | 1,096.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,930.5 | 1,139.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,694.5 | 517.5 | 5.21× faster |
| 3D vector subtraction | existing row, tuple as left operand | 770.8 | 148.0 | 5.21× faster |
| 2D vector addition | existing row, tuple as right operand | 745.9 | 143.1 | 5.21× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 756.2 | 145.0 | 5.22× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,311.4 | 251.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,927.5 | 1,133.0 | 5.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,502.5 | 478.0 | 5.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,597.5 | 1,065.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,091.5 | 1,158.5 | 5.26× faster |
| 3D vector addition | existing row, tuple as left operand | 776.2 | 147.3 | 5.27× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,336.5 | 4,615.0 | 5.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 748.0 | 141.7 | 5.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 777.3 | 147.2 | 5.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,615.0 | 1,061.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,661.0 | 502.5 | 5.30× faster |
| 2D vector subtraction | existing row, tuple as right operand | 751.2 | 141.7 | 5.30× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,951.8 | 933.4 | 5.31× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,561.0 | 482.0 | 5.31× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 728.8 | 136.9 | 5.32× faster |
| array split | 3 elements | 4,932.5 | 926.5 | 5.32× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,393.5 | 449.5 | 5.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,234.5 | 7,743.5 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,379.0 | 446.5 | 5.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,007.5 | 1,122.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,758.0 | 1,075.0 | 5.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,425.0 | 452.0 | 5.37× faster |
| 3D vector addition | existing row, tuple as right operand | 779.6 | 145.1 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,925.5 | 1,101.5 | 5.38× faster |
| Array method: sum | 3 elements | 550.2 | 102.2 | 5.38× faster |
| sinh | 1,024 elements | 13,904.3 | 2,581.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,607.5 | 484.0 | 5.39× faster |
| searchsorted | 3 elements | 895.4 | 166.2 | 5.39× faster |
| 3D vector subtraction | existing row, tuple as right operand | 774.0 | 143.4 | 5.40× faster |
| around | 3 elements | 943.5 | 173.9 | 5.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,817.5 | 886.5 | 5.43× faster |
| split | 3 elements | 5,552.2 | 1,021.5 | 5.44× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,287.5 | 4,835.5 | 5.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,496.0 | 458.5 | 5.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,621.0 | 481.0 | 5.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,920.0 | 902.0 | 5.45× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 782.5 | 143.4 | 5.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,438.0 | 446.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,157.0 | 942.5 | 5.47× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,259.0 | 412.5 | 5.48× faster |
| zeros like: dtype=bool | 512 elements | 1,119.0 | 204.3 | 5.48× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,542.5 | 281.5 | 5.48× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,685.5 | 1,037.5 | 5.48× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,540.0 | 463.0 | 5.49× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,377.0 | 4,805.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,563.5 | 466.5 | 5.50× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 765.7 | 138.9 | 5.51× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,534.5 | 459.0 | 5.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,919.0 | 890.5 | 5.52× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,282.5 | 411.5 | 5.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,647.5 | 477.0 | 5.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,628.5 | 473.0 | 5.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,578.5 | 464.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,849.0 | 1,051.5 | 5.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,652.5 | 476.5 | 5.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,715.5 | 845.0 | 5.58× faster |
| argsort | 3 elements, non-monotonic | 1,136.1 | 203.5 | 5.58× faster |
| zeros like: dtype=float | 8 elements | 1,068.4 | 191.3 | 5.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,804.5 | 7,291.5 | 5.60× faster |
| integer operator.matmul | 3 elements, int64 | 771.8 | 137.9 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,536.0 | 453.0 | 5.60× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,100.6 | 731.2 | 5.61× faster |
| zeros like: dtype=int | 8 elements | 1,068.6 | 189.7 | 5.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,785.5 | 494.2 | 5.64× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,629.5 | 466.5 | 5.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,776.5 | 847.0 | 5.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,388.5 | 423.5 | 5.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,361.0 | 418.0 | 5.65× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,481.0 | 438.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,358.0 | 416.0 | 5.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,828.9 | 1,027.7 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,380.5 | 419.5 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,319.5 | 929.0 | 5.73× faster |
| Array method: all | 3 elements | 998.5 | 174.3 | 5.73× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,392.5 | 416.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,430.0 | 422.5 | 5.75× faster |
| zeros like: dtype=float | 512 elements | 1,273.5 | 221.0 | 5.76× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,082.5 | 3,655.1 | 5.77× faster |
| zeros like: dtype=int | 512 elements | 1,287.2 | 223.1 | 5.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,331.0 | 403.5 | 5.78× faster |
| Arguments: interp period | 8 elements | 9,341.1 | 1,615.1 | 5.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,585.5 | 446.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,231.5 | 384.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,281.5 | 392.0 | 5.82× faster |
| argmax | 3 elements | 888.3 | 152.0 | 5.84× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,479.5 | 422.5 | 5.87× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,627.6 | 11,509.9 | 5.88× faster |
| interp.periodic | 3 elements | 8,861.3 | 1,507.2 | 5.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,431.0 | 412.0 | 5.90× faster |
| Array method: mean | 3 elements | 1,804.8 | 305.8 | 5.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,347.0 | 397.5 | 5.90× faster |
| in-place bitwise xor | 3 elements | 914.5 | 154.5 | 5.92× faster |
| argmin | 3 elements | 885.6 | 149.3 | 5.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,911.5 | 824.5 | 5.96× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,317.4 | 556.5 | 5.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,580.3 | 1,439.1 | 5.96× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,960.9 | 495.5 | 5.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 8,364.5 | 1,399.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,016.0 | 837.5 | 5.99× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,609.5 | 11,453.2 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,067.0 | 842.0 | 6.02× faster |
| isclose | 1,024 elements | 16,905.8 | 2,802.7 | 6.03× faster |
| sum | 1,024 elements | 1,543.9 | 251.7 | 6.13× faster |
| inner | 3 elements | 722.0 | 117.4 | 6.15× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,386.9 | 2,985.3 | 6.16× faster |
| in-place left shift | 3 elements | 888.5 | 144.0 | 6.17× faster |
| operator.matmul | 3 elements | 806.8 | 130.1 | 6.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,422.0 | 390.0 | 6.21× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,071.5 | 3,224.9 | 6.22× faster |
| hstack | 3 elements | 1,186.6 | 190.3 | 6.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,186.0 | 830.5 | 6.24× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,685.0 | 429.7 | 6.25× faster |
| 2D vector cross product | pre-existing rows | 447.8 | 71.6 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,290.5 | 365.0 | 6.28× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,712.6 | 431.6 | 6.28× faster |
| Output reuse: mean | 512 × 3, float64 | 11,632.0 | 1,843.3 | 6.31× faster |
| Output reuse: take | 512 × 3, float64 | 3,639.5 | 576.0 | 6.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,922.0 | 619.0 | 6.34× faster |
| ones like | 3 elements | 1,038.0 | 163.5 | 6.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,988.0 | 785.5 | 6.35× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,481.9 | 9,614.1 | 6.39× faster |
| std | 1,024 elements | 10,752.6 | 1,665.3 | 6.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,921.0 | 606.5 | 6.46× faster |
| ptp | 3 elements | 1,979.0 | 305.9 | 6.47× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,767.5 | 272.9 | 6.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,761.9 | 732.5 | 6.50× faster |
| tile | 1,024 elements | 2,824.7 | 433.0 | 6.52× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,004.5 | 5,658.1 | 6.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,880.0 | 593.0 | 6.54× faster |
| in-place bitwise or | 3 elements | 912.0 | 139.0 | 6.56× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,439.1 | 980.6 | 6.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,504.0 | 380.0 | 6.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,325.1 | 352.5 | 6.60× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,581.3 | 541.8 | 6.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,165.1 | 629.9 | 6.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,927.5 | 1,347.5 | 6.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,950.0 | 1,350.5 | 6.63× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,657.6 | 400.8 | 6.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,954.7 | 9,469.1 | 6.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,736.5 | 1,305.5 | 6.69× faster |
| in-place bitwise and | 3 elements | 939.0 | 140.0 | 6.71× faster |
| zeros like | 1,024 elements | 1,225.8 | 182.7 | 6.71× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,792.2 | 3,532.7 | 6.73× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,275.2 | 779.5 | 6.77× faster |
| in-place right shift | 3 elements | 968.0 | 142.5 | 6.79× faster |
| Output reuse: all | 512 × 3, float64 | 8,400.8 | 1,236.3 | 6.80× faster |
| ravel multi index | 1,024 elements | 5,694.3 | 836.5 | 6.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,959.5 | 1,310.0 | 6.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 347.0 | 6.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,340.5 | 336.0 | 6.97× faster |
| indices | 2 × 2 | 2,220.7 | 315.4 | 7.04× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,397.1 | 624.5 | 7.04× faster |
| cumsum | 3 elements | 1,292.7 | 182.7 | 7.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,933.5 | 414.5 | 7.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,530.0 | 357.0 | 7.09× faster |
| isneginf | 3 elements | 1,233.8 | 173.9 | 7.09× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,091.5 | 1,842.7 | 7.10× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,172.1 | 2,829.7 | 7.13× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,372.8 | 611.3 | 7.15× faster |
| Output reuse: sum | 8 × 3, float64 | 1,931.6 | 268.3 | 7.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,904.5 | 403.0 | 7.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,436.0 | 1,582.5 | 7.23× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,222.1 | 1,274.3 | 7.24× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,690.8 | 233.3 | 7.25× faster |
| ones | 3 elements | 795.4 | 109.7 | 7.25× faster |
| random.uniform | 3 elements | 1,634.8 | 224.6 | 7.28× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,677.6 | 229.9 | 7.30× faster |
| Arguments: unique options | 512 elements | 31,423.6 | 4,304.7 | 7.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,507.0 | 343.0 | 7.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,323.5 | 317.5 | 7.32× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,388.5 | 326.0 | 7.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,637.0 | 359.0 | 7.35× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,234.0 | 304.0 | 7.35× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,392.4 | 4,401.6 | 7.36× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,552.2 | 210.9 | 7.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,394.5 | 323.0 | 7.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,825.4 | 245.3 | 7.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,456.0 | 329.0 | 7.47× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,395.5 | 317.5 | 7.54× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,559.5 | 206.4 | 7.56× faster |
| Output reuse: amin | 512 × 3, float64 | 18,897.8 | 2,497.7 | 7.57× faster |
| round | 3 elements | 1,008.3 | 133.0 | 7.58× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,651.0 | 348.5 | 7.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,224.1 | 2,658.2 | 7.61× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,869.7 | 245.2 | 7.63× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,242.5 | 293.0 | 7.65× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,506.8 | 588.8 | 7.65× faster |
| Output reuse: amax | 8 × 3, float64 | 2,060.6 | 268.4 | 7.68× faster |
| Output reuse: any | 512 × 3, float64 | 7,572.2 | 984.0 | 7.70× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,266.5 | 164.5 | 7.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,801.5 | 2,016.5 | 7.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,582.7 | 200.9 | 7.88× faster |
| diagflat | 32 elements | 4,198.7 | 532.4 | 7.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,126.0 | 395.5 | 7.90× faster |
| Output reuse: all | 8 × 3, float64 | 1,913.7 | 241.6 | 7.92× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,664.3 | 209.5 | 7.94× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,644.0 | 332.5 | 7.95× faster |
| Output reuse: amin | 8 × 3, float64 | 2,150.6 | 269.5 | 7.98× faster |
| Output reuse: any | 8 × 3, float64 | 1,910.0 | 238.9 | 7.99× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,426.1 | 1,050.8 | 8.02× faster |
| 2D vector dot product | pre-existing rows | 539.1 | 67.0 | 8.05× faster |
| nansum | 1,024 elements, finite/NaN | 7,098.5 | 881.6 | 8.05× faster |
| 3D vector dot product | pre-existing rows | 540.5 | 66.8 | 8.09× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,757.2 | 586.2 | 8.12× faster |
| any | 3 elements | 1,719.7 | 211.8 | 8.12× faster |
| mean | 1,024 elements | 2,629.7 | 323.5 | 8.13× faster |
| dot | 3 elements | 547.7 | 66.9 | 8.19× faster |
| unique: return index | 8 elements | 4,665.8 | 569.9 | 8.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,470.0 | 1,884.0 | 8.21× faster |
| zeros like | 3 elements | 961.0 | 116.9 | 8.22× faster |
| prod | 3 elements | 1,268.3 | 154.1 | 8.23× faster |
| linspace: dtype=int64 | 8 samples | 5,668.7 | 682.0 | 8.31× faster |
| clip | 3 elements | 1,852.9 | 222.0 | 8.35× faster |
| diagflat | 3 elements | 3,643.1 | 435.6 | 8.36× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,712.5 | 3,505.0 | 8.48× faster |
| Output reuse: amax | 512 × 3, float64 | 18,874.4 | 2,220.9 | 8.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,081.5 | 591.7 | 8.59× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,573.5 | 299.5 | 8.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,892.0 | 452.5 | 8.60× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,520.3 | 176.7 | 8.60× faster |
| linspace: dtype=float64 | 8 samples | 4,810.1 | 547.6 | 8.78× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,115.8 | 567.2 | 9.02× faster |
| squared length | 3 elements | 587.0 | 64.8 | 9.06× faster |
| isposinf | 3 elements | 1,574.2 | 172.6 | 9.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,995.5 | 438.0 | 9.12× faster |
| 3D vector squared length | pre-existing rows | 595.3 | 64.8 | 9.19× faster |
| linalg.det | 3 × 3 | 2,429.6 | 261.9 | 9.28× faster |
| determinant | 3 × 3 | 2,446.5 | 262.2 | 9.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,066.4 | 542.8 | 9.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,262.0 | 456.0 | 9.35× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,587.0 | 2,937.5 | 9.39× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,940.5 | 206.3 | 9.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,787.0 | 2,313.9 | 9.42× faster |
| 2D vector squared length | pre-existing rows | 609.5 | 64.7 | 9.42× faster |
| cumprod | 3 elements | 1,311.4 | 138.0 | 9.50× faster |
| linspace: dtype=bool | 8 samples | 5,296.1 | 552.5 | 9.59× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,619.7 | 168.3 | 9.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,409.3 | 2,222.2 | 9.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,414.9 | 2,219.3 | 9.65× faster |
| Output reuse: prod | 512 × 3, float64 | 8,626.8 | 892.6 | 9.66× faster |
| any | 1,024 elements | 2,062.9 | 211.5 | 9.75× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,938.6 | 601.0 | 9.88× faster |
| allclose | 1,024 elements | 18,616.9 | 1,815.6 | 10.25× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,949.3 | 189.3 | 10.30× faster |
| linspace: endpoint=False | 8 samples | 4,046.2 | 386.6 | 10.47× faster |
| linspace: retstep=True | 8 samples | 4,507.6 | 419.6 | 10.74× faster |
| amax | 3 elements | 1,226.6 | 113.1 | 10.85× faster |
| amin | 3 elements | 1,213.9 | 111.5 | 10.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,374.0 | 1,409.0 | 10.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,933.0 | 263.5 | 11.13× faster |
| sum | 3 elements | 1,242.7 | 111.1 | 11.19× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,944.8 | 349.3 | 11.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,899.6 | 344.6 | 11.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,211.9 | 195.2 | 11.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,406.0 | 1,357.5 | 11.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,096.0 | 270.8 | 11.43× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,077.2 | 267.4 | 11.51× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,560.0 | 557.8 | 11.76× faster |
| nansum | 3 elements, finite/NaN | 3,448.5 | 292.5 | 11.79× faster |
| mean | 3 elements | 2,177.4 | 183.1 | 11.89× faster |
| tile | 3 elements | 2,310.4 | 193.9 | 11.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,988.0 | 1,053.0 | 12.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,815.5 | 1,039.0 | 12.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,382.5 | 1,072.5 | 12.48× faster |
| roll | 1,024 elements | 6,237.2 | 493.1 | 12.65× faster |
| argwhere | 3 elements | 1,883.0 | 148.5 | 12.68× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,744.5 | 2,255.5 | 12.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,904.5 | 1,012.5 | 12.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 278,422.9 | 21,560.1 | 12.91× faster |
| 3D vector length (norm) | pre-existing rows | 1,044.4 | 80.8 | 12.93× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,439.3 | 4,666.6 | 12.95× faster |
| linalg.norm | 3 elements | 1,049.1 | 80.7 | 13.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,563.4 | 4,640.3 | 13.05× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,868.5 | 2,054.5 | 13.08× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,114.3 | 4,774.6 | 13.22× faster |
| 2D vector length (norm) | pre-existing rows | 1,058.7 | 79.9 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,876.0 | 1,044.0 | 13.29× faster |
| random.seed | seed value | 1,372.7 | 102.8 | 13.35× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,260.5 | 4,631.3 | 13.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,197.3 | 4,698.5 | 13.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,984.5 | 1,038.0 | 13.47× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,409.7 | 4,701.8 | 13.49× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 65,146.6 | 4,752.9 | 13.71× faster |
| all | 3 elements | 1,666.8 | 121.4 | 13.73× faster |
| distance | 3 elements | 1,586.3 | 115.2 | 13.77× faster |
| unique: axis=0, return counts | 512 × 2 | 198,381.1 | 14,403.1 | 13.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,561.2 | 1,201.2 | 13.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,806.0 | 996.0 | 13.86× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,983.4 | 215.2 | 13.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,449.5 | 4,643.9 | 13.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,067.6 | 4,662.6 | 13.96× faster |
| 3D vector distance | pre-existing rows | 1,606.6 | 113.9 | 14.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,109.0 | 982.0 | 14.37× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,312.2 | 4,792.6 | 14.46× faster |
| 2D vector distance | pre-existing rows | 1,635.6 | 113.0 | 14.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,468.5 | 1,059.0 | 14.61× faster |
| unique: axis=0, return index | 512 × 2 | 208,204.6 | 14,221.5 | 14.64× faster |
| unravel index | 1,024 elements | 15,439.8 | 1,054.6 | 14.64× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,609.8 | 4,725.0 | 14.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,201.0 | 353.0 | 14.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,570.5 | 1,056.5 | 14.74× faster |
| squared distance | 3 elements | 1,053.0 | 71.3 | 14.77× faster |
| random.randint | 3 elements | 4,020.5 | 268.7 | 14.96× faster |
| 2D vector squared distance | pre-existing rows | 1,061.1 | 70.7 | 15.01× faster |
| 3D vector squared distance | pre-existing rows | 1,072.1 | 71.4 | 15.02× faster |
| roll | 3 elements | 5,472.4 | 363.6 | 15.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,820.0 | 318.5 | 15.13× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,587.9 | 171.0 | 15.13× faster |
| normalize | 3 elements | 1,841.9 | 119.8 | 15.37× faster |
| Output reuse: mean | 8 × 3, float64 | 4,181.0 | 270.7 | 15.45× faster |
| 2D vector normalization | pre-existing rows | 1,866.8 | 120.0 | 15.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 232,128.0 | 14,902.2 | 15.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,336.0 | 787.0 | 15.67× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,092.9 | 4,588.6 | 15.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,189.5 | 758.0 | 16.08× faster |
| 3D vector normalization | pre-existing rows | 1,927.9 | 119.7 | 16.11× faster |
| linspace | 3 elements | 4,159.9 | 251.4 | 16.55× faster |
| Output reuse: var | 8 × 3, float64 | 10,160.3 | 612.7 | 16.58× faster |
| Output reuse: std | 8 × 3, float64 | 10,590.3 | 633.1 | 16.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,509.0 | 746.5 | 16.76× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,239.0 | 191.9 | 16.88× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,348.5 | 3,597.5 | 17.05× faster |
| nanmax | 3 elements, finite/NaN | 2,379.5 | 138.3 | 17.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,510.5 | 720.5 | 17.36× faster |
| nanmin | 3 elements, finite/NaN | 2,389.2 | 137.1 | 17.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,343.5 | 763.5 | 17.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,349.5 | 763.0 | 17.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,223.9 | 3,490.6 | 17.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,981.4 | 3,525.1 | 17.87× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,989.0 | 3,444.5 | 18.29× faster |
| unique: return counts | 8 elements | 9,138.3 | 497.8 | 18.36× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,300.8 | 828.9 | 18.46× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,004.9 | 267.2 | 18.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,308.5 | 705.5 | 18.86× faster |
| Arguments: unique equal nan | 8 elements | 8,657.8 | 458.7 | 18.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,496.5 | 712.5 | 18.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,194.5 | 521.5 | 21.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,477.0 | 483.4 | 21.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,986.1 | 2,755.1 | 21.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,885.5 | 544.0 | 21.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,339.5 | 501.5 | 22.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,623.5 | 511.0 | 22.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,307.7 | 802.5 | 22.81× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,028.8 | 482.4 | 22.86× faster |
| Arguments: var correction | 8 × 3, float64 | 10,234.2 | 439.7 | 23.28× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,156.8 | 425.2 | 23.89× faster |
| Array protocol: contains | 3 int64 elements | 1,592.4 | 65.5 | 24.31× faster |
| Arguments: std correction | 8 × 3, float64 | 10,698.1 | 438.4 | 24.40× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,646.5 | 433.1 | 24.58× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,796.0 | 516.0 | 24.80× faster |
| Arguments: unique options | 8 elements | 18,788.7 | 756.5 | 24.84× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,790.0 | 505.5 | 25.30× faster |
| isclose | 3 elements | 13,359.3 | 502.4 | 26.59× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,937.5 | 520.0 | 26.80× faster |
| unique | 3 elements | 7,176.0 | 267.7 | 26.81× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,330.0 | 511.5 | 28.02× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,751.6 | 2,010.8 | 28.72× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,554.7 | 1,995.1 | 28.85× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,346.1 | 1,969.3 | 30.64× faster |
| std | 3 elements | 9,095.5 | 286.2 | 31.78× faster |
| allclose | 3 elements | 14,886.7 | 350.9 | 42.42× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,175.0 | 861.5 | 50.12× faster |
| unique: axis=0, return index | 8 × 2 | 33,826.4 | 651.9 | 51.89× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,123.6 | 876.5 | 59.47× faster |
| unique: axis=0, return counts | 8 × 2 | 40,099.2 | 666.4 | 60.17× faster |
| 3D vector cross product | pre-existing rows | 14,662.9 | 125.8 | 116.56× faster |
| cross | 3 elements | 14,824.1 | 125.8 | 117.84× faster |
| Array protocol: repr | 3 int64 elements | 21,611.5 | 106.0 | 203.88× faster |
| coplanar | 4 points | 19,872.4 | 67.5 | 294.41× faster |
| coplanar | 1,024 points | 1,092,659.5 | 2,327.8 | 469.40× faster |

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
