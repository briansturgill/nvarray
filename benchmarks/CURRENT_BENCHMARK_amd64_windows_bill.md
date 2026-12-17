# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-16 17:32 Mountain Standard Time on **bill**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2086/2125**
Median nvarray vs NumPy: **3.40× faster** · Average nvarray vs NumPy: **5.58× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 13,070.0 | 27,070.0 | 2.07× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,510.0 | 16,790.0 | 1.97× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 31,072.5 | 49,696.0 | 1.60× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 880.0 | 1,370.0 | 1.56× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 890.0 | 1,365.0 | 1.53× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 880.0 | 1,330.0 | 1.51× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 29,175.0 | 42,820.0 | 1.47× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 9,603.5 | 13,149.0 | 1.37× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 9,693.5 | 12,980.0 | 1.34× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,943.5 | 5,237.5 | 1.33× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 10,267.0 | 13,299.5 | 1.30× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,508.0 | 10,998.0 | 1.29× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 31,117.0 | 39,905.0 | 1.28× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 632.5 | 807.5 | 1.28× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 10,264.5 | 12,953.0 | 1.26× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 11,890.5 | 14,987.0 | 1.26× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 12,135.5 | 15,062.0 | 1.24× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 12,178.5 | 15,026.0 | 1.23× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,657.0 | 10,672.0 | 1.23× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 643.0 | 766.0 | 1.19× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 9,056.5 | 10,781.5 | 1.19× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,784.5 | 10,397.0 | 1.18× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 622.5 | 731.5 | 1.18× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,952.5 | 10,474.0 | 1.17× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 668.5 | 778.0 | 1.16× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, row-major output | 30,575.5 | 34,613.5 | 1.13× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,842.0 | 10,000.5 | 1.13× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 9,754.5 | 11,032.0 | 1.13× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,935.5 | 11,065.0 | 1.11× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 10,207.5 | 11,079.0 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 93.5 | 99.0 | 1.06× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 26,600.0 | 28,015.0 | 1.05× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 15,663.0 | 16,438.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 95.5 | 99.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 94.0 | 97.0 | 1.03× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 231.1 | 238.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 94.5 | 97.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 49.9 | 51.2 | 1.03× slower |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 150.0 | same speed |
| Column-major output: square | 128 × 256, float64, transposed | 10,120.5 | 10,079.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.0 | 52.3 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,580.0 | 22,121.5 | 1.02× faster |
| Array method: tobytes | 3 elements | 100.5 | 98.2 | 1.02× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 58,866.5 | 56,709.5 | 1.04× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 593.5 | 562.5 | 1.06× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,888.0 | 16,701.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,350.0 | 18,045.0 | 1.07× faster |
| Array method: tolist | 3 elements | 132.0 | 121.2 | 1.09× faster |
| log10 | 1,024 elements | 5,999.0 | 5,495.0 | 1.09× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 32,052.0 | 29,323.0 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 7,780.0 | 7,040.0 | 1.11× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 593.0 | 534.5 | 1.11× faster |
| arcsinh | 1,024 elements | 18,830.0 | 16,891.0 | 1.11× faster |
| arcsin | 1,024 elements | 6,826.5 | 6,116.5 | 1.12× faster |
| expm1 | 1,024 elements | 6,423.5 | 5,692.5 | 1.13× faster |
| log2 | 1,024 elements | 9,264.5 | 8,196.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,203.0 | 15,215.0 | 1.13× faster |
| sinh | 1,024 elements | 8,808.5 | 7,743.5 | 1.14× faster |
| Output reuse: log | 512 × 3, float64 | 8,165.0 | 7,175.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,097.5 | 67,740.0 | 1.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,580.0 | 8,360.0 | 1.15× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 23,344.5 | 20,369.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 336.7 | 292.5 | 1.15× faster |
| log1p | 1,024 elements | 8,084.0 | 7,007.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 24,868.0 | 21,507.5 | 1.16× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,471.0 | 79,857.0 | 1.16× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 23,407.0 | 20,164.5 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,840.5 | 59,288.0 | 1.16× faster |
| Output reuse: log2 | 512 × 3, float64 | 14,000.0 | 12,055.0 | 1.16× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 638.0 | 548.0 | 1.16× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,850.0 | 9,310.0 | 1.17× faster |
| sin out | 512 elements | 3,160.0 | 2,710.0 | 1.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Column-major output: square | 16 × 8, float64, transposed | 598.0 | 510.5 | 1.17× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,235.0 | 8,640.0 | 1.18× faster |
| log | 1,024 elements | 6,092.5 | 5,143.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,452.0 | 46,620.5 | 1.19× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,000.0 | 7,510.0 | 1.20× faster |
| exp | 1,024 elements | 5,784.5 | 4,819.5 | 1.20× faster |
| Output reuse: tan | 512 × 3, float64 | 6,710.0 | 5,590.0 | 1.20× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,690.0 | 8,055.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,733.6 | 2,261.1 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 208.0 | 172.0 | 1.21× faster |
| arctan | 1,024 elements | 5,946.5 | 4,904.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 253.0 | 207.5 | 1.22× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 59,068.5 | 48,161.5 | 1.23× faster |
| Array method: reshape | 1,024 elements | 213.1 | 173.6 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 663.5 | 534.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,502.0 | 11,529.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,600.0 | 10,760.0 | 1.26× faster |
| Output reuse: signbit | 512 × 3, float64 | 620.0 | 490.0 | 1.27× faster |
| Array method: transpose | 3 elements | 251.5 | 198.5 | 1.27× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 652.5 | 513.5 | 1.27× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,890.0 | 10,730.0 | 1.29× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,092.0 | 6,987.5 | 1.30× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 18,963.5 | 14,345.5 | 1.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.5 | 130.0 | 1.33× faster |
| Output reuse: cos | 512 × 3, float64 | 4,950.0 | 3,685.0 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,700.0 | 1,250.0 | 1.36× faster |
| Output reuse: isfinite | 512 × 3, float64 | 670.0 | 490.0 | 1.37× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 19,655.5 | 14,329.0 | 1.37× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 27,685.0 | 20,162.5 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 19,589.5 | 14,241.0 | 1.38× faster |
| Column-major output: add | 128 × 256, int64, transposed | 19,727.0 | 14,331.5 | 1.38× faster |
| Array method: reshape | 3 elements | 214.4 | 155.4 | 1.38× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,261.0 | 3,079.5 | 1.38× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 9,741.0 | 6,919.0 | 1.41× faster |
| float64 | scalar 1,024 | 134.0 | 95.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,342.2 | 2,357.5 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 136.0 | 95.0 | 1.43× faster |
| Output reuse: divide | 512 × 3, float64 | 1,390.0 | 970.0 | 1.43× faster |
| iterable | 1,024 elements | 124.0 | 86.5 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: sin | 512 × 3, float64 | 5,320.0 | 3,665.0 | 1.45× faster |
| power | 3 elements | 480.5 | 329.1 | 1.46× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,166.5 | 797.5 | 1.46× faster |
| iterable | 3 elements | 125.0 | 85.0 | 1.47× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 26,186.0 | 17,799.5 | 1.47× faster |
| Output reuse: isinf | 512 × 3, float64 | 680.0 | 460.0 | 1.48× faster |
| sqrt | 1,024 elements | 1,121.1 | 756.2 | 1.48× faster |
| pow | 3 elements | 489.2 | 328.9 | 1.49× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| floor | 1,024 elements | 698.5 | 465.4 | 1.50× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 860.0 | 570.0 | 1.51× faster |
| add | 3 elements | 420.6 | 277.7 | 1.51× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 730.0 | 1.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,730.0 | 1,795.0 | 1.52× faster |
| ceil | 1,024 elements | 709.9 | 466.3 | 1.52× faster |
| Output reuse: log1p | 8 × 3, float64 | 530.0 | 345.0 | 1.54× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 21,637.5 | 14,032.5 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| multiply | 3 elements | 423.8 | 272.5 | 1.56× faster |
| sqrt out | 512 elements | 810.0 | 520.0 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,600.0 | 1.56× faster |
| trunc | 1,024 elements | 788.0 | 503.5 | 1.57× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,867.0 | 1,192.0 | 1.57× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 781.9 | 496.2 | 1.58× faster |
| 2D vector addition | pre-existing rows | 473.6 | 300.0 | 1.58× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| fmin | 1,024 elements | 871.0 | 542.5 | 1.61× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,300.0 | 1.62× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 524.5 | 324.0 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Array method: ravel | 3 elements | 147.0 | 90.3 | 1.63× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,767.0 | 3,538.5 | 1.63× faster |
| fmax | 1,024 elements | 891.5 | 547.0 | 1.63× faster |
| subtract | 3 elements | 431.3 | 263.8 | 1.63× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,708.5 | 1,655.5 | 1.64× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 556.0 | 339.0 | 1.64× faster |
| 3D vector addition | pre-existing rows | 470.2 | 286.5 | 1.64× faster |
| maximum | 1,024 elements | 813.6 | 495.7 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,620.0 | 15,580.0 | 1.64× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 594.0 | 361.0 | 1.65× faster |
| Column-major output: less | 16 × 8, float64, transposed | 510.0 | 309.0 | 1.65× faster |
| negative | 1,024 elements | 673.5 | 406.8 | 1.66× faster |
| Array method: ravel | 1,024 elements | 149.4 | 90.1 | 1.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,960.0 | 15,635.0 | 1.66× faster |
| nvarray | 3 elements | 192.4 | 115.8 | 1.66× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 42,598.5 | 25,626.5 | 1.66× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 515.5 | 310.0 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| linalg.norm | 1,024 elements | 1,466.5 | 878.7 | 1.67× faster |
| remainder | 3 elements | 469.1 | 280.6 | 1.67× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 553.5 | 330.5 | 1.67× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,080.8 | 2,433.2 | 1.68× faster |
| mod | 3 elements | 469.3 | 279.4 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 505.0 | 300.0 | 1.68× faster |
| greater equal | 1,024 elements | 684.9 | 403.1 | 1.70× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 547.0 | 321.5 | 1.70× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,878.1 | 4,021.2 | 1.71× faster |
| greater | 1,024 elements | 695.5 | 405.9 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| isfinite | 1,024 elements | 743.0 | 431.5 | 1.72× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,970.0 | 15,645.0 | 1.72× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| fmin.different | 1,024 elements | 836.0 | 484.5 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 1,040.0 | 600.0 | 1.73× faster |
| 3D vector component-wise multiplication | pre-existing rows | 474.8 | 272.8 | 1.74× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,170.0 | 670.0 | 1.75× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 543.0 | 310.5 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| empty | 3 elements | 189.8 | 108.4 | 1.75× faster |
| interp.periodic | 1,024 elements | 50,025.5 | 28,554.0 | 1.75× faster |
| true divide | 1,024 elements | 1,011.6 | 576.7 | 1.75× faster |
| 2D vector component-wise multiplication | pre-existing rows | 472.4 | 269.0 | 1.76× faster |
| divide | 1,024 elements | 992.9 | 563.6 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 608.0 | 345.0 | 1.76× faster |
| Output reuse: rint | 512 × 3, float64 | 760.0 | 430.0 | 1.77× faster |
| mod | 1,024 elements | 14,961.5 | 8,410.5 | 1.78× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 640.5 | 360.0 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 730.0 | 410.0 | 1.78× faster |
| remainder | 1,024 elements | 14,986.0 | 8,396.7 | 1.78× faster |
| integer true divide | 1,024 elements, int64 | 2,566.6 | 1,433.3 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 2,579.9 | 1,434.7 | 1.80× faster |
| round.decimals | 3 elements | 2,885.0 | 1,604.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,350.0 | 1,300.0 | 1.81× faster |
| logical and | 1,024 elements | 1,564.4 | 864.7 | 1.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 980.0 | 540.0 | 1.81× faster |
| Column-major output: add | 16 × 8, float64, transposed | 619.0 | 340.5 | 1.82× faster |
| Array protocol: unpickle | 3 int64 elements | 3,620.9 | 1,990.0 | 1.82× faster |
| zeros | 1,024 elements | 321.7 | 176.8 | 1.82× faster |
| minimum | 1,024 elements | 859.6 | 472.2 | 1.82× faster |
| floor divide | 3 elements | 471.9 | 257.0 | 1.84× faster |
| Array method: min | 1,024 elements | 869.5 | 473.0 | 1.84× faster |
| Array method: astype | 1,024 elements | 1,054.2 | 573.1 | 1.84× faster |
| fabs | 3 elements | 430.0 | 233.5 | 1.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 2,000.0 | 1.85× faster |
| bitwise xor | 3 elements | 411.0 | 221.1 | 1.86× faster |
| trunc | 3 elements | 430.5 | 231.5 | 1.86× faster |
| absolute | 1,024 elements | 720.4 | 387.3 | 1.86× faster |
| integer abs | 1,024 elements, int64 | 1,029.4 | 553.4 | 1.86× faster |
| abs | 1,024 elements | 722.7 | 388.4 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 290.0 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 290.0 | 1.86× faster |
| zeros | 3 elements | 197.2 | 105.7 | 1.87× faster |
| normalize | 1,024 elements | 3,049.1 | 1,629.5 | 1.87× faster |
| ndim | 1,024 elements | 205.0 | 109.5 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| ndim | 3 elements | 214.5 | 114.0 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,624.8 | 1,394.8 | 1.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,600.0 | 850.0 | 1.88× faster |
| integer absolute | 1,024 elements, int64 | 1,052.5 | 559.1 | 1.88× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 17,777.5 | 9,427.5 | 1.89× faster |
| less equal | 1,024 elements | 715.4 | 378.9 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| less | 1,024 elements | 722.1 | 381.9 | 1.89× faster |
| integer pow | 1,024 elements, int64 | 2,118.7 | 1,120.4 | 1.89× faster |
| equal | 1,024 elements | 722.3 | 381.7 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| empty like | 3 elements | 342.0 | 180.5 | 1.89× faster |
| nvarray | 1,024 elements | 354.8 | 187.0 | 1.90× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,540.0 | 11,865.0 | 1.90× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,278.0 | 671.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: square | 512 × 3, float64 | 785.0 | 410.0 | 1.91× faster |
| Array method: max | 1,024 elements | 863.3 | 450.6 | 1.92× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,290.0 | 2,760.0 | 1.92× faster |
| size | 3 elements | 246.5 | 128.5 | 1.92× faster |
| integer power | 1,024 elements, int64 | 2,123.1 | 1,105.0 | 1.92× faster |
| integer add | 3 elements, int64 | 408.3 | 212.3 | 1.92× faster |
| size | 1,024 elements | 247.5 | 128.5 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,700.0 | 9,700.0 | 1.93× faster |
| Output reuse: greater equal | 512 × 3, float64 | 870.0 | 450.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,400.0 | 9,450.0 | 1.95× faster |
| arcsinh | 3 elements | 465.5 | 239.0 | 1.95× faster |
| Array protocol: pickle | 3 int64 elements | 5,479.6 | 2,808.7 | 1.95× faster |
| not equal | 1,024 elements | 692.4 | 354.1 | 1.96× faster |
| bitwise or | 3 elements | 423.2 | 216.3 | 1.96× faster |
| Output reuse: tan | 8 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| isscalar | 1,024 elements | 649.5 | 330.0 | 1.97× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,400.0 | 710.0 | 1.97× faster |
| subtract | 1,024 elements | 793.9 | 401.2 | 1.98× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 475.0 | 240.0 | 1.98× faster |
| fromiter | 3 elements | 633.5 | 319.5 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 615.0 | 310.0 | 1.98× faster |
| integer multiply | 3 elements, int64 | 411.3 | 207.2 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,300.0 | 9,700.0 | 1.99× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,600.0 | 5,800.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,680.0 | 840.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| multiply | 1,024 elements | 803.6 | 401.7 | 2.00× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,195.5 | 4,582.0 | 2.01× faster |
| arcsin | 3 elements | 435.5 | 217.0 | 2.01× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,615.0 | 1,300.0 | 2.01× faster |
| frombuffer.writable | 1,024 elements | 253.5 | 126.0 | 2.01× faster |
| integer mod | 1,024 elements, int64 | 7,889.5 | 3,917.7 | 2.01× faster |
| right shift | 3 elements | 421.4 | 208.7 | 2.02× faster |
| isscalar | 3 elements | 666.5 | 330.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,000.0 | 8,900.0 | 2.02× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 668.0 | 329.5 | 2.03× faster |
| Output reuse: sign | 512 × 3, float64 | 1,430.0 | 705.0 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 489.8 | 241.0 | 2.03× faster |
| left shift | 3 elements | 423.5 | 207.9 | 2.04× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 703.5 | 344.5 | 2.04× faster |
| integer operator.power | 1,024 elements, int64 | 2,222.6 | 1,087.5 | 2.04× faster |
| Output reuse: greater | 512 × 3, float64 | 920.0 | 450.0 | 2.04× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,785.0 | 1,360.0 | 2.05× faster |
| exp | 3 elements | 437.5 | 213.5 | 2.05× faster |
| argmax | 1,024 elements | 1,282.0 | 625.5 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,000.0 | 2.05× faster |
| integer remainder | 1,024 elements, int64 | 7,923.8 | 3,859.5 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| logical or | 3 elements | 433.7 | 210.9 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,750.0 | 2.06× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,750.0 | 850.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,800.0 | 13,000.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 8,800.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| array | 3 elements | 379.7 | 183.4 | 2.07× faster |
| expm1 | 3 elements | 455.5 | 220.0 | 2.07× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,450.0 | 700.0 | 2.07× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,007.6 | 3,863.2 | 2.07× faster |
| arctan | 3 elements | 412.5 | 199.0 | 2.07× faster |
| log2 | 3 elements | 437.5 | 211.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,500.0 | 9,400.0 | 2.07× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,103.0 | 531.6 | 2.07× faster |
| frombuffer.writable | 3 elements | 256.5 | 123.5 | 2.08× faster |
| empty | 1,024 elements | 248.6 | 119.6 | 2.08× faster |
| power | 1,024 elements | 17,869.5 | 8,588.0 | 2.08× faster |
| radians | 3 elements | 376.1 | 180.7 | 2.08× faster |
| square | 3 elements | 432.0 | 207.5 | 2.08× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,625.0 | 780.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 4,700.0 | 2.09× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,470.0 | 705.0 | 2.09× faster |
| integer subtract | 3 elements, int64 | 410.6 | 196.6 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| integer less | 1,024 elements, int64 | 767.3 | 367.0 | 2.09× faster |
| sinh | 3 elements | 460.5 | 220.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,500.0 | 12,650.0 | 2.09× faster |
| log1p | 3 elements | 411.0 | 196.0 | 2.10× faster |
| logical xor | 3 elements | 447.3 | 212.5 | 2.10× faster |
| degrees | 3 elements | 371.8 | 176.6 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,390.0 | 660.0 | 2.11× faster |
| pow | 1,024 elements | 17,920.5 | 8,508.5 | 2.11× faster |
| Output reuse: amax | 512 × 3, float64 | 15,220.0 | 7,225.0 | 2.11× faster |
| deg2rad | 3 elements | 383.2 | 181.7 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 465.0 | 220.0 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,400.0 | 12,950.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,950.0 | 8,950.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,080.0 | 510.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,500.0 | 12,500.0 | 2.12× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,767.0 | 10,265.5 | 2.12× faster |
| Output reuse: negative | 512 × 3, float64 | 870.0 | 410.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| Column-major output: add | 16 × 8, int64, transposed | 656.5 | 308.5 | 2.13× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,512.0 | 710.5 | 2.13× faster |
| integer pow | 3 elements, int64 | 407.3 | 191.3 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,000.0 | 12,200.0 | 2.13× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 680.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 1,110.0 | 520.0 | 2.13× faster |
| rad2deg | 3 elements | 376.6 | 176.3 | 2.14× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,970.0 | 1,390.0 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 435.7 | 203.9 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,700.0 | 5,000.0 | 2.14× faster |
| log | 3 elements | 427.0 | 199.5 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 350.0 | 2.14× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,050.0 | 490.0 | 2.14× faster |
| Output reuse: less | 512 × 3, float64 | 880.0 | 410.0 | 2.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 880.0 | 410.0 | 2.15× faster |
| matmul | 1,024 elements | 1,028.9 | 478.4 | 2.15× faster |
| arctan2 | 1,024 elements | 13,470.0 | 6,262.8 | 2.15× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,400.0 | 650.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Array method: copy | 3 elements | 269.4 | 124.8 | 2.16× faster |
| integer less equal | 3 elements, int64 | 419.7 | 194.4 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,150.0 | 3,300.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| isinf | 1,024 elements | 774.0 | 357.0 | 2.17× faster |
| integer less equal | 1,024 elements, int64 | 823.8 | 379.4 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| bitwise and | 3 elements | 416.0 | 191.3 | 2.17× faster |
| Output reuse: amin | 512 × 3, float64 | 15,565.0 | 7,155.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.0 | 3,400.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,300.0 | 11,600.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,650.0 | 2.18× faster |
| integer greater | 1,024 elements, int64 | 765.5 | 350.2 | 2.19× faster |
| integer power | 3 elements, int64 | 410.8 | 187.9 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,950.0 | 1,800.0 | 2.19× faster |
| arctan2 | 3 elements | 449.7 | 204.7 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,600.0 | 12,100.0 | 2.20× faster |
| cumprod | 1,024 elements | 4,855.4 | 2,208.3 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,300.0 | 8,750.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| sqrt out | 8 elements | 420.0 | 190.0 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| isnan | 3 elements | 427.0 | 193.0 | 2.21× faster |
| integer greater equal | 1,024 elements, int64 | 783.2 | 352.7 | 2.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,000.0 | 5,400.0 | 2.22× faster |
| integer maximum | 1,024 elements, int64 | 798.0 | 359.0 | 2.22× faster |
| signbit | 3 elements | 417.5 | 187.5 | 2.23× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,270.0 | 570.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,650.0 | 5,200.0 | 2.24× faster |
| isinf | 3 elements | 429.0 | 191.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| dot | 1,024 elements | 836.1 | 371.1 | 2.25× faster |
| Array method: flatten | 3 elements | 275.6 | 122.3 | 2.25× faster |
| Output reuse: abs | 512 × 3, float64 | 880.0 | 390.0 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,940.0 | 2,180.0 | 2.27× faster |
| integer not equal | 3 elements, int64 | 414.7 | 183.0 | 2.27× faster |
| integer remainder | 3 elements, int64 | 431.0 | 190.1 | 2.27× faster |
| integer less | 3 elements, int64 | 417.4 | 183.7 | 2.27× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 34,453.0 | 15,162.5 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer mod | 3 elements, int64 | 430.5 | 188.7 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,500.0 | 11,600.0 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 480.0 | 210.0 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 416.6 | 182.2 | 2.29× faster |
| equal | 3 elements | 441.4 | 192.7 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: floor | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: ceil | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| 3D vector subtraction | pre-existing rows | 567.7 | 246.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,000.0 | 7,800.0 | 2.31× faster |
| less equal | 3 elements | 443.9 | 192.2 | 2.31× faster |
| not equal | 3 elements | 440.8 | 190.4 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| greater | 3 elements | 444.2 | 191.4 | 2.32× faster |
| isfinite | 3 elements | 442.5 | 190.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,100.0 | 10,800.0 | 2.32× faster |
| integer equal | 3 elements, int64 | 430.2 | 185.0 | 2.33× faster |
| Arguments: searchsorted right | 512 elements | 1,070.0 | 460.0 | 2.33× faster |
| hypot | 3 elements | 429.4 | 184.2 | 2.33× faster |
| less | 3 elements | 442.1 | 189.5 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| integer negative | 1,024 elements, int64 | 662.4 | 283.7 | 2.33× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,125.0 | 480.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,050.0 | 3,000.0 | 2.35× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,580.0 | 670.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,900.0 | 2,500.0 | 2.36× faster |
| column stack | 1,024 elements | 3,505.0 | 1,483.5 | 2.36× faster |
| floor | 3 elements | 395.4 | 167.0 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| floor divide | 1,024 elements | 14,968.5 | 6,318.2 | 2.37× faster |
| integer operator.add | 3 elements, int64 | 454.5 | 191.6 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 44,665.5 | 18,798.5 | 2.38× faster |
| Output reuse: not equal | 512 × 3, float64 | 880.0 | 370.0 | 2.38× faster |
| integer greater | 3 elements, int64 | 431.1 | 181.2 | 2.38× faster |
| operator.matmul | 1,024 elements | 990.0 | 416.0 | 2.38× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 260.0 | 2.38× faster |
| Array method: astype | 3 elements | 369.4 | 154.9 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| where(condition): 1d | 8 elements | 430.0 | 180.0 | 2.39× faster |
| Arguments: astype dtype | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| Output reuse: signbit | 8 × 3, float64 | 395.0 | 165.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,000.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| integer operator.greater equal | 1,024 elements, int64 | 860.7 | 357.6 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,150.0 | 10,850.0 | 2.41× faster |
| copysign | 3 elements | 445.0 | 184.5 | 2.41× faster |
| ceil | 3 elements | 394.6 | 163.6 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 2,900.0 | 2.41× faster |
| Arguments: bincount weights | 8 elements | 580.0 | 240.0 | 2.42× faster |
| operator.right shift | 3 elements | 461.2 | 190.8 | 2.42× faster |
| around.decimals | 3 elements | 2,700.0 | 1,116.0 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| rint | 1,024 elements | 757.5 | 312.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| integer operator.multiply | 3 elements, int64 | 459.9 | 189.3 | 2.43× faster |
| inner | 1,024 elements | 1,015.0 | 416.5 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| frombuffer | 1,024 elements | 276.0 | 113.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,400.0 | 10,800.0 | 2.44× faster |
| frombuffer | 3 elements | 277.5 | 113.5 | 2.44× faster |
| logical or | 1,024 elements | 1,566.8 | 640.6 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,550.0 | 8,400.0 | 2.45× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,400.0 | 980.0 | 2.45× faster |
| integer equal | 1,024 elements, int64 | 731.9 | 298.7 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,550.0 | 2.45× faster |
| logical and | 3 elements | 448.9 | 182.9 | 2.45× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,650.0 | 1,485.0 | 2.46× faster |
| rint | 3 elements | 423.0 | 172.0 | 2.46× faster |
| operator.left shift | 3 elements | 462.4 | 188.0 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 640.0 | 260.0 | 2.46× faster |
| integer not equal | 1,024 elements, int64 | 764.0 | 309.9 | 2.47× faster |
| copy | 3 elements | 524.0 | 212.5 | 2.47× faster |
| arccos | 3 elements | 369.2 | 149.7 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: equal | 512 × 3, float64 | 890.0 | 360.0 | 2.47× faster |
| integer operator.less | 1,024 elements, int64 | 820.1 | 331.5 | 2.47× faster |
| log10 | 3 elements | 506.0 | 204.5 | 2.47× faster |
| greater equal | 3 elements | 445.3 | 179.7 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,150.0 | 4,900.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,300.0 | 10,600.0 | 2.48× faster |
| integer divmod | 3 elements, int64 | 1,059.5 | 426.8 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 165.0 | 2.48× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,122.0 | 451.5 | 2.49× faster |
| squeeze | 1 × 16 × 64 | 368.0 | 148.0 | 2.49× faster |
| signbit | 1,024 elements | 928.5 | 372.5 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,700.0 | 7,100.0 | 2.49× faster |
| operator.divmod | 3 elements | 1,124.2 | 450.8 | 2.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,750.0 | 7,900.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| fmin | 3 elements | 481.0 | 191.5 | 2.51× faster |
| Output reuse: remainder | 8 × 3, float64 | 980.0 | 390.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,900.0 | 7,500.0 | 2.52× faster |
| logical not | 1,024 elements | 1,168.1 | 462.5 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,250.0 | 8,400.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,600.0 | 2.53× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,230.0 | 880.0 | 2.53× faster |
| transpose | 16 × 64 | 403.0 | 159.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,500.0 | 6,900.0 | 2.54× faster |
| reshape | 3 elements | 690.0 | 272.0 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,300.0 | 2.54× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 660.0 | 260.0 | 2.54× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| maximum | 3 elements | 438.8 | 172.2 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,250.0 | 9,900.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,900.0 | 7,800.0 | 2.55× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 781.0 | 306.0 | 2.55× faster |
| integer operator.subtract | 3 elements, int64 | 458.1 | 179.2 | 2.56× faster |
| isnan | 1,024 elements | 702.0 | 274.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| integer negative | 3 elements, int64 | 381.9 | 148.8 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,700.0 | 3,000.0 | 2.57× faster |
| sin | 3 elements | 379.9 | 147.7 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,985.0 | 770.0 | 2.58× faster |
| squared distance | 1,024 elements | 2,086.7 | 809.3 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| operator.floordiv | 3 elements | 487.8 | 189.0 | 2.58× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,153.0 | 446.5 | 2.58× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,606.5 | 622.0 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,100.0 | 10,100.0 | 2.58× faster |
| integer operator.less equal | 1,024 elements, int64 | 868.1 | 335.7 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,150.0 | 10,100.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,900.0 | 10,000.0 | 2.59× faster |
| integer operator.greater | 1,024 elements, int64 | 860.7 | 332.3 | 2.59× faster |
| add | 1,024 elements | 771.7 | 297.9 | 2.59× faster |
| concatenate | 3 elements | 774.0 | 298.5 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 6,615.0 | 2,550.0 | 2.59× faster |
| 2D vector absolute value | pre-existing rows | 412.5 | 158.9 | 2.60× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 46,990.0 | 18,087.5 | 2.60× faster |
| transpose | 1 × 3 | 404.0 | 155.5 | 2.60× faster |
| bitwise not | 3 elements | 382.8 | 147.3 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| where(condition): 2d | 8 × 2 | 780.0 | 300.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,000.0 | 2.60× faster |
| integer operator.power | 3 elements, int64 | 450.3 | 173.1 | 2.60× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 866.0 | 332.0 | 2.61× faster |
| minimum | 3 elements | 441.3 | 169.0 | 2.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 450.9 | 172.6 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,700.0 | 2.62× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| integer operator.bitwise and | 3 elements, int64 | 463.4 | 176.5 | 2.63× faster |
| cos | 3 elements | 379.6 | 144.5 | 2.63× faster |
| tan | 3 elements | 384.8 | 146.1 | 2.63× faster |
| reshape | 1,024 elements | 781.0 | 296.5 | 2.63× faster |
| 3D vector absolute value | pre-existing rows | 408.3 | 154.7 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,000.0 | 2.65× faster |
| integer minimum | 3 elements, int64 | 417.0 | 157.2 | 2.65× faster |
| Arguments: interp period | 512 elements | 20,985.0 | 7,905.0 | 2.65× faster |
| divide | 3 elements | 385.5 | 145.2 | 2.65× faster |
| atleast 1d | 3 elements | 300.5 | 113.0 | 2.66× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 435.5 | 163.5 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,950.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| integer maximum | 3 elements, int64 | 421.1 | 157.9 | 2.67× faster |
| integer operator.remainder | 3 elements, int64 | 467.7 | 175.3 | 2.67× faster |
| sign | 3 elements | 386.6 | 144.9 | 2.67× faster |
| shape | 3 elements | 239.0 | 89.5 | 2.67× faster |
| shape | 1,024 elements | 239.0 | 89.5 | 2.67× faster |
| logical xor | 1,024 elements | 2,136.2 | 799.7 | 2.67× faster |
| bitwise invert | 3 elements | 394.0 | 147.2 | 2.68× faster |
| 2D vector component-wise division | pre-existing rows | 538.6 | 201.1 | 2.68× faster |
| operator.xor | 3 elements | 459.5 | 171.5 | 2.68× faster |
| invert | 3 elements | 397.0 | 148.0 | 2.68× faster |
| Array method: flatten | 1,024 elements | 508.6 | 189.5 | 2.68× faster |
| integer operator.bitwise or | 3 elements, int64 | 470.8 | 175.4 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| interp.unordered | 1,024 elements | 38,122.0 | 14,097.5 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| integer operator.negative | 1,024 elements, int64 | 714.1 | 263.7 | 2.71× faster |
| fmax | 3 elements | 471.5 | 174.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,100.0 | 2,250.0 | 2.71× faster |
| atleast 1d | 1,024 elements | 301.0 | 111.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,600.0 | 2.72× faster |
| linspace: dtype=float64 | 512 samples | 6,080.0 | 2,230.0 | 2.73× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| positive | 3 elements | 394.2 | 144.2 | 2.73× faster |
| result type | 1,024 elements | 233.7 | 85.4 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,830.0 | 1,030.0 | 2.75× faster |
| Array protocol: contains | 1,024 int64 elements | 2,194.2 | 798.2 | 2.75× faster |
| bincount | 3 elements | 433.0 | 157.5 | 2.75× faster |
| Array method: copy | 1,024 elements | 513.9 | 186.9 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,650.0 | 600.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 200.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| integer operator.greater | 3 elements, int64 | 458.0 | 166.0 | 2.76× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 883.5 | 320.0 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 1,900.0 | 2.76× faster |
| atleast 2d | 1,024 elements | 553.0 | 200.0 | 2.77× faster |
| atleast 2d | 3 elements | 554.5 | 200.0 | 2.77× faster |
| broadcast shapes | 3 elements | 1,434.5 | 517.0 | 2.77× faster |
| integer operator.less | 3 elements, int64 | 456.8 | 164.6 | 2.78× faster |
| integer positive | 3 elements, int64 | 377.5 | 136.0 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| count nonzero | 3 elements | 322.5 | 116.0 | 2.78× faster |
| true divide | 3 elements | 412.5 | 148.3 | 2.78× faster |
| integer absolute | 3 elements, int64 | 385.6 | 138.6 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| nonzero | 3 elements | 609.5 | 219.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| integer operator.not equal | 3 elements, int64 | 481.9 | 172.7 | 2.79× faster |
| integer abs | 3 elements, int64 | 386.9 | 138.5 | 2.79× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.greater equal | 3 elements, int64 | 465.3 | 165.8 | 2.81× faster |
| unravel index | 3 elements | 927.0 | 330.0 | 2.81× faster |
| integer operator.less equal | 3 elements, int64 | 465.3 | 165.2 | 2.82× faster |
| square | 1,024 elements | 780.5 | 277.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,050.0 | 2.83× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,500.0 | 1,590.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 1,800.0 | 2.83× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,245.0 | 439.0 | 2.84× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 155.0 | 2.84× faster |
| bitwise xor | 1,024 elements | 1,082.6 | 380.4 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 473.4 | 165.7 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,400.0 | 2.86× faster |
| bitwise or | 1,024 elements | 1,077.0 | 375.4 | 2.87× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 41,871.5 | 14,589.5 | 2.87× faster |
| integer operator.equal | 1,024 elements, int64 | 841.8 | 293.3 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,150.0 | 400.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,450.0 | 1,200.0 | 2.88× faster |
| Output reuse: invert | 8 × 3, int64 | 460.0 | 160.0 | 2.88× faster |
| diagonal | 32 × 32 | 781.5 | 271.5 | 2.88× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,440.0 | 500.0 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| sqrt | 3 elements | 377.9 | 131.0 | 2.88× faster |
| Arguments: searchsorted right | 8 elements | 1,010.0 | 350.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| integer subtract | 1,024 elements, int64 | 1,092.5 | 377.8 | 2.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,070.0 | 370.0 | 2.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,780.0 | 960.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,090.0 | 720.0 | 2.90× faster |
| absolute | 3 elements | 412.7 | 142.1 | 2.90× faster |
| abs | 3 elements | 410.2 | 141.2 | 2.91× faster |
| count nonzero | 1,024 elements | 1,063.5 | 366.0 | 2.91× faster |
| Output reuse: argmin | 8 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,300.0 | 790.0 | 2.91× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,050.0 | 360.0 | 2.92× faster |
| diagonal | 1 × 3 | 793.5 | 271.5 | 2.92× faster |
| argmin | 1,024 elements | 1,282.5 | 438.5 | 2.92× faster |
| negative | 3 elements | 395.3 | 135.0 | 2.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,050.0 | 700.0 | 2.93× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 1,700.0 | 2.94× faster |
| flip | 1,024 elements | 461.5 | 156.5 | 2.95× faster |
| where | 1,024 elements | 2,069.7 | 701.6 | 2.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,600.0 | 2.97× faster |
| random.rand | 1,024 elements | 7,280.0 | 2,452.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,750.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.0 | 1,900.0 | 2.97× faster |
| Output reuse: multiply | 8 × 3, float64 | 625.0 | 210.0 | 2.98× faster |
| Output reuse: add | 8 × 3, float64 | 655.0 | 220.0 | 2.98× faster |
| logical not | 3 elements | 383.5 | 128.6 | 2.98× faster |
| array equal | 3 elements | 1,444.0 | 484.0 | 2.98× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,727.0 | 2,922.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 630.0 | 210.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: argmax | 8 × 3, float64 | 960.0 | 320.0 | 3.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,140.0 | 380.0 | 3.00× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,030.0 | 1,340.0 | 3.01× faster |
| empty like | 1,024 elements | 522.0 | 173.5 | 3.01× faster |
| divmod | 1,024 elements | 14,159.0 | 4,704.5 | 3.01× faster |
| squared length | 1,024 elements | 1,160.1 | 385.1 | 3.01× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,160.0 | 385.0 | 3.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,100.0 | 4,000.0 | 3.02× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,210.0 | 400.0 | 3.02× faster |
| array equiv | 3 elements | 1,871.5 | 618.0 | 3.03× faster |
| sort | 3 elements, non-monotonic | 1,000.5 | 330.0 | 3.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,450.0 | 3.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 4,400.0 | 3.05× faster |
| Output reuse: divide | 8 × 3, float64 | 640.0 | 210.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.0 | 4,000.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,450.0 | 4,400.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,508.5 | 1,147.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| concatenate | 1,024 elements | 1,527.0 | 497.5 | 3.07× faster |
| integer operator.not equal | 1,024 elements, int64 | 866.2 | 281.6 | 3.08× faster |
| linspace: dtype=bool | 512 samples | 7,230.0 | 2,350.0 | 3.08× faster |
| Output reuse: invert | 512 × 3, int64 | 1,200.0 | 390.0 | 3.08× faster |
| Array method: prod | 3 elements | 737.5 | 239.5 | 3.08× faster |
| linspace: dtype=int64 | 512 samples | 7,860.0 | 2,550.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,200.0 | 3.08× faster |
| diag | 3 elements | 1,195.0 | 387.0 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| unique: return counts | 512 elements | 13,735.0 | 4,430.0 | 3.10× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 909.0 | 292.5 | 3.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| nanmin | 1,024 elements, finite/NaN | 3,270.0 | 1,051.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,250.0 | 3.12× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,935.0 | 940.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 911.0 | 291.5 | 3.13× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,720.0 | 870.0 | 3.13× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,195.0 | 2,940.0 | 3.13× faster |
| array equiv | 1,024 elements | 2,549.5 | 814.5 | 3.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,150.0 | 3.13× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 74,955.0 | 23,943.0 | 3.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| flip | 3 elements | 487.5 | 155.5 | 3.14× faster |
| array equal | 1,024 elements | 2,046.0 | 652.0 | 3.14× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,100.0 | 3,850.0 | 3.14× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,550.0 | 2,075.0 | 3.16× faster |
| integer operator.negative | 3 elements, int64 | 409.5 | 129.7 | 3.16× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,490.0 | 470.0 | 3.17× faster |
| fliplr | 1,024 elements | 414.0 | 130.5 | 3.17× faster |
| copy | 1,024 elements | 877.5 | 276.5 | 3.17× faster |
| isclose | 1,024 elements | 19,071.0 | 5,994.5 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,050.0 | 4,100.0 | 3.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| operator.divmod | 1,024 elements | 8,907.1 | 2,793.9 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,400.0 | 4,200.0 | 3.19× faster |
| 2D vector unary plus | pre-existing rows | 429.3 | 134.3 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,270.0 | 710.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,150.0 | 3,800.0 | 3.20× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,438.4 | 449.8 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| arange | 3 elements | 448.8 | 139.8 | 3.21× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,150.0 | 3.22× faster |
| vecdot | 1,024 elements | 961.0 | 298.5 | 3.22× faster |
| integer operator.invert | 3 elements, int64 | 415.0 | 128.6 | 3.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| Array method: all | 1,024 elements | 2,437.4 | 753.6 | 3.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| Array method: prod | 1,024 elements | 1,870.0 | 578.0 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| linspace: retstep=True | 512 samples | 5,840.0 | 1,800.0 | 3.24× faster |
| bool | scalar 3 | 284.0 | 87.5 | 3.25× faster |
| bool | scalar 1,024 | 282.5 | 87.0 | 3.25× faster |
| bitwise and | 1,024 elements | 1,108.9 | 341.4 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,730.0 | 840.0 | 3.25× faster |
| vstack | 3 elements | 2,400.0 | 737.5 | 3.25× faster |
| column stack | 3 elements | 2,256.5 | 693.0 | 3.26× faster |
| around.decimals | 1,024 elements | 4,038.5 | 1,240.0 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 205.0 | 3.27× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,012.5 | 3,062.0 | 3.27× faster |
| integer divmod | 1,024 elements, int64 | 9,000.4 | 2,749.7 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,170.0 | 660.0 | 3.29× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,187.6 | 360.4 | 3.30× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,450.0 | 440.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,194.0 | 3,084.5 | 3.30× faster |
| squeeze | 1 × 3 | 364.0 | 110.0 | 3.31× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,390.0 | 420.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,130.0 | 340.0 | 3.32× faster |
| Array method: min | 3 elements | 665.0 | 199.9 | 3.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 240.0 | 3.33× faster |
| integer multiply | 1,024 elements, int64 | 1,077.7 | 323.2 | 3.33× faster |
| Arguments: fromiter count | 512 Python integers | 8,760.0 | 2,620.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,050.0 | 3,600.0 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,400.0 | 4,300.0 | 3.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,620.0 | 1,080.0 | 3.35× faster |
| frombuffer.offset | 3 elements | 593.5 | 177.0 | 3.35× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,410.0 | 420.0 | 3.36× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,410.0 | 420.0 | 3.36× faster |
| fliplr | 3 elements | 396.5 | 118.0 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,370.0 | 705.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,146.9 | 340.3 | 3.37× faster |
| eye | 32 × 32 | 1,633.0 | 484.5 | 3.37× faster |
| operator.xor | 1,024 elements | 1,085.1 | 321.9 | 3.37× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 1,750.0 | 3.37× faster |
| integer operator.positive | 3 elements, int64 | 413.8 | 122.4 | 3.38× faster |
| Array method: max | 3 elements | 663.3 | 195.9 | 3.39× faster |
| frombuffer.offset | 1,024 elements | 596.5 | 176.0 | 3.39× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 59,054.5 | 17,391.0 | 3.40× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,331.0 | 9,518.9 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,550.0 | 3,400.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,900.0 | 3,500.0 | 3.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| vstack | 1,024 elements | 3,457.0 | 1,016.5 | 3.40× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,520.0 | 740.0 | 3.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,950.0 | 3,800.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,700.0 | 4,300.0 | 3.42× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,805.0 | 1,990.0 | 3.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Output reuse: equal | 8 × 3, float64 | 650.0 | 190.0 | 3.42× faster |
| Output reuse: not equal | 8 × 3, float64 | 650.0 | 190.0 | 3.42× faster |
| Arguments: take clip | 8 × 3, float64 | 1,130.0 | 330.0 | 3.42× faster |
| integer operator.absolute | 3 elements, int64 | 415.4 | 121.2 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D vector negation | pre-existing rows | 439.4 | 127.8 | 3.44× faster |
| 3D vector negation | pre-existing rows | 442.1 | 128.4 | 3.44× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,120.8 | 325.5 | 3.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 450.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 1,800.0 | 3.44× faster |
| fmin.different | 3 elements | 468.5 | 136.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,750.0 | 3,700.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,500.0 | 4,200.0 | 3.45× faster |
| Array method: sum | 1,024 elements | 976.8 | 282.9 | 3.45× faster |
| diag | 32 elements | 1,666.5 | 482.5 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,700.0 | 3.46× faster |
| Output reuse: clip | 8 × 3, float64 | 2,250.0 | 650.0 | 3.46× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,870.0 | 1,980.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 3,600.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,800.0 | 3.47× faster |
| Output reuse: less | 8 × 3, float64 | 660.0 | 190.0 | 3.47× faster |
| Output reuse: greater equal | 8 × 3, float64 | 660.0 | 190.0 | 3.47× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,425.0 | 410.0 | 3.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,920.0 | 840.0 | 3.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,150.0 | 3.48× faster |
| nanmax | 1,024 elements, finite/NaN | 3,342.5 | 960.5 | 3.48× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,410.0 | 405.0 | 3.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,800.0 | 1,090.0 | 3.49× faster |
| diff | 3 elements | 2,028.5 | 580.5 | 3.49× faster |
| bincount | 1,024 elements | 1,555.5 | 444.5 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,550.0 | 3,300.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,250.0 | 1,500.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 2,000.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Array protocol: iter | 1,024 int64 elements | 32,479.0 | 9,246.8 | 3.51× faster |
| random.uniform | 1,024 elements | 9,156.5 | 2,603.5 | 3.52× faster |
| round.decimals | 1,024 elements | 4,148.5 | 1,179.0 | 3.52× faster |
| Arguments: index range | 512 × 3, float64 | 30,515.0 | 8,670.0 | 3.52× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 190.0 | 3.53× faster |
| fromiter | 1,024 elements | 17,837.0 | 5,058.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 4,450.0 | 3.53× faster |
| integer add | 1,024 elements, int64 | 1,089.5 | 308.0 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,300.0 | 3.54× faster |
| integer floor divide | 1,024 elements, int64 | 7,934.8 | 2,238.6 | 3.54× faster |
| identity | 2 × 2 | 1,623.0 | 457.5 | 3.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,550.0 | 1,000.0 | 3.55× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,034.5 | 291.3 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| divmod | 3 elements | 1,130.7 | 317.8 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,750.0 | 3,300.0 | 3.56× faster |
| moveaxis | 1 × 3 | 2,386.0 | 669.5 | 3.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,570.0 | 440.0 | 3.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,147.4 | 321.1 | 3.57× faster |
| ptp | 1,024 elements | 3,055.0 | 854.5 | 3.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,360.0 | 380.0 | 3.58× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 190.0 | 3.58× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 376.0 | 105.0 | 3.58× faster |
| int64 | scalar 3 | 324.5 | 90.5 | 3.59× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,190.0 | 610.0 | 3.59× faster |
| int64 | scalar 1,024 | 323.5 | 90.0 | 3.59× faster |
| ix  | 1,024 elements | 2,134.3 | 593.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,700.0 | 3,800.0 | 3.61× faster |
| random.rand | 3 elements | 701.5 | 194.5 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,230.0 | 340.0 | 3.62× faster |
| operator.floordiv | 1,024 elements | 8,039.1 | 2,221.1 | 3.62× faster |
| allclose | 1,024 elements | 21,405.0 | 5,903.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,200.0 | 3,900.0 | 3.64× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,530.0 | 420.0 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,850.0 | 3,800.0 | 3.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,213.7 | 332.8 | 3.65× faster |
| outer | 1,024 elements | 16,914.5 | 4,620.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| sign | 1,024 elements | 1,519.3 | 414.3 | 3.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,485.0 | 950.0 | 3.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,430.0 | 935.0 | 3.67× faster |
| invert | 1,024 elements | 1,002.7 | 272.5 | 3.68× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,059.8 | 288.0 | 3.68× faster |
| arange | 1,024 elements | 785.3 | 213.4 | 3.68× faster |
| linspace: endpoint=False | 512 samples | 5,060.0 | 1,370.0 | 3.69× faster |
| moveaxis | 16 × 64 | 2,489.5 | 674.0 | 3.69× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,077.1 | 291.5 | 3.70× faster |
| bitwise not | 1,024 elements | 1,004.1 | 271.6 | 3.70× faster |
| distance | 1,024 elements | 2,778.0 | 750.3 | 3.70× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,352.5 | 904.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,900.0 | 3,200.0 | 3.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,600.0 | 3.72× faster |
| bitwise invert | 1,024 elements | 1,005.7 | 270.2 | 3.72× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,770.0 | 3,430.0 | 3.72× faster |
| amin | 1,024 elements | 1,582.7 | 424.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| clip | 1,024 elements | 2,724.4 | 729.7 | 3.73× faster |
| stack | 1,024 elements | 3,531.5 | 945.7 | 3.73× faster |
| ix  | 3 elements | 2,166.3 | 579.3 | 3.74× faster |
| searchsorted | 1,024 elements | 15,459.5 | 4,132.0 | 3.74× faster |
| unique: return index | 512 elements | 16,280.0 | 4,350.0 | 3.74× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 59,154.5 | 15,790.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| Array method: any | 3 elements | 1,386.5 | 369.5 | 3.75× faster |
| trace | 32 × 32 | 1,308.5 | 348.5 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 2,000.0 | 3.77× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 450.0 | 3.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 450.0 | 3.78× faster |
| eye | 2 × 2 | 1,405.5 | 371.5 | 3.78× faster |
| intp | scalar 1,024 | 316.0 | 83.5 | 3.78× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,152.3 | 304.2 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,124.7 | 296.3 | 3.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,180.0 | 1,890.0 | 3.80× faster |
| Output reuse: copysign | 8 × 3, float64 | 760.0 | 200.0 | 3.80× faster |
| 3D vector component-wise division | pre-existing rows | 782.4 | 205.8 | 3.80× faster |
| isneginf | 1,024 elements | 2,593.5 | 680.5 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,400.0 | 4,300.0 | 3.81× faster |
| diff | 1,024 elements | 2,950.0 | 772.5 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| broadcast arrays | 3 elements | 1,325.0 | 346.5 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,131.8 | 295.9 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,078.8 | 281.6 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,500.0 | 3,000.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,500.0 | 3,000.0 | 3.83× faster |
| rollaxis | 1 × 3 | 721.5 | 188.0 | 3.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,900.0 | 3.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,200.0 | 4,200.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,100.6 | 285.1 | 3.86× faster |
| rollaxis | 16 × 64 | 720.0 | 186.5 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| identity | 32 × 32 | 2,184.5 | 564.5 | 3.87× faster |
| flatnonzero | 3 elements | 1,157.5 | 299.0 | 3.87× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,591.5 | 411.0 | 3.87× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,112.9 | 287.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| cumsum | 1,024 elements | 4,137.5 | 1,065.5 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,000.0 | 3,600.0 | 3.89× faster |
| Output reuse: positive | 512 × 3, float64 | 1,050.0 | 270.0 | 3.89× faster |
| intp | scalar 3 | 321.0 | 82.5 | 3.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,300.0 | 2,900.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,600.0 | 1,950.0 | 3.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| Array protocol: iter | 3 int64 elements | 611.1 | 156.6 | 3.90× faster |
| integer operator.add | 1,024 elements, int64 | 1,147.9 | 294.1 | 3.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,179.1 | 302.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,060.5 | 271.6 | 3.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,450.0 | 1,900.0 | 3.92× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,000.0 | 5,100.0 | 3.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,550.0 | 650.0 | 3.92× faster |
| amax | 1,024 elements | 1,641.6 | 418.2 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,800.0 | 3,000.0 | 3.93× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,100.0 | 5,100.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,850.0 | 3.95× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,400.0 | 3,900.0 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,052.4 | 266.3 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 1,300.0 | 3.96× faster |
| Arguments: index range | 8 × 3, float64 | 2,540.0 | 640.0 | 3.97× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,250.0 | 5,100.0 | 3.97× faster |
| Output reuse: sum | 512 × 3, float64 | 6,970.0 | 1,755.0 | 3.97× faster |
| copysign | 1,024 elements | 2,933.0 | 738.5 | 3.97× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,038.9 | 261.5 | 3.97× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 600.0 | 3.98× faster |
| broadcast arrays | 1,024 elements | 1,424.5 | 357.5 | 3.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,121.6 | 281.3 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 5,300.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 350.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 190.0 | 4.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,485.0 | 1,370.0 | 4.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 879.1 | 219.5 | 4.01× faster |
| ravel multi index | 3 elements | 1,114.5 | 277.5 | 4.02× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,250.0 | 310.0 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,182.4 | 292.9 | 4.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,300.0 | 2,300.0 | 4.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,400.0 | 3,800.0 | 4.05× faster |
| 2D vector addition | existing row, tuple as right operand | 812.7 | 200.4 | 4.06× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,420.0 | 350.0 | 4.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 1,500.0 | 4.07× faster |
| determinant | 32 × 32 | 10,478.0 | 2,560.5 | 4.09× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,770.0 | 920.0 | 4.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 195.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 1,850.0 | 4.11× faster |
| cross | 1,024 × 3 | 26,323.0 | 6,402.1 | 4.11× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,456.0 | 839.5 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,650.0 | 400.0 | 4.12× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,386.0 | 335.0 | 4.14× faster |
| trace | 1 × 3 | 1,272.5 | 307.5 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector unary plus | pre-existing rows | 556.8 | 134.1 | 4.15× faster |
| integer true divide | 3 elements, int64 | 950.7 | 228.8 | 4.16× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 64,292.0 | 15,469.5 | 4.16× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,580.0 | 1,820.0 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 19,600.0 | 4,700.0 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,715.0 | 1,130.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| integer divide | 3 elements, int64 | 956.2 | 228.6 | 4.18× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,704.5 | 407.0 | 4.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,900.0 | 4.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,605.0 | 1,095.0 | 4.21× faster |
| isposinf | 1,024 elements | 3,154.5 | 749.5 | 4.21× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,475.0 | 2,250.0 | 4.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,800.0 | 900.0 | 4.22× faster |
| linalg.det | 32 × 32 | 10,797.0 | 2,556.1 | 4.22× faster |
| integer operator.invert | 1,024 elements, int64 | 1,078.6 | 255.0 | 4.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,500.0 | 2,000.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 850.0 | 200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,650.0 | 2,500.0 | 4.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,150.0 | 4.26× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,520.0 | 1,060.0 | 4.26× faster |
| Output reuse: std | 512 × 3, float64 | 28,360.0 | 6,640.0 | 4.27× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,030.0 | 1,410.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: var | 512 × 3, float64 | 27,285.0 | 6,365.0 | 4.29× faster |
| searchsorted | 3 elements | 961.5 | 224.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 5,000.0 | 4.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,010.0 | 700.0 | 4.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,000.0 | 5,100.0 | 4.31× faster |
| positive | 1,024 elements | 857.0 | 198.4 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| full | 3 elements | 854.5 | 197.0 | 4.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,750.0 | 5,000.0 | 4.35× faster |
| expand dims | 1,024 elements | 1,468.5 | 337.0 | 4.36× faster |
| stack | 3 elements | 2,642.6 | 606.2 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,900.0 | 4.37× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,250.0 | 1,200.0 | 4.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,950.0 | 5,000.0 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,950.0 | 5,000.0 | 4.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D vector subtraction | existing row, tuple as right operand | 853.1 | 193.4 | 4.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 5,100.0 | 4.41× faster |
| Output reuse: radians | 512 × 3, float64 | 2,630.0 | 595.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,905.0 | 430.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,150.0 | 4.43× faster |
| prod | 1,024 elements | 2,569.0 | 579.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| flatnonzero | 1,024 elements | 4,740.5 | 1,067.5 | 4.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 900.0 | 4.44× faster |
| Output reuse: left shift | 8 × 3, int64 | 800.0 | 180.0 | 4.44× faster |
| meshgrid | two 32-element vectors | 13,549.5 | 3,044.5 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| degrees | 1,024 elements | 1,977.8 | 441.5 | 4.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,400.0 | 5,000.0 | 4.48× faster |
| Output reuse: stack | 8 × 3, float64 | 2,920.0 | 650.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 300.0 | 4.50× faster |
| Output reuse: right shift | 8 × 3, int64 | 855.0 | 190.0 | 4.50× faster |
| integer positive | 1,024 elements, int64 | 896.3 | 198.8 | 4.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,100.0 | 4,900.0 | 4.51× faster |
| Arguments: take clip | 512 × 3, float64 | 6,180.0 | 1,370.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,350.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,350.0 | 4.52× faster |
| 3D vector subtraction | existing row, tuple as left operand | 907.2 | 200.3 | 4.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,200.0 | 4,900.0 | 4.53× faster |
| all | 1,024 elements | 3,295.1 | 726.9 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 851.1 | 187.6 | 4.54× faster |
| nonzero | 1,024 elements | 4,835.0 | 1,065.5 | 4.54× faster |
| rad2deg | 1,024 elements | 1,989.8 | 438.4 | 4.54× faster |
| 3D vector addition | existing row, tuple as right operand | 956.6 | 210.7 | 4.54× faster |
| full like | 3 elements | 1,144.5 | 252.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,230.0 | 1,370.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| interp.unordered | 3 elements | 1,021.0 | 224.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,800.0 | 5,000.0 | 4.56× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 838.1 | 183.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,600.0 | 2,100.0 | 4.57× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,560.0 | 560.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,350.0 | 5,100.0 | 4.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 500.0 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,250.0 | 5,050.0 | 4.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,300.0 | 1,800.0 | 4.61× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,450.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 950.0 | 4.63× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,979.5 | 643.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,395.0 | 300.0 | 4.65× faster |
| expand dims | 3 elements | 1,561.0 | 335.0 | 4.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,300.0 | 5,000.0 | 4.66× faster |
| broadcast to | 1,024 elements | 2,279.5 | 488.5 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,810.0 | 600.0 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| matmul | 3 elements | 900.2 | 190.8 | 4.72× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,400.0 | 2,200.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| vecdot | 3 elements | 836.0 | 176.5 | 4.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,000.0 | 1,900.0 | 4.74× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,440.0 | 1,570.0 | 4.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,600.0 | 1,600.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 1,200.0 | 4.75× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,905.0 | 400.0 | 4.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,430.0 | 720.0 | 4.76× faster |
| 3D vector subtraction | existing row, tuple as right operand | 969.6 | 203.3 | 4.77× faster |
| interp | 3 elements | 1,025.5 | 215.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| 3D vector addition | existing row, tuple as left operand | 876.0 | 182.7 | 4.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,550.0 | 4,700.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 500.0 | 4.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,250.0 | 1,300.0 | 4.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,600.0 | 4,700.0 | 4.81× faster |
| take | 3 elements | 1,017.0 | 211.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,190.0 | 660.0 | 4.83× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,800.0 | 4,500.0 | 4.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,800.0 | 4,500.0 | 4.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,300.0 | 1,300.0 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,300.0 | 1,300.0 | 4.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 971.3 | 200.3 | 4.85× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,000.0 | 4.85× faster |
| broadcast to | 3 elements | 2,310.0 | 476.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 780.0 | 160.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 1,250.0 | 4.88× faster |
| full like | 1,024 elements | 1,473.0 | 301.5 | 4.89× faster |
| full | 1,024 elements | 1,206.0 | 246.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 1,500.0 | 4.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,050.0 | 4,500.0 | 4.90× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,110.0 | 430.0 | 4.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 916.1 | 186.6 | 4.91× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,250.0 | 660.0 | 4.92× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,970.0 | 400.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| around | 1,024 elements | 1,682.5 | 341.0 | 4.93× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,260.0 | 660.0 | 4.94× faster |
| Arguments: var ddof | 512 × 3, float64 | 27,870.0 | 5,640.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 905.7 | 183.0 | 4.95× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,980.0 | 400.0 | 4.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.0 | 4,600.0 | 4.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,060.0 | 1,020.0 | 4.96× faster |
| Output reuse: stack | 512 × 3, float64 | 7,590.0 | 1,530.0 | 4.96× faster |
| Array method: mean | 1,024 elements | 2,636.0 | 531.0 | 4.96× faster |
| where | 3 elements | 1,012.8 | 203.9 | 4.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 950.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| integer operator.positive | 1,024 elements, int64 | 929.0 | 185.8 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,450.0 | 5,875.0 | 5.01× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,560.0 | 510.0 | 5.02× faster |
| Arguments: transpose axes | 512 × 3, float64 | 1,055.0 | 210.0 | 5.02× faster |
| argmin | 3 elements | 1,045.0 | 208.0 | 5.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 954.1 | 189.7 | 5.03× faster |
| hstack | 1,024 elements | 2,379.8 | 471.4 | 5.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 1,000.9 | 196.5 | 5.09× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,215.0 | 5,530.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 1,400.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,350.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,200.0 | 1,800.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 1,200.0 | 5.12× faster |
| round | 1,024 elements | 1,495.6 | 291.6 | 5.13× faster |
| 2D vector addition | existing row, tuple as left operand | 982.4 | 191.5 | 5.13× faster |
| repeat | 3 elements | 988.5 | 192.5 | 5.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,625.0 | 1,870.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| argmax | 3 elements | 1,027.0 | 198.5 | 5.17× faster |
| Array protocol: repr | 1,024 int64 elements | 32,331.0 | 6,245.5 | 5.18× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,200.0 | 2,340.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,400.0 | 650.0 | 5.23× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 972.8 | 185.9 | 5.23× faster |
| integer operator.true divide | 3 elements, int64 | 1,015.3 | 194.0 | 5.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,390.0 | 1,025.0 | 5.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 1,000.0 | 5.30× faster |
| meshgrid | two 3-element vectors | 11,819.0 | 2,229.5 | 5.30× faster |
| hypot | 1,024 elements | 5,462.0 | 1,030.0 | 5.30× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,920.0 | 550.0 | 5.31× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,940.0 | 1,870.0 | 5.32× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,200.0 | 3,800.0 | 5.32× faster |
| fabs | 1,024 elements | 2,514.5 | 472.0 | 5.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,785.0 | 1,460.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,200.0 | 2,100.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,440.0 | 270.0 | 5.33× faster |
| Array method: sum | 3 elements | 612.3 | 114.5 | 5.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,700.0 | 2,000.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 4,000.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,500.0 | 2,700.0 | 5.37× faster |
| Arguments: unique equal nan | 512 elements | 13,215.0 | 2,460.0 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 3,900.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,902.5 | 720.0 | 5.42× faster |
| indices | 32 × 32 | 3,968.0 | 732.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,600.0 | 3,800.0 | 5.42× faster |
| Arguments: std correction | 512 × 3, float64 | 30,530.0 | 5,630.0 | 5.42× faster |
| Arguments: var correction | 512 × 3, float64 | 29,560.0 | 5,450.0 | 5.42× faster |
| result type | 3 elements | 463.0 | 85.2 | 5.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,700.0 | 3,800.0 | 5.45× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 2,200.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 950.0 | 5.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,950.0 | 900.0 | 5.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,695.0 | 3,940.0 | 5.51× faster |
| 2D vector subtraction | existing row, tuple as left operand | 1,066.2 | 193.5 | 5.51× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,300.0 | 5.52× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,050.0 | 550.0 | 5.55× faster |
| integer operator.matmul | 3 elements, int64 | 946.9 | 169.9 | 5.57× faster |
| random.randint | 1,024 elements | 12,018.5 | 2,150.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,400.0 | 4,000.0 | 5.60× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,400.0 | 250.0 | 5.60× faster |
| right shift | 1,024 elements | 1,934.5 | 344.9 | 5.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,100.0 | 1,800.0 | 5.61× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,860.0 | 3,360.0 | 5.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,440.0 | 790.0 | 5.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,440.0 | 790.0 | 5.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 2,700.0 | 5.63× faster |
| Output reuse: mean | 512 × 3, float64 | 9,940.0 | 1,765.0 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| array split | 1,024 elements | 7,072.0 | 1,254.0 | 5.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,800.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,800.0 | 850.0 | 5.65× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| argsort | 3 elements, non-monotonic | 1,245.0 | 219.5 | 5.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,130.0 | 550.0 | 5.69× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| left shift | 1,024 elements | 1,620.2 | 284.0 | 5.70× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,741.0 | 655.0 | 5.71× faster |
| split | 1,024 elements | 7,882.5 | 1,380.0 | 5.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.0 | 765.0 | 5.73× faster |
| Output reuse: floor divide | 512 × 3, float64 | 22,535.0 | 3,930.0 | 5.73× faster |
| array split | 3 elements | 6,226.0 | 1,080.0 | 5.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,960.0 | 2,070.0 | 5.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,790.0 | 3,250.0 | 5.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,450.0 | 1,800.0 | 5.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.0 | 1,700.0 | 5.82× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,655.0 | 1,825.0 | 5.84× faster |
| interp | 1,024 elements | 8,033.0 | 1,375.5 | 5.84× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 210.0 | 5.86× faster |
| sum | 1,024 elements | 1,826.1 | 311.6 | 5.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,800.0 | 5.89× faster |
| split | 3 elements | 6,986.5 | 1,185.5 | 5.89× faster |
| around | 3 elements | 1,164.5 | 197.0 | 5.91× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,550.0 | 600.0 | 5.92× faster |
| broadcast shapes | 1,024 elements | 1,588.0 | 267.5 | 5.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,900.0 | 2,650.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,370.0 | 1,225.0 | 6.02× faster |
| Output reuse: prod | 512 × 3, float64 | 6,320.0 | 1,050.0 | 6.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,650.0 | 2,600.0 | 6.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,850.0 | 1,800.0 | 6.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,540.0 | 750.0 | 6.05× faster |
| Output reuse: amin | 8 × 3, float64 | 2,070.0 | 340.0 | 6.09× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,980.0 | 12,130.0 | 6.10× faster |
| Array method: mean | 3 elements | 2,225.5 | 364.5 | 6.11× faster |
| Arguments: std dtype | 512 × 3, float64 | 34,920.0 | 5,715.0 | 6.11× faster |
| Array method: all | 3 elements | 1,258.8 | 205.6 | 6.12× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,263.0 | 205.5 | 6.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,970.0 | 320.0 | 6.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,807.5 | 4,186.5 | 6.16× faster |
| Output reuse: amax | 8 × 3, float64 | 2,100.0 | 340.0 | 6.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,430.0 | 12,050.0 | 6.18× faster |
| array | 1,024 elements | 36,629.0 | 5,919.9 | 6.19× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,950.0 | 1,600.0 | 6.22× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,940.0 | 2,080.0 | 6.22× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 2,700.0 | 6.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 900.0 | 6.22× faster |
| operator.right shift | 1,024 elements | 2,031.6 | 325.9 | 6.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,145.5 | 3,386.0 | 6.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,060.0 | 970.0 | 6.25× faster |
| argwhere | 1,024 elements | 7,380.5 | 1,181.1 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| zeros like: dtype=int | 8 elements | 1,250.0 | 200.0 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,830.0 | 930.0 | 6.27× faster |
| radians | 1,024 elements | 1,980.8 | 315.5 | 6.28× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,285.0 | 1,000.0 | 6.29× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 210.0 | 6.29× faster |
| Array method: any | 1,024 elements | 2,374.0 | 377.5 | 6.29× faster |
| deg2rad | 1,024 elements | 1,975.0 | 313.8 | 6.29× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,030.0 | 480.0 | 6.31× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| operator.left shift | 1,024 elements | 1,671.9 | 264.7 | 6.32× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,680.0 | 10,535.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,550.0 | 1,500.0 | 6.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,000.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| take | 1,024 elements | 4,493.5 | 702.0 | 6.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 950.0 | 6.42× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,870.0 | 910.0 | 6.45× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,875.0 | 600.0 | 6.46× faster |
| operator.matmul | 3 elements | 923.0 | 142.5 | 6.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,800.0 | 6.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,970.0 | 610.0 | 6.51× faster |
| zeros like: dtype=float | 512 elements | 1,440.0 | 220.0 | 6.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 900.0 | 6.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,700.0 | 6.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,800.0 | 6.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,690.0 | 710.0 | 6.61× faster |
| ones | 1,024 elements | 1,229.5 | 185.8 | 6.62× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,920.0 | 290.0 | 6.62× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,030.0 | 910.0 | 6.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 1,100.0 | 6.64× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,480.0 | 675.0 | 6.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,390.0 | 510.0 | 6.65× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,555.0 | 10,445.0 | 6.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 3,000.0 | 6.67× faster |
| ravel multi index | 1,024 elements | 6,254.0 | 936.0 | 6.68× faster |
| 2D vector cross product | pre-existing rows | 566.2 | 84.7 | 6.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,800.0 | 2,800.0 | 6.71× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,810.0 | 2,650.0 | 6.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,445.0 | 4,370.0 | 6.74× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,350.0 | 200.0 | 6.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,270.0 | 925.0 | 6.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,500.0 | 1,100.0 | 6.82× faster |
| Output reuse: round | 8 × 3, float64 | 1,160.0 | 170.0 | 6.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,600.0 | 3,600.0 | 6.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,200.0 | 3,100.0 | 6.84× faster |
| ones like | 3 elements | 1,318.5 | 192.0 | 6.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 400.0 | 6.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,300.0 | 2,650.0 | 6.91× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,500.0 | 6.92× faster |
| zeros like: dtype=int | 512 elements | 1,460.0 | 210.0 | 6.95× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,010.0 | 4,740.0 | 6.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,400.0 | 200.0 | 7.00× faster |
| Arguments: interp period | 8 elements | 10,390.0 | 1,480.0 | 7.02× faster |
| prod | 3 elements | 1,370.0 | 194.0 | 7.06× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,335.5 | 1,603.0 | 7.07× faster |
| Arguments: unique options | 512 elements | 31,980.0 | 4,510.0 | 7.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,695.0 | 660.0 | 7.11× faster |
| inner | 3 elements | 926.5 | 129.5 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,927.5 | 267.5 | 7.21× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,455.0 | 340.0 | 7.22× faster |
| sin | 1,024 elements | 4,119.6 | 568.3 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| cos | 1,024 elements | 4,235.8 | 581.1 | 7.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 1,000.0 | 7.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,170.0 | 160.0 | 7.31× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,250.0 | 990.0 | 7.32× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,150.0 | 3,700.0 | 7.34× faster |
| Output reuse: sum | 8 × 3, float64 | 1,990.0 | 270.0 | 7.37× faster |
| indices | 2 × 2 | 2,548.5 | 345.0 | 7.39× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,700.0 | 230.0 | 7.39× faster |
| cumsum | 3 elements | 1,513.0 | 204.5 | 7.40× faster |
| round | 3 elements | 1,068.5 | 144.0 | 7.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 16,670.0 | 2,243.5 | 7.43× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,010.0 | 270.0 | 7.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 1,000.0 | 7.50× faster |
| ones | 3 elements | 930.1 | 123.6 | 7.53× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,820.0 | 640.0 | 7.53× faster |
| ones like | 1,024 elements | 1,854.5 | 243.5 | 7.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,400.0 | 3,200.0 | 7.62× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 314,955.0 | 41,200.0 | 7.64× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,760.0 | 230.0 | 7.65× faster |
| zeros like | 1,024 elements | 1,374.9 | 179.4 | 7.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,550.0 | 3,200.0 | 7.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,920.0 | 640.0 | 7.69× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 18,636.0 | 2,413.0 | 7.72× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 2,336.5 | 301.5 | 7.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,000.0 | 3,200.0 | 7.81× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,350.0 | 300.0 | 7.83× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,338.5 | 4,378.5 | 7.84× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,530.0 | 450.0 | 7.84× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,810.0 | 230.0 | 7.87× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,292.5 | 289.5 | 7.92× faster |
| random.uniform | 3 elements | 1,932.5 | 242.5 | 7.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| mean | 1,024 elements | 3,193.0 | 398.5 | 8.01× faster |
| isneginf | 3 elements | 1,452.5 | 180.5 | 8.05× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,450.0 | 300.0 | 8.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,860.0 | 3,510.0 | 8.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,900.0 | 3,250.0 | 8.28× faster |
| hstack | 3 elements | 1,648.8 | 198.9 | 8.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,750.0 | 210.0 | 8.33× faster |
| linspace | 1,024 elements | 6,182.6 | 738.4 | 8.37× faster |
| ptp | 3 elements | 2,510.0 | 299.5 | 8.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 350.0 | 8.43× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,610.0 | 190.0 | 8.47× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,410.0 | 520.0 | 8.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,345.0 | 630.0 | 8.48× faster |
| clip | 3 elements | 2,081.0 | 245.0 | 8.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,250.0 | 500.0 | 8.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 600.0 | 8.50× faster |
| tile | 1,024 elements | 3,460.5 | 405.0 | 8.54× faster |
| Output reuse: all | 8 × 3, float64 | 2,060.0 | 240.0 | 8.58× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,240.0 | 260.0 | 8.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 400.0 | 8.62× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,067.5 | 239.5 | 8.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 600.0 | 8.67× faster |
| Output reuse: any | 8 × 3, float64 | 2,080.0 | 240.0 | 8.67× faster |
| repeat | 1,024 elements | 6,882.0 | 792.0 | 8.69× faster |
| dot | 3 elements | 721.6 | 82.7 | 8.73× faster |
| unique: return index | 8 elements | 5,410.0 | 620.0 | 8.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,270.0 | 260.0 | 8.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| Output reuse: take | 512 × 3, float64 | 5,790.0 | 660.0 | 8.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 500.0 | 8.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 600.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 600.0 | 8.83× faster |
| any | 3 elements | 2,221.5 | 250.5 | 8.87× faster |
| zeros like | 3 elements | 1,101.4 | 124.0 | 8.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,335.0 | 600.0 | 8.89× faster |
| outer | 3 elements | 2,149.0 | 241.5 | 8.90× faster |
| diagflat | 32 elements | 5,081.5 | 567.5 | 8.95× faster |
| interp.periodic | 3 elements | 10,583.0 | 1,180.5 | 8.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| linspace: dtype=int64 | 8 samples | 6,420.0 | 710.0 | 9.04× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,550.0 | 170.0 | 9.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 400.0 | 9.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 600.0 | 9.17× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,410.0 | 590.0 | 9.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,800.0 | 1,500.0 | 9.20× faster |
| diagflat | 3 elements | 4,375.0 | 475.5 | 9.20× faster |
| cumprod | 3 elements | 1,418.0 | 153.4 | 9.24× faster |
| Output reuse: prod | 8 × 3, float64 | 2,405.0 | 260.0 | 9.25× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,950.0 | 210.0 | 9.29× faster |
| amax | 3 elements | 1,334.9 | 143.2 | 9.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 600.0 | 9.33× faster |
| Output reuse: take | 8 × 3, float64 | 1,960.0 | 210.0 | 9.33× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,534.0 | 378.5 | 9.34× faster |
| amin | 3 elements | 1,360.2 | 145.6 | 9.34× faster |
| Output reuse: all | 512 × 3, float64 | 9,120.0 | 970.0 | 9.40× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,392.0 | 252.0 | 9.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 400.0 | 9.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,870.0 | 300.0 | 9.57× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,832.0 | 400.0 | 9.58× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 2,761.0 | 284.0 | 9.72× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,100.0 | 1,550.0 | 9.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| var | 1,024 elements | 11,473.0 | 1,174.5 | 9.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,700.0 | 2,600.0 | 9.88× faster |
| tan | 1,024 elements | 6,025.6 | 608.8 | 9.90× faster |
| linspace: dtype=float64 | 8 samples | 5,690.0 | 570.0 | 9.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,010.0 | 200.0 | 10.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,350.0 | 630.0 | 10.08× faster |
| isposinf | 3 elements | 1,913.0 | 189.5 | 10.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,460.0 | 540.0 | 10.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,200.0 | 2,080.0 | 10.19× faster |
| sum | 3 elements | 1,438.1 | 140.9 | 10.21× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,600.0 | 2,700.0 | 10.22× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,435.0 | 1,990.0 | 10.27× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 300.0 | 10.33× faster |
| 3D vector dot product | pre-existing rows | 860.5 | 82.7 | 10.41× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,010.0 | 385.0 | 10.42× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| std | 1,024 elements | 12,105.0 | 1,153.0 | 10.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.0 | 300.0 | 10.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,630.0 | 5,385.0 | 10.52× faster |
| arccos | 1,024 elements | 6,366.8 | 602.9 | 10.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,600.0 | 10.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,780.0 | 1,960.0 | 10.60× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,120.0 | 5,290.0 | 10.61× faster |
| squared length | 3 elements | 853.8 | 80.2 | 10.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,280.0 | 400.0 | 10.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 700.0 | 10.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,600.0 | 10.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,400.0 | 1,600.0 | 10.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,250.0 | 2,300.0 | 10.98× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,215.0 | 5,560.0 | 11.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,650.0 | 600.0 | 11.08× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,255.0 | 5,405.0 | 11.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 1,200.0 | 11.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,400.0 | 1,200.0 | 11.17× faster |
| unique: axis=0, return counts | 512 × 2 | 225,775.0 | 20,145.0 | 11.21× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,845.0 | 5,335.0 | 11.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,460.0 | 5,375.0 | 11.25× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,050.0 | 2,400.0 | 11.27× faster |
| linspace: dtype=bool | 8 samples | 5,975.0 | 530.0 | 11.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,950.0 | 1,500.0 | 11.30× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,437.0 | 215.5 | 11.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,600.0 | 4,650.0 | 11.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 600.0 | 11.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 300.0 | 11.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,650.0 | 1,200.0 | 11.38× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,503.0 | 219.5 | 11.40× faster |
| 2D vector squared length | pre-existing rows | 855.0 | 74.8 | 11.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,080.0 | 5,250.0 | 11.44× faster |
| nansum | 1,024 elements, finite/NaN | 10,092.0 | 881.0 | 11.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,750.0 | 5,215.0 | 11.46× faster |
| 2D vector dot product | pre-existing rows | 938.8 | 81.8 | 11.48× faster |
| linspace: endpoint=False | 8 samples | 4,490.0 | 390.0 | 11.51× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,780.0 | 2,835.0 | 11.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 600.0 | 11.67× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,250.0 | 4,700.0 | 11.76× faster |
| mean | 3 elements | 2,649.5 | 225.0 | 11.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,485.0 | 210.0 | 11.83× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,563.0 | 299.5 | 11.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,950.0 | 500.0 | 11.90× faster |
| 3D vector squared length | pre-existing rows | 978.5 | 82.2 | 11.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,200.0 | 1,100.0 | 12.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,530.0 | 210.0 | 12.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 1,200.0 | 12.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 400.0 | 12.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 400.0 | 12.25× faster |
| linspace: retstep=True | 8 samples | 5,035.0 | 410.0 | 12.28× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,350.0 | 1,900.0 | 12.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,970.0 | 160.0 | 12.31× faster |
| unique: axis=0, return index | 512 × 2 | 248,350.0 | 20,065.0 | 12.38× faster |
| tile | 3 elements | 2,613.0 | 209.0 | 12.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,450.0 | 275.0 | 12.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 1,000.0 | 12.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,605.0 | 280.0 | 12.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,620.0 | 280.0 | 12.93× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,620.0 | 280.0 | 12.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,250.0 | 1,100.0 | 12.95× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,155.0 | 550.0 | 13.01× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,141.5 | 700.5 | 13.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,625.0 | 1,270.0 | 13.09× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 264,645.0 | 20,165.0 | 13.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,450.0 | 1,100.0 | 13.14× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 748,612.0 | 56,626.5 | 13.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.0 | 1,100.0 | 13.27× faster |
| any | 1,024 elements | 3,344.5 | 250.5 | 13.35× faster |
| roll | 1,024 elements | 7,510.0 | 556.5 | 13.50× faster |
| all | 3 elements | 2,092.2 | 154.8 | 13.52× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,400.0 | 1,800.0 | 13.56× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,815.0 | 4,390.0 | 13.63× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,655.0 | 4,450.0 | 13.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,550.0 | 400.0 | 13.88× faster |
| unravel index | 1,024 elements | 15,398.5 | 1,100.5 | 13.99× faster |
| linalg.norm | 3 elements | 1,323.0 | 94.5 | 14.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,650.0 | 400.0 | 14.12× faster |
| random.seed | seed value | 1,426.5 | 100.5 | 14.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 900.0 | 14.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,950.0 | 900.0 | 14.39× faster |
| distance | 3 elements | 2,030.7 | 139.8 | 14.53× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 37,358.0 | 2,559.5 | 14.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,445.0 | 1,800.0 | 14.69× faster |
| argwhere | 3 elements | 2,313.4 | 156.3 | 14.80× faster |
| 3D vector squared distance | pre-existing rows | 1,662.2 | 111.9 | 14.85× faster |
| Output reuse: any | 512 × 3, float64 | 8,685.0 | 580.0 | 14.97× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,755.0 | 4,000.0 | 15.19× faster |
| Output reuse: mean | 8 × 3, float64 | 4,270.0 | 280.0 | 15.25× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,930.0 | 190.0 | 15.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,420.0 | 220.0 | 15.55× faster |
| squared distance | 3 elements | 1,462.8 | 94.0 | 15.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,325.0 | 3,850.0 | 15.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,700.0 | 800.0 | 15.88× faster |
| roll | 3 elements | 6,570.5 | 411.5 | 15.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| determinant | 3 × 3 | 2,859.2 | 177.7 | 16.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 800.0 | 16.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,900.0 | 800.0 | 16.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 400.0 | 16.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 300.0 | 16.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 300.0 | 16.33× faster |
| linalg.det | 3 × 3 | 2,898.0 | 177.1 | 16.36× faster |
| random.randint | 3 elements | 4,996.0 | 300.0 | 16.65× faster |
| 3D vector distance | pre-existing rows | 2,343.8 | 139.7 | 16.78× faster |
| normalize | 3 elements | 2,242.1 | 132.4 | 16.93× faster |
| nanmin | 3 elements, finite/NaN | 2,874.5 | 169.5 | 16.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| in-place mod | 1,024 elements | 8,500.0 | 500.0 | 17.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| 2D vector squared distance | pre-existing rows | 1,514.4 | 87.6 | 17.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,150.0 | 800.0 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,150.0 | 800.0 | 17.69× faster |
| 3D vector length (norm) | pre-existing rows | 1,670.9 | 94.4 | 17.70× faster |
| unique: return counts | 8 elements | 9,725.0 | 545.0 | 17.84× faster |
| unique | 1,024 elements | 15,483.0 | 862.1 | 17.96× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,340.0 | 240.0 | 18.08× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,220.0 | 340.5 | 18.27× faster |
| 2D vector length (norm) | pre-existing rows | 1,717.2 | 93.4 | 18.39× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,235.0 | 330.5 | 18.87× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,391.5 | 232.5 | 18.89× faster |
| Output reuse: var | 8 × 3, float64 | 11,530.0 | 610.0 | 18.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,400.0 | 600.0 | 19.00× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,081.5 | 319.0 | 19.06× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,490.0 | 550.0 | 19.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,550.0 | 600.0 | 19.25× faster |
| Arguments: unique equal nan | 8 elements | 9,450.0 | 490.0 | 19.29× faster |
| nanmax | 3 elements, finite/NaN | 2,952.0 | 152.5 | 19.36× faster |
| linspace | 3 elements | 4,850.5 | 248.3 | 19.53× faster |
| 2D vector normalization | pre-existing rows | 2,557.7 | 129.1 | 19.81× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,635.0 | 2,905.0 | 19.84× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,785.0 | 790.0 | 19.98× faster |
| nansum | 3 elements, finite/NaN | 4,361.5 | 217.0 | 20.10× faster |
| 2D vector distance | pre-existing rows | 2,779.2 | 137.9 | 20.15× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,775.0 | 680.0 | 20.26× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,670.0 | 3,630.0 | 20.57× faster |
| Output reuse: std | 8 × 3, float64 | 11,960.0 | 580.0 | 20.62× faster |
| Arguments: unique options | 8 elements | 17,835.0 | 860.0 | 20.74× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,870.0 | 2,640.0 | 21.16× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,865.0 | 890.0 | 21.20× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,890.0 | 3,900.0 | 21.25× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,850.0 | 600.0 | 21.42× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,900.0 | 600.0 | 21.50× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,190.0 | 500.0 | 22.38× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,270.0 | 3,400.0 | 22.43× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,545.0 | 2,510.0 | 22.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,370.0 | 460.0 | 22.54× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,210.0 | 2,525.0 | 23.05× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,900.0 | 600.0 | 23.17× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,900.0 | 600.0 | 23.17× faster |
| 3D vector normalization | pre-existing rows | 3,049.3 | 131.2 | 23.24× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,370.0 | 3,540.0 | 23.27× faster |
| Array protocol: contains | 3 int64 elements | 1,648.7 | 70.5 | 23.39× faster |
| Arguments: var correction | 8 × 3, float64 | 10,570.0 | 450.0 | 23.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,850.0 | 500.0 | 23.70× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,915.0 | 450.0 | 24.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 500.0 | 24.60× faster |
| unique | 3 elements | 8,200.0 | 298.0 | 27.52× faster |
| Arguments: std correction | 8 × 3, float64 | 11,045.0 | 400.0 | 27.61× faster |
| isclose | 3 elements | 14,723.5 | 414.0 | 35.56× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 40,915.0 | 1,100.0 | 37.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 10,125.0 | 270.0 | 37.50× faster |
| std | 3 elements | 10,167.0 | 224.0 | 45.39× faster |
| var | 3 elements | 9,574.0 | 192.5 | 49.74× faster |
| unique: axis=0, return index | 8 × 2 | 33,055.0 | 660.0 | 50.08× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,600.0 | 930.0 | 53.33× faster |
| unique: axis=0, return counts | 8 × 2 | 38,670.0 | 680.0 | 56.87× faster |
| allclose | 3 elements | 16,826.5 | 264.0 | 63.74× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 33,650.0 | 290.0 | 116.03× faster |
| cross | 3 elements | 17,283.5 | 140.8 | 122.75× faster |
| 3D vector cross product | pre-existing rows | 26,030.0 | 141.3 | 184.22× faster |
| Array protocol: repr | 3 int64 elements | 22,749.0 | 105.0 | 216.66× faster |
| coplanar | 4 points | 22,853.5 | 69.5 | 328.83× faster |
| coplanar | 1,024 points | 1,375,697.5 | 2,212.5 | 621.78× faster |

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
