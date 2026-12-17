# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 19:27 MST on **fluffy**

**4406 benchmark measurements** · **2203 NumPy comparisons**

nvarray faster than NumPy: **2173/2203**
Median nvarray vs NumPy: **2.73× faster** · Average nvarray vs NumPy: **4.26× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,367.5 | 5,628.5 | 2.38× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 374.5 | 602.0 | 1.61× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 392.0 | 557.0 | 1.42× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,844.5 | 14,603.0 | 1.35× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 399.5 | 537.0 | 1.34× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,047.5 | 6,605.0 | 1.31× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 408.0 | 533.5 | 1.31× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,087.0 | 6,510.0 | 1.28× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 537.5 | 655.5 | 1.22× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 330.5 | 398.0 | 1.20× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 329.5 | 390.0 | 1.18× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 340.5 | 399.5 | 1.17× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 347.5 | 407.5 | 1.17× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,637.5 | 202,916.0 | 1.14× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 355.0 | 397.5 | 1.12× slower |
| dot **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,432.5 | 24,851.0 | 1.11× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 344.0 | 373.5 | 1.09× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,972.0 | 185,272.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 69.5 | 1.04× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 225,460.6 | 232,903.1 | 1.03× slower |
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,452.5 | 23,120.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 209,420.5 | 213,224.0 | 1.02× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,957.5 | 5,032.5 | 1.02× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,304.5 | 1,315.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 67.5 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 6,019.5 | 6,027.0 | 1.00× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 9,166.5 | 9,170.0 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Column-major output: floor | 128 × 256, float64, transposed | 5,719.0 | 5,709.0 | 1.00× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,130.5 | 9,104.0 | 1.00× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,697.5 | 5,675.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.9 | 53.6 | 1.01× faster |
| Array method: tolist | 3 elements | 127.7 | 126.6 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,726.0 | 10,620.5 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,556.0 | 9,410.0 | 1.02× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,120.5 | 5,993.0 | 1.02× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,791.5 | 5,651.0 | 1.02× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,362.5 | 6,197.0 | 1.03× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,308.5 | 25,621.5 | 1.03× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,362.5 | 6,188.0 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,129.5 | 82,739.0 | 1.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,379.0 | 6,164.0 | 1.03× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,642.0 | 8,350.0 | 1.03× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,344.0 | 6,127.0 | 1.04× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,692.0 | 8,360.5 | 1.04× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,389.0 | 6,140.5 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,705.5 | 8,344.0 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,738.5 | 8,371.0 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,418.5 | 6,144.5 | 1.04× faster |
| Array method: tobytes | 3 elements | 96.9 | 91.8 | 1.06× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 9,154.5 | 8,616.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,953.0 | 15,004.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,019.5 | 68,651.5 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 217.6 | 201.6 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,792.0 | 65,900.5 | 1.09× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 208,660.0 | 186,227.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,213.0 | 52,279.0 | 1.13× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,409.5 | 3,002.0 | 1.14× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,740.5 | 3,289.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 276.5 | 241.1 | 1.15× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,701.5 | 10,184.5 | 1.15× faster |
| Array method: transpose | 3 elements | 195.0 | 169.5 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 201.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,566.0 | 22,536.0 | 1.18× faster |
| Array method: reshape | 1,024 elements | 173.4 | 147.0 | 1.18× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,916.5 | 4,076.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 117.0 | 1.21× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,952.5 | 4,078.5 | 1.21× faster |
| Array method: transpose | 1,024 elements | 194.5 | 159.5 | 1.22× faster |
| zeros | 1,024 elements | 200.6 | 164.5 | 1.22× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,475.0 | 10,160.5 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,293.5 | 1,047.6 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 640.0 | 1.25× faster |
| Array method: ravel | 3 elements | 119.5 | 95.4 | 1.25× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 45,866.5 | 36,179.0 | 1.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,085.0 | 10,180.0 | 1.29× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,682.5 | 3,622.5 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,385.0 | 1,067.1 | 1.30× faster |
| Array method: ravel | 1,024 elements | 118.2 | 90.6 | 1.30× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,899.5 | 3,747.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,431.0 | 7,968.5 | 1.31× faster |
| Array method: reshape | 3 elements | 167.6 | 128.0 | 1.31× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,446.0 | 5,628.0 | 1.32× faster |
| empty | 1,024 elements | 148.9 | 111.9 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| nvarray | 1,024 elements | 202.1 | 150.9 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,980.0 | 9,615.0 | 1.35× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 439,771.7 | 324,600.2 | 1.35× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,234.0 | 6,042.5 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,280.0 | 9,725.0 | 1.37× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,466.5 | 5,443.0 | 1.37× faster |
| Column-major output: add | 16 × 8, int64, transposed | 351.0 | 255.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,190.5 | 1,590.5 | 1.38× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 375.0 | 272.0 | 1.38× faster |
| nvarray | 3 elements | 136.4 | 98.5 | 1.38× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,743.7 | 1,974.0 | 1.39× faster |
| multiply | 1,024 elements | 453.6 | 325.8 | 1.39× faster |
| Column-major output: add | 16 × 8, float64, transposed | 381.0 | 273.0 | 1.40× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 380.5 | 272.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 499.9 | 1.40× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 369,201.2 | 262,482.1 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 850.0 | 599.9 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| Column-major output: less | 16 × 8, float64, transposed | 340.0 | 238.5 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,082.0 | 1,457.0 | 1.43× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,950.0 | 3,462.5 | 1.43× faster |
| zeros | 3 elements | 128.5 | 89.8 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 344.0 | 238.0 | 1.45× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 345.5 | 239.0 | 1.45× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 347.0 | 239.0 | 1.45× faster |
| random.seed | seed value | 1,381.0 | 951.0 | 1.45× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 345.5 | 237.5 | 1.45× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 349.0 | 239.0 | 1.46× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 353.5 | 242.0 | 1.46× faster |
| Output reuse: isnan | 512 × 3, float64 | 455.0 | 310.0 | 1.47× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 328,815.7 | 223,634.6 | 1.47× faster |
| sqrt | 1,024 elements | 585.8 | 397.5 | 1.47× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 356.0 | 241.5 | 1.47× faster |
| empty | 3 elements | 129.6 | 87.9 | 1.47× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,980.0 | 3,330.0 | 1.50× faster |
| greater | 1,024 elements | 409.4 | 273.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 362.0 | 240.5 | 1.51× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 851.5 | 564.5 | 1.51× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 365.0 | 241.5 | 1.51× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,734.5 | 1,145.5 | 1.51× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,223.0 | 10,038.0 | 1.52× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 478.5 | 315.5 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 455.0 | 300.0 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 395.2 | 260.1 | 1.52× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,697.5 | 3,748.5 | 1.52× faster |
| Arguments: empty like shape | 8 × 3, float64 | 335.0 | 220.0 | 1.52× faster |
| mod | 3 elements | 250.9 | 164.7 | 1.52× faster |
| float64 | scalar 1,024 | 125.0 | 82.0 | 1.52× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 486,851.2 | 317,502.1 | 1.53× faster |
| array | 3 elements | 218.3 | 142.3 | 1.53× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,159.5 | 9,880.5 | 1.53× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 399.0 | 259.3 | 1.54× faster |
| float64 | scalar 3 | 125.5 | 81.5 | 1.54× faster |
| radians | 3 elements | 218.9 | 142.0 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 421.7 | 272.4 | 1.55× faster |
| remainder | 3 elements | 256.7 | 165.7 | 1.55× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.2 | 271.2 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| equal | 1,024 elements | 403.9 | 259.2 | 1.56× faster |
| greater equal | 1,024 elements | 408.9 | 262.2 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 478.8 | 306.5 | 1.56× faster |
| squared length | 16,384 values, stepped bool | 5,094.0 | 3,257.5 | 1.56× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 699.9 | 1.57× faster |
| iterable | 1,024 elements | 114.0 | 72.5 | 1.57× faster |
| random.rand | 1,024 elements | 4,083.0 | 2,594.5 | 1.57× faster |
| integer operator.equal | 1,024 elements, int64 | 429.1 | 272.4 | 1.58× faster |
| iterable | 3 elements | 113.5 | 72.0 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.0 | 3,690.0 | 1.58× faster |
| Output reuse: abs | 512 × 3, float64 | 475.0 | 300.0 | 1.58× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 530.0 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,835.0 | 3,680.0 | 1.59× faster |
| arctan | 1,024 elements | 3,515.5 | 2,215.0 | 1.59× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,667.5 | 3,562.5 | 1.59× faster |
| integer operator.less | 1,024 elements, int64 | 441.9 | 277.2 | 1.59× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 826.5 | 518.0 | 1.60× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,811.5 | 7,388.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 499.9 | 1.60× faster |
| integer multiply | 1,024 elements, int64 | 604.9 | 377.7 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 9,700.0 | 1.61× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,059.5 | 3,762.0 | 1.61× faster |
| integer less | 1,024 elements, int64 | 419.7 | 260.3 | 1.61× faster |
| Array method: copy | 1,024 elements | 316.3 | 196.1 | 1.61× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 440.0 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 520.0 | 1.62× faster |
| deg2rad | 3 elements | 230.2 | 142.3 | 1.62× faster |
| Array method: flatten | 3 elements | 178.0 | 110.0 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 580.0 | 1.62× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 420.2 | 258.9 | 1.62× faster |
| Array method: copy | 3 elements | 170.5 | 105.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,086.0 | 4,974.5 | 1.63× faster |
| less | 1,024 elements | 426.4 | 261.3 | 1.63× faster |
| floor divide | 3 elements | 249.4 | 152.8 | 1.63× faster |
| sqrt out | 512 elements | 490.0 | 300.0 | 1.63× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Array method: all | 1,024 elements | 830.9 | 506.8 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 325.5 | 198.4 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| less equal | 1,024 elements | 430.9 | 262.0 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 423.7 | 256.9 | 1.65× faster |
| integer operator.greater equal | 1,024 elements, int64 | 424.8 | 256.9 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,574.2 | 1,550.8 | 1.66× faster |
| operator.xor | 1,024 elements | 485.4 | 292.4 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| isinf | 1,024 elements | 379.5 | 228.5 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,900.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,900.0 | 1.66× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 355.0 | 1.66× faster |
| floor divide | 1,024 elements | 4,986.6 | 2,997.3 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 599.9 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 493.6 | 296.0 | 1.67× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 385.0 | 230.0 | 1.67× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 185.0 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 496,086.7 | 295,587.6 | 1.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 6,280.0 | 1.68× faster |
| not equal | 1,024 elements | 458.7 | 273.0 | 1.68× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 705.0 | 419.5 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| trunc | 3 elements | 245.0 | 145.5 | 1.68× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,450.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 440.8 | 260.2 | 1.69× faster |
| arcsinh | 1,024 elements | 6,884.0 | 4,053.0 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 665.9 | 392.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,467.0 | 7,903.5 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 375.0 | 220.0 | 1.70× faster |
| isnan | 1,024 elements | 387.0 | 227.0 | 1.70× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,483.5 | 13,186.5 | 1.71× faster |
| bitwise and | 1,024 elements | 503.9 | 295.3 | 1.71× faster |
| bitwise or | 1,024 elements | 524.7 | 307.1 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 220.0 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 330.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 506.8 | 292.8 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 710.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,000.0 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 501.9 | 289.4 | 1.73× faster |
| fabs | 3 elements | 243.0 | 139.5 | 1.74× faster |
| integer add | 3 elements, int64 | 260.8 | 149.5 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,550.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| count nonzero | 16,384 values, packed bool | 803.5 | 457.5 | 1.76× faster |
| fromiter | 3 elements | 452.5 | 257.0 | 1.76× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 705.0 | 400.0 | 1.76× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,055.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,980.0 | 1,120.0 | 1.77× faster |
| sinh | 3 elements | 271.0 | 153.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,267.4 | 2,407.0 | 1.77× faster |
| logical and | 1,024 elements | 756.1 | 426.3 | 1.77× faster |
| divide | 3 elements | 237.2 | 133.6 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 799.9 | 450.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,590.1 | 1.78× faster |
| logical or | 1,024 elements | 749.4 | 421.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 422.2 | 237.1 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 422.4 | 237.0 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,320.0 | 740.0 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 700.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,991.0 | 2,793.0 | 1.79× faster |
| true divide | 3 elements | 239.3 | 133.9 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| integer multiply | 3 elements, int64 | 241.0 | 134.2 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 899.9 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| log10 | 3 elements | 239.0 | 132.5 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 205.0 | 1.80× faster |
| sin out | 8 elements | 325.0 | 180.0 | 1.81× faster |
| divide | 1,024 elements | 483.0 | 267.3 | 1.81× faster |
| minimum | 1,024 elements | 430.2 | 237.9 | 1.81× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 526.5 | 291.0 | 1.81× faster |
| integer pow | 3 elements, int64 | 239.4 | 132.1 | 1.81× faster |
| rad2deg | 3 elements | 231.1 | 127.3 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| integer power | 3 elements, int64 | 239.9 | 131.8 | 1.82× faster |
| degrees | 3 elements | 220.3 | 121.0 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,600.0 | 1.82× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,528.0 | 13,454.5 | 1.82× faster |
| arctan2 | 3 elements | 263.1 | 144.2 | 1.82× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 530.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| ndim | 3 elements | 160.5 | 87.5 | 1.83× faster |
| ndim | 1,024 elements | 160.0 | 87.0 | 1.84× faster |
| logical xor | 3 elements | 243.7 | 132.5 | 1.84× faster |
| isclose | 128 × 128, strided float64, broadcast column | 46,999.0 | 25,548.5 | 1.84× faster |
| logical not | 1,024 elements | 677.6 | 368.0 | 1.84× faster |
| expm1 | 3 elements | 241.5 | 131.0 | 1.84× faster |
| arcsinh | 3 elements | 260.0 | 141.0 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| nanmax | 1,024 elements, finite/NaN | 1,828.5 | 988.5 | 1.85× faster |
| arcsin | 3 elements | 241.0 | 130.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 855.0 | 460.0 | 1.86× faster |
| Array method: astype | 3 elements | 216.8 | 116.6 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 215.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| empty like | 3 elements | 210.5 | 112.5 | 1.87× faster |
| right shift | 3 elements | 243.5 | 130.1 | 1.87× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,737.0 | 1,995.0 | 1.87× faster |
| integer subtract | 3 elements, int64 | 260.4 | 138.9 | 1.87× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,169.5 | 25,691.0 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 400.0 | 1.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 675.0 | 360.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| trunc | 1,024 elements | 407.0 | 217.0 | 1.88× faster |
| concatenate | 1,024 elements | 738.0 | 393.0 | 1.88× faster |
| operator.divmod | 3 elements | 567.7 | 302.3 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 820.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 97.5 | 1.88× faster |
| square | 1,024 elements | 408.5 | 217.0 | 1.88× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 834.5 | 443.0 | 1.88× faster |
| log1p | 3 elements | 246.0 | 130.5 | 1.89× faster |
| integer divmod | 3 elements, int64 | 572.3 | 303.5 | 1.89× faster |
| exp | 1,024 elements | 3,183.5 | 1,688.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,880.0 | 1.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 489.3 | 258.2 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| concatenate | 3 elements | 394.5 | 208.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| arctan | 3 elements | 242.0 | 127.0 | 1.91× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| random.uniform | 1,024 elements | 5,098.5 | 2,662.5 | 1.91× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| logical or | 3 elements | 253.0 | 132.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 245.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| true divide | 1,024 elements | 492.7 | 255.3 | 1.93× faster |
| sin | 3 elements | 229.1 | 118.6 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| integer negative | 1,024 elements, int64 | 366.3 | 189.5 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| exp | 3 elements | 240.0 | 124.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 160.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 234.0 | 120.5 | 1.94× faster |
| frombuffer.writable | 3 elements | 188.5 | 97.0 | 1.94× faster |
| log2 | 3 elements | 241.5 | 124.0 | 1.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,200.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 880.0 | 450.0 | 1.96× faster |
| fmax | 1,024 elements | 476.5 | 243.5 | 1.96× faster |
| bitwise and | 3 elements | 243.7 | 124.5 | 1.96× faster |
| maximum | 1,024 elements | 435.0 | 222.2 | 1.96× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 785.0 | 400.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,850.0 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 392.5 | 199.5 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 630.0 | 1.97× faster |
| Output reuse: clip | 512 × 3, float64 | 1,900.0 | 965.0 | 1.97× faster |
| fmin | 1,024 elements | 480.5 | 244.0 | 1.97× faster |
| add | 1,024 elements | 439.7 | 223.2 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 670.0 | 340.0 | 1.97× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 5,130.0 | 1.97× faster |
| log | 3 elements | 244.5 | 124.0 | 1.97× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.0 | 200.0 | 1.97× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 435.0 | 1.98× faster |
| log1p | 1,024 elements | 4,956.5 | 2,506.5 | 1.98× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,250.0 | 1,642.0 | 1.98× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,100.0 | 1.98× faster |
| copy | 1,024 elements | 465.5 | 234.5 | 1.99× faster |
| less equal | 3 elements | 251.6 | 126.7 | 1.99× faster |
| left shift | 3 elements | 259.6 | 130.7 | 1.99× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,940.0 | 1.99× faster |
| bitwise xor | 3 elements | 241.8 | 121.4 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 239.4 | 120.1 | 1.99× faster |
| Array method: min | 1,024 elements | 465.3 | 233.4 | 1.99× faster |
| integer less | 3 elements, int64 | 241.3 | 120.9 | 2.00× faster |
| bitwise or | 3 elements | 256.8 | 128.6 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 450.0 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 185.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 599.9 | 2.00× faster |
| logical and | 3 elements | 246.4 | 123.1 | 2.00× faster |
| expm1 | 1,024 elements | 3,863.5 | 1,928.5 | 2.00× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,269.5 | 1,131.0 | 2.01× faster |
| integer operator.multiply | 3 elements, int64 | 268.7 | 133.8 | 2.01× faster |
| subtract | 1,024 elements | 478.5 | 237.7 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,275.0 | 1,130.0 | 2.01× faster |
| unique: return counts | 512 elements | 7,570.0 | 3,760.0 | 2.01× faster |
| integer less equal | 3 elements, int64 | 241.6 | 119.8 | 2.02× faster |
| copy | 3 elements | 297.5 | 147.5 | 2.02× faster |
| signbit | 3 elements | 238.5 | 118.0 | 2.02× faster |
| integer operator.add | 3 elements, int64 | 265.5 | 131.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| Output reuse: positive | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| isinf | 3 elements | 242.0 | 119.0 | 2.03× faster |
| integer add | 1,024 elements, int64 | 493.5 | 242.2 | 2.04× faster |
| column stack | 1,024 elements | 1,713.0 | 840.5 | 2.04× faster |
| integer equal | 3 elements, int64 | 254.8 | 125.0 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| isnan | 3 elements | 241.5 | 118.0 | 2.05× faster |
| integer not equal | 3 elements, int64 | 243.4 | 118.9 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 4,063.5 | 1,983.2 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| negative | 1,024 elements | 372.5 | 181.4 | 2.05× faster |
| hypot | 3 elements | 245.4 | 119.5 | 2.05× faster |
| integer greater | 3 elements, int64 | 241.3 | 117.5 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| sign | 1,024 elements | 712.0 | 346.2 | 2.06× faster |
| abs | 1,024 elements | 367.3 | 178.5 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 244.5 | 118.8 | 2.06× faster |
| Array method: max | 1,024 elements | 490.4 | 237.8 | 2.06× faster |
| integer remainder | 3 elements, int64 | 239.5 | 116.1 | 2.06× faster |
| less | 3 elements | 247.9 | 120.1 | 2.06× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 859.0 | 416.0 | 2.06× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| fmin.different | 1,024 elements | 443.5 | 214.5 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| integer mod | 3 elements, int64 | 254.4 | 122.3 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| equal | 3 elements | 247.5 | 118.8 | 2.08× faster |
| absolute | 1,024 elements | 372.0 | 178.5 | 2.08× faster |
| square | 3 elements | 238.0 | 114.0 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 384.8 | 184.3 | 2.09× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 403.0 | 193.0 | 2.09× faster |
| greater equal | 3 elements | 248.5 | 119.0 | 2.09× faster |
| bitwise not | 3 elements | 219.3 | 105.0 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 550.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| floor | 1,024 elements | 379.0 | 181.2 | 2.09× faster |
| integer minimum | 3 elements, int64 | 239.5 | 114.4 | 2.09× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,635.0 | 2.09× faster |
| greater | 3 elements | 248.6 | 118.6 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 510.0 | 2.10× faster |
| 3D vector component-wise division | pre-existing rows | 268.6 | 128.0 | 2.10× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,473.5 | 702.0 | 2.10× faster |
| Array method: astype | 1,024 elements | 455.1 | 216.8 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| not equal | 3 elements | 264.9 | 126.1 | 2.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 950.0 | 2.11× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| arccos | 3 elements | 225.3 | 106.9 | 2.11× faster |
| operator.floordiv | 3 elements | 265.4 | 125.9 | 2.11× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| isfinite | 3 elements | 251.5 | 119.0 | 2.11× faster |
| tan | 3 elements | 228.1 | 107.9 | 2.11× faster |
| integer operator.subtract | 3 elements, int64 | 266.5 | 126.0 | 2.12× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 690.0 | 2.12× faster |
| rint | 3 elements | 236.0 | 111.5 | 2.12× faster |
| left shift | 1,024 elements | 504.3 | 238.2 | 2.12× faster |
| empty like | 1,024 elements | 242.5 | 114.5 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,580.0 | 745.0 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,400.0 | 2.12× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 400.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.1 | 126.1 | 2.13× faster |
| integer operator.power | 3 elements, int64 | 260.1 | 122.2 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 271.6 | 127.6 | 2.13× faster |
| isscalar | 1,024 elements | 534.0 | 250.5 | 2.13× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 485.0 | 227.5 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| integer abs | 3 elements, int64 | 217.7 | 102.0 | 2.13× faster |
| size | 3 elements | 198.5 | 93.0 | 2.13× faster |
| squared length | 16,384 values, packed bool | 804.0 | 376.5 | 2.14× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,250.0 | 9,472.0 | 2.14× faster |
| minimum | 3 elements | 244.9 | 114.4 | 2.14× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 408.0 | 190.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 270.0 | 2.15× faster |
| right shift | 1,024 elements | 581.2 | 270.5 | 2.15× faster |
| isfinite | 1,024 elements | 372.0 | 173.0 | 2.15× faster |
| cos | 3 elements | 225.0 | 104.6 | 2.15× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| rint | 1,024 elements | 409.5 | 189.0 | 2.17× faster |
| bitwise invert | 3 elements | 219.8 | 101.4 | 2.17× faster |
| isscalar | 3 elements | 529.0 | 244.0 | 2.17× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 411.5 | 189.5 | 2.17× faster |
| ceil | 1,024 elements | 402.6 | 185.0 | 2.18× faster |
| sign | 3 elements | 226.9 | 104.0 | 2.18× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 372.5 | 170.5 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,850.0 | 1,300.0 | 2.19× faster |
| logical not | 3 elements | 222.0 | 101.2 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 499.9 | 2.20× faster |
| integer negative | 3 elements, int64 | 223.8 | 101.6 | 2.20× faster |
| integer maximum | 3 elements, int64 | 251.4 | 114.1 | 2.20× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.1 | 120.5 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,105.0 | 500.0 | 2.21× faster |
| operator.right shift | 3 elements | 269.7 | 121.9 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| signbit | 1,024 elements | 361.5 | 163.0 | 2.22× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,050.0 | 4,965.0 | 2.23× faster |
| positive | 3 elements | 233.1 | 104.7 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 4,800.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 2,785.0 | 2.23× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,235.0 | 1,000.0 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| arcsin | 1,024 elements | 4,108.5 | 1,835.0 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| operator.xor | 3 elements | 268.4 | 119.5 | 2.25× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,650.0 | 6,965.0 | 2.25× faster |
| operator.left shift | 3 elements | 269.9 | 120.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,396.5 | 21,490.5 | 2.25× faster |
| invert | 3 elements | 227.3 | 100.9 | 2.25× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,131.5 | 946.0 | 2.25× faster |
| operator.left shift | 1,024 elements | 527.3 | 233.5 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 5,000.0 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.0 | 2,850.0 | 2.26× faster |
| integer absolute | 3 elements, int64 | 220.1 | 97.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| result type | 1,024 elements | 164.9 | 72.6 | 2.27× faster |
| integer operator.less | 3 elements, int64 | 262.7 | 115.6 | 2.27× faster |
| copysign | 1,024 elements | 723.5 | 318.0 | 2.28× faster |
| sqrt | 3 elements | 215.9 | 94.8 | 2.28× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 406.0 | 178.0 | 2.28× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,768.0 | 6,473.5 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 261.1 | 114.3 | 2.28× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,718.0 | 6,440.0 | 2.29× faster |
| in-place bitwise or | 3 elements | 800.0 | 350.0 | 2.29× faster |
| in-place right shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 265.1 | 115.9 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,500.0 | 2.29× faster |
| integer operator.greater | 3 elements, int64 | 266.6 | 116.4 | 2.29× faster |
| operator.right shift | 1,024 elements | 607.8 | 265.2 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| maximum | 3 elements | 261.2 | 113.7 | 2.30× faster |
| atleast 1d | 3 elements | 204.5 | 89.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| column stack | 3 elements | 1,145.5 | 497.0 | 2.30× faster |
| pow | 1,024 elements | 7,113.9 | 3,083.6 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 205.5 | 89.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,500.0 | 2.31× faster |
| copysign | 3 elements | 258.0 | 111.5 | 2.31× faster |
| integer operator.less equal | 3 elements, int64 | 268.8 | 116.1 | 2.32× faster |
| 2D vector absolute value | pre-existing rows | 218.9 | 94.4 | 2.32× faster |
| negative | 3 elements | 234.5 | 101.1 | 2.32× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 714.0 | 307.5 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| ceil | 3 elements | 221.5 | 95.2 | 2.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 550.0 | 2.33× faster |
| integer operator.invert | 3 elements, int64 | 235.8 | 101.3 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 436.5 | 187.5 | 2.33× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 535.5 | 230.0 | 2.33× faster |
| unravel index | 3 elements | 513.5 | 220.5 | 2.33× faster |
| arange | 3 elements | 273.7 | 117.3 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,015.0 | 433.5 | 2.34× faster |
| fmax | 3 elements | 267.0 | 114.0 | 2.34× faster |
| fmin | 3 elements | 267.0 | 114.0 | 2.34× faster |
| abs | 3 elements | 222.8 | 95.1 | 2.34× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 246.8 | 105.2 | 2.35× faster |
| reshape | 1,024 elements | 500.0 | 212.5 | 2.35× faster |
| arccos | 1,024 elements | 4,302.2 | 1,826.6 | 2.36× faster |
| absolute | 3 elements | 223.4 | 94.8 | 2.36× faster |
| integer abs | 1,024 elements, int64 | 442.5 | 187.5 | 2.36× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| vstack | 1,024 elements | 1,643.5 | 696.0 | 2.36× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| integer positive | 3 elements, int64 | 235.9 | 99.2 | 2.38× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,219.0 | 1,353.0 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| atleast 2d | 1,024 elements | 386.0 | 162.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| result type | 3 elements | 172.9 | 72.5 | 2.38× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,005.5 | 420.5 | 2.39× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,210.0 | 2.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 999.9 | 2.40× faster |
| operator.divmod | 1,024 elements | 1,893.0 | 788.4 | 2.40× faster |
| integer positive | 1,024 elements, int64 | 453.7 | 188.9 | 2.40× faster |
| Output reuse: log | 512 × 3, float64 | 5,285.0 | 2,200.0 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 247.7 | 103.0 | 2.40× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,650.0 | 3,180.5 | 2.41× faster |
| atleast 2d | 3 elements | 388.5 | 161.5 | 2.41× faster |
| integer operator.add | 1,024 elements, int64 | 514.4 | 213.7 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,840.0 | 1,175.0 | 2.42× faster |
| integer operator.equal | 3 elements, int64 | 279.2 | 115.5 | 2.42× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 229.8 | 94.7 | 2.43× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,745.0 | 1,952.5 | 2.43× faster |
| floor | 3 elements | 233.4 | 96.0 | 2.43× faster |
| power | 1,024 elements | 7,006.7 | 2,881.8 | 2.43× faster |
| integer operator.not equal | 3 elements, int64 | 281.3 | 115.6 | 2.43× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,014.0 | 4,526.0 | 2.43× faster |
| Array method: max | 3 elements | 381.6 | 156.8 | 2.43× faster |
| divmod | 1,024 elements | 5,200.3 | 2,136.5 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| bincount | 3 elements | 251.0 | 103.0 | 2.44× faster |
| nanmin | 1,024 elements, finite/NaN | 1,799.5 | 738.0 | 2.44× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,610.0 | 660.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,179.5 | 3,757.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 452.7 | 185.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,940.0 | 1,200.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| bitwise invert | 1,024 elements | 472.3 | 192.4 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| diag | 32 elements | 977.0 | 396.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,600.0 | 4,300.0 | 2.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| frombuffer | 1,024 elements | 220.0 | 89.0 | 2.47× faster |
| bitwise not | 1,024 elements | 450.0 | 182.0 | 2.47× faster |
| frombuffer | 3 elements | 219.0 | 88.5 | 2.47× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,992.0 | 4,439.0 | 2.48× faster |
| around.decimals | 1,024 elements | 2,130.0 | 859.0 | 2.48× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,250.0 | 2.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.0 | 2,875.0 | 2.48× faster |
| around.decimals | 3 elements | 1,558.0 | 627.5 | 2.48× faster |
| add | 3 elements | 242.6 | 97.6 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 4,300.0 | 2.49× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,455.0 | 2,995.0 | 2.49× faster |
| integer operator.positive | 3 elements, int64 | 254.9 | 102.2 | 2.49× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.0 | 2,350.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,750.0 | 4,700.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 620.0 | 2.50× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,420.0 | 2.50× faster |
| integer operator.absolute | 3 elements, int64 | 238.9 | 95.2 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 4,700.0 | 2.51× faster |
| round.decimals | 3 elements | 1,568.0 | 624.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.0 | 4,300.0 | 2.51× faster |
| round.decimals | 1,024 elements | 2,134.0 | 849.5 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 246.4 | 97.9 | 2.52× faster |
| integer operator.positive | 1,024 elements, int64 | 471.0 | 186.8 | 2.52× faster |
| pow | 3 elements | 269.1 | 106.7 | 2.52× faster |
| operator.floordiv | 1,024 elements | 1,270.1 | 503.5 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| unravel index | 1,024 elements | 1,818.0 | 720.0 | 2.52× faster |
| integer divmod | 1,024 elements, int64 | 1,983.5 | 785.3 | 2.53× faster |
| integer operator.negative | 3 elements, int64 | 241.8 | 95.7 | 2.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| array equiv | 1,024 elements | 1,281.5 | 506.5 | 2.53× faster |
| bool | scalar 3 | 186.0 | 73.5 | 2.53× faster |
| integer floor divide | 1,024 elements, int64 | 1,248.0 | 493.1 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| full | 1,024 elements | 715.0 | 281.5 | 2.54× faster |
| Array method: min | 3 elements | 376.6 | 148.2 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| vstack | 3 elements | 1,244.0 | 487.5 | 2.55× faster |
| bool | scalar 1,024 | 186.5 | 73.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| power | 3 elements | 271.6 | 106.2 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| Arguments: reshape copy | 8 × 3, float64 | 770.0 | 300.0 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.0 | 290.0 | 2.57× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,105.0 | 430.0 | 2.57× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,460.0 | 6,008.0 | 2.57× faster |
| Array method: prod | 3 elements | 450.5 | 175.0 | 2.57× faster |
| invert | 1,024 elements | 462.6 | 179.5 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,800.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,850.0 | 4,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| log2 | 1,024 elements | 3,668.5 | 1,415.5 | 2.59× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,760.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 3,700.0 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,075.0 | 1,570.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| where(condition): 1d | 512 elements | 1,145.0 | 440.0 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 480.0 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 480.0 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 6,910.0 | 2,650.0 | 2.61× faster |
| multiply | 3 elements | 268.6 | 103.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 900.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,300.0 | 2.62× faster |
| subtract | 3 elements | 243.3 | 92.9 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,700.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| array equal | 1,024 elements | 1,096.5 | 417.5 | 2.63× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,850.5 | 38,723.0 | 2.63× faster |
| shape | 3 elements | 181.5 | 69.0 | 2.63× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,105.0 | 420.0 | 2.63× faster |
| ones | 1,024 elements | 784.4 | 298.1 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 300.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| log | 1,024 elements | 3,672.5 | 1,390.5 | 2.64× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,643.5 | 4,408.5 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,200.0 | 3,100.0 | 2.65× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,985.0 | 1,505.0 | 2.65× faster |
| diag | 3 elements | 764.0 | 288.5 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| diagonal | 1 × 3 | 502.5 | 189.0 | 2.66× faster |
| diagonal | 32 × 32 | 500.0 | 188.0 | 2.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.0 | 830.0 | 2.66× faster |
| shape | 1,024 elements | 182.5 | 68.5 | 2.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| sinh | 1,024 elements | 6,443.5 | 2,414.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,125.0 | 420.0 | 2.68× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 380.7 | 142.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 690.0 | 2.68× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 299.5 | 111.5 | 2.69× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,135.0 | 6,370.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| sin out | 512 elements | 2,250.0 | 835.0 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,100.0 | 3,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,350.0 | 500.0 | 2.70× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,200.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,300.0 | 4,900.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 4,050.0 | 2.72× faster |
| Array method: any | 3 elements | 721.5 | 265.5 | 2.72× faster |
| arctan2 | 1,024 elements | 8,842.2 | 3,248.1 | 2.72× faster |
| count nonzero | 3 elements | 227.5 | 83.5 | 2.72× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 16,057.0 | 5,893.0 | 2.72× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 880.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D vector negation | pre-existing rows | 243.9 | 89.4 | 2.73× faster |
| integer operator.invert | 1,024 elements, int64 | 479.5 | 175.6 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,300.0 | 2.73× faster |
| transpose | 1 × 3 | 311.5 | 114.0 | 2.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 750.0 | 2.73× faster |
| reshape | 3 elements | 523.5 | 191.5 | 2.73× faster |
| transpose | 16 × 64 | 311.0 | 113.5 | 2.74× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,581.5 | 6,773.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 160.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,100.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 830.0 | 2.76× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,760.0 | 1,000.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,050.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 340.0 | 2.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.0 | 790.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 4,700.0 | 2.77× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,000.0 | 2.77× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,946.0 | 6,106.5 | 2.78× faster |
| 3D vector negation | pre-existing rows | 253.7 | 91.4 | 2.78× faster |
| array equiv | 3 elements | 1,035.5 | 373.0 | 2.78× faster |
| eye | 2 × 2 | 743.0 | 267.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| outer | 1,024 elements | 6,409.5 | 2,306.0 | 2.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 3D vector addition | pre-existing rows | 273.1 | 98.0 | 2.79× faster |
| divmod | 3 elements | 552.9 | 198.4 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,010.0 | 720.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| nonzero | 3 elements | 422.5 | 151.0 | 2.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 750.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| eye | 32 × 32 | 1,017.5 | 361.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| sort | 3 elements, non-monotonic | 575.0 | 203.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| full like | 1,024 elements | 867.5 | 305.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 879.0 | 309.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| logical xor | 1,024 elements | 856.1 | 299.2 | 2.86× faster |
| 2D vector subtraction | pre-existing rows | 270.0 | 94.0 | 2.87× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,026.5 | 1,053.5 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,000.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| fmin.different | 3 elements | 235.5 | 81.5 | 2.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,850.0 | 4,100.0 | 2.89× faster |
| flip | 1,024 elements | 350.0 | 121.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,150.0 | 4,200.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| flip | 3 elements | 349.5 | 120.5 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,100.0 | 2.91× faster |
| stack | 1,024 elements | 1,792.3 | 614.7 | 2.92× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,600.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| Array protocol: iter | 3 int64 elements | 448.8 | 153.6 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| Output reuse: stack | 8 × 3, float64 | 1,755.0 | 600.0 | 2.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 4,200.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 4,400.0 | 2.93× faster |
| trace | 32 × 32 | 744.0 | 253.5 | 2.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 775.0 | 2.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.6 | 90.4 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,550.0 | 4,600.0 | 2.95× faster |
| int64 | scalar 1,024 | 211.0 | 71.5 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D vector addition | pre-existing rows | 279.9 | 94.4 | 2.97× faster |
| Output reuse: greater equal | 8 × 3, float64 | 475.0 | 160.0 | 2.97× faster |
| intp | scalar 1,024 | 214.0 | 72.0 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,000.0 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,150.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,450.0 | 2,500.0 | 2.98× faster |
| Output reuse: clip | 8 × 3, float64 | 1,490.0 | 500.0 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 4,300.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.1 | 90.6 | 3.00× faster |
| intp | scalar 3 | 216.5 | 72.0 | 3.01× faster |
| 3D vector subtraction | pre-existing rows | 280.0 | 93.1 | 3.01× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,571.0 | 4,841.0 | 3.01× faster |
| squeeze | 1 × 3 | 229.0 | 76.0 | 3.01× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,627.0 | 4,840.5 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 4,300.0 | 3.02× faster |
| Array method: sum | 1,024 elements | 510.0 | 168.5 | 3.03× faster |
| arange | 1,024 elements | 655.4 | 216.2 | 3.03× faster |
| fliplr | 1,024 elements | 273.0 | 90.0 | 3.03× faster |
| int64 | scalar 3 | 217.0 | 71.5 | 3.03× faster |
| integer power | 1,024 elements, int64 | 1,495.3 | 491.7 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,350.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,221.5 | 1,055.5 | 3.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 520.0 | 170.0 | 3.06× faster |
| positive | 1,024 elements | 609.3 | 199.0 | 3.06× faster |
| all | 1,024 elements | 1,369.3 | 447.2 | 3.06× faster |
| normalize | 1,024 elements | 1,965.9 | 641.2 | 3.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 600.0 | 3.07× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,583.5 | 1,168.0 | 3.07× faster |
| interp.periodic | 1,024 elements | 24,840.5 | 8,082.0 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,300.0 | 5,300.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,500.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| trace | 1 × 3 | 740.5 | 240.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,697.0 | 549.0 | 3.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,584.5 | 512.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| array equal | 3 elements | 849.5 | 274.0 | 3.10× faster |
| fliplr | 3 elements | 276.0 | 89.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,110.0 | 680.0 | 3.10× faster |
| Arguments: index range | 8 × 3, float64 | 1,430.0 | 460.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,000.0 | 2,250.0 | 3.11× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| count nonzero | 1,024 elements | 511.5 | 164.0 | 3.12× faster |
| frombuffer.offset | 3 elements | 413.5 | 132.5 | 3.12× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 132.0 | 3.12× faster |
| Arguments: interp period | 512 elements | 10,095.0 | 3,230.0 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,950.0 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,050.0 | 4,800.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| ix  | 1,024 elements | 1,659.9 | 528.2 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,000.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,150.0 | 5,100.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| size | 1,024 elements | 293.5 | 92.5 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| Arguments: take wrap | 8 × 3, float64 | 795.0 | 250.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 2,220.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 310.0 | 3.19× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 385.0 | 3.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| integer pow | 1,024 elements, int64 | 1,562.4 | 487.5 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,639.7 | 510.3 | 3.21× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 600.0 | 3.22× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 899.9 | 3.22× faster |
| random.randint | 1,024 elements | 8,901.5 | 2,761.5 | 3.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 750.0 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,150.0 | 5,000.0 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 18,477.0 | 5,716.4 | 3.23× faster |
| meshgrid | two 32-element vectors | 8,016.5 | 2,479.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,700.0 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 640.0 | 3.23× faster |
| isneginf | 1,024 elements | 1,149.5 | 355.0 | 3.24× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 2,340.0 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 660.0 | 3.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.0 | 157.3 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,411.0 | 431.9 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,063.5 | 629.5 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 990.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,644.5 | 1,412.5 | 3.29× faster |
| matmul | 3 elements | 467.6 | 141.9 | 3.30× faster |
| integer remainder | 1,024 elements, int64 | 1,619.9 | 491.2 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 513.9 | 155.6 | 3.30× faster |
| squared length | 128 values, stepped bool | 221.5 | 67.0 | 3.31× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 523.8 | 158.4 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,231.0 | 7,927.5 | 3.31× faster |
| broadcast arrays | 1,024 elements | 905.5 | 273.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,050.0 | 3.32× faster |
| take | 1,024 elements | 1,337.0 | 403.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 230.0 | 3.35× faster |
| Array method: any | 1,024 elements | 890.0 | 265.5 | 3.35× faster |
| integer mod | 1,024 elements, int64 | 1,637.0 | 486.9 | 3.36× faster |
| broadcast arrays | 3 elements | 920.5 | 273.5 | 3.37× faster |
| ix  | 3 elements | 1,638.8 | 486.3 | 3.37× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.4 | 158.5 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 514.4 | 152.5 | 3.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.2 | 151.9 | 3.38× faster |
| stack | 3 elements | 1,374.5 | 406.8 | 3.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,900.0 | 4,700.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 535.0 | 3.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| diff | 1,024 elements | 1,602.5 | 472.5 | 3.39× faster |
| Array method: sum | 3 elements | 358.8 | 105.7 | 3.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 1,470.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 350.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 999.9 | 3.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 530.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,050.0 | 600.0 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.3 | 151.0 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,020.0 | 590.0 | 3.42× faster |
| Output reuse: sum | 512 × 3, float64 | 5,890.0 | 1,720.0 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,691.0 | 493.5 | 3.43× faster |
| 2D vector addition | indexed row, tuple as right operand | 514.5 | 150.0 | 3.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,185.0 | 5,005.0 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 825.0 | 240.0 | 3.44× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| argmax | 1,024 elements | 1,069.0 | 310.5 | 3.44× faster |
| integer divide | 3 elements, int64 | 518.9 | 150.7 | 3.44× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,630.0 | 1,635.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,000.0 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.4 | 152.7 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| flatnonzero | 3 elements | 752.5 | 217.5 | 3.46× faster |
| Arguments: ones like shape | 8 × 3, float64 | 865.0 | 250.0 | 3.46× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,654.5 | 3,362.0 | 3.47× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 865.0 | 249.5 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 537.2 | 154.7 | 3.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 950.0 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.4 | 145.4 | 3.48× faster |
| diff | 3 elements | 1,351.5 | 388.0 | 3.48× faster |
| 2D vector addition | indexed row, tuple as left operand | 531.0 | 152.3 | 3.49× faster |
| mod | 1,024 elements | 4,992.4 | 1,429.7 | 3.49× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.1 | 151.5 | 3.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 557.0 | 159.2 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 799.9 | 3.50× faster |
| moveaxis | 16 × 64 | 2,043.0 | 583.5 | 3.50× faster |
| log10 | 1,024 elements | 5,282.0 | 1,508.5 | 3.50× faster |
| moveaxis | 1 × 3 | 2,049.0 | 584.0 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 516.1 | 146.8 | 3.52× faster |
| 3D vector addition | indexed row, tuple as right operand | 530.7 | 150.9 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,050.0 | 3.52× faster |
| random.rand | 3 elements | 466.0 | 132.0 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 850.0 | 240.0 | 3.54× faster |
| remainder | 1,024 elements | 5,137.1 | 1,450.2 | 3.54× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 1,960.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| where | 1,024 elements | 1,057.0 | 295.1 | 3.58× faster |
| count nonzero | 128 values, packed bool | 195.5 | 54.5 | 3.59× faster |
| integer true divide | 3 elements, int64 | 515.2 | 143.6 | 3.59× faster |
| Output reuse: round | 512 × 3, float64 | 1,005.0 | 280.0 | 3.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.7 | 117.2 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,100.0 | 3.59× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,760.0 | 490.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 590.0 | 3.61× faster |
| cumprod | 1,024 elements | 4,719.5 | 1,306.2 | 3.61× faster |
| identity | 32 × 32 | 1,392.0 | 385.0 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 4,700.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,350.0 | 1,200.0 | 3.62× faster |
| Arguments: std correction | 512 × 3, float64 | 17,145.0 | 4,715.0 | 3.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 850.0 | 3.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,100.0 | 850.0 | 3.65× faster |
| where | 3 elements | 482.5 | 132.2 | 3.65× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 830.0 | 3.65× faster |
| vecdot | 3 elements | 405.5 | 111.0 | 3.65× faster |
| integer operator.matmul | 3 elements, int64 | 460.2 | 125.8 | 3.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,020.0 | 2,465.0 | 3.66× faster |
| integer true divide | 1,024 elements, int64 | 1,181.5 | 322.5 | 3.66× faster |
| squared distance | 1,024 elements | 1,254.1 | 342.3 | 3.66× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 766.0 | 209.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| Output reuse: std | 512 × 3, float64 | 17,955.0 | 4,890.0 | 3.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 439.9 | 119.8 | 3.67× faster |
| Arguments: std dtype | 512 × 3, float64 | 17,495.0 | 4,750.0 | 3.68× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 999.9 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 470.0 | 3.70× faster |
| ones like | 1,024 elements | 1,050.0 | 283.0 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,050.0 | 3.71× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 455.0 | 3.71× faster |
| linalg.norm | 1,024 elements | 1,178.3 | 316.7 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| linspace: dtype=int64 | 512 samples | 3,950.0 | 1,050.0 | 3.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,300.0 | 3.77× faster |
| hstack | 1,024 elements | 1,356.8 | 359.8 | 3.77× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,302.5 | 12,803.0 | 3.77× faster |
| fromiter | 1,024 elements | 14,303.0 | 3,789.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 899.9 | 3.78× faster |
| squared length | 128 values, packed bool | 201.0 | 53.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| 3D vector subtraction | existing row, tuple as right operand | 452.9 | 119.0 | 3.81× faster |
| broadcast shapes | 1,024 elements | 887.5 | 233.0 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 800.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 434.0 | 113.5 | 3.82× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,980.0 | 1,825.0 | 3.82× faster |
| identity | 2 × 2 | 1,128.5 | 294.5 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,715.0 | 1,230.0 | 3.83× faster |
| ravel multi index | 3 elements | 649.0 | 169.0 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 440.0 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 190.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| broadcast shapes | 3 elements | 902.5 | 233.0 | 3.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 467.3 | 120.6 | 3.87× faster |
| 3D vector addition | existing row, tuple as left operand | 467.4 | 120.4 | 3.88× faster |
| 2D vector addition | existing row, tuple as left operand | 443.1 | 114.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,450.0 | 1,400.0 | 3.89× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.8 | 108.6 | 3.89× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 845.5 | 217.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 466.2 | 119.2 | 3.91× faster |
| 3D vector addition | existing row, tuple as right operand | 451.3 | 115.3 | 3.91× faster |
| linspace: dtype=bool | 512 samples | 3,760.0 | 960.0 | 3.92× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,684.5 | 429.5 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 3,000.0 | 3.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,059.0 | 3,063.0 | 3.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 160.0 | 3.94× faster |
| 2D vector addition | existing row, tuple as right operand | 449.1 | 114.0 | 3.94× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,460.0 | 370.0 | 3.95× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,100.0 | 3.95× faster |
| rollaxis | 16 × 64 | 500.5 | 126.5 | 3.96× faster |
| matmul | 1,024 elements | 956.4 | 241.3 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,660.0 | 920.0 | 3.98× faster |
| integer operator.true divide | 3 elements, int64 | 545.6 | 136.8 | 3.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 455.3 | 114.1 | 3.99× faster |
| rollaxis | 1 × 3 | 505.0 | 126.5 | 3.99× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,389.5 | 3,347.5 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 800.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,000.0 | 1,250.0 | 4.00× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,964.0 | 4,234.5 | 4.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,010.0 | 1,250.0 | 4.01× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 472.0 | 117.5 | 4.02× faster |
| degrees | 1,024 elements | 1,186.4 | 294.3 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 460.8 | 114.3 | 4.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,850.0 | 1,200.0 | 4.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,400.0 | 4.04× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,970.0 | 980.0 | 4.05× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,460.5 | 3,074.5 | 4.05× faster |
| radians | 1,024 elements | 1,237.2 | 305.0 | 4.06× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.7 | 114.9 | 4.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,620.0 | 890.0 | 4.07× faster |
| deg2rad | 1,024 elements | 1,244.7 | 304.9 | 4.08× faster |
| repeat | 1,024 elements | 1,978.0 | 484.0 | 4.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 469.6 | 114.8 | 4.09× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.4 | 112.4 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 950.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| expand dims | 3 elements | 1,180.0 | 286.5 | 4.12× faster |
| expand dims | 1,024 elements | 1,175.5 | 285.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 200.0 | 4.15× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,466.5 | 1,074.5 | 4.16× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 190.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| unique: return index | 512 elements | 9,000.0 | 2,145.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| full like | 3 elements | 606.0 | 144.0 | 4.21× faster |
| broadcast to | 1,024 elements | 1,596.0 | 379.0 | 4.21× faster |
| rad2deg | 1,024 elements | 1,232.7 | 292.5 | 4.21× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,965.0 | 940.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,010.0 | 4.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 900.0 | 4.22× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,235.2 | 292.4 | 4.22× faster |
| integer divide | 1,024 elements, int64 | 1,264.6 | 298.8 | 4.23× faster |
| full | 3 elements | 482.5 | 114.0 | 4.23× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 53,696.5 | 12,655.5 | 4.24× faster |
| broadcast to | 3 elements | 1,627.5 | 383.5 | 4.24× faster |
| Array method: all | 3 elements | 653.8 | 154.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 62,868.5 | 14,672.5 | 4.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,150.0 | 500.0 | 4.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| ptp | 1,024 elements | 1,601.0 | 371.5 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| isposinf | 1,024 elements | 1,522.5 | 352.5 | 4.32× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,876.0 | 5,052.2 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 660.0 | 4.33× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 180.0 | 4.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,430.0 | 560.0 | 4.34× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 410.0 | 4.34× faster |
| linspace: endpoint=False | 512 samples | 2,805.0 | 645.0 | 4.35× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 2,800.0 | 4.36× faster |
| array split | 1,024 elements | 4,411.0 | 1,012.0 | 4.36× faster |
| interp | 3 elements | 552.5 | 126.5 | 4.37× faster |
| array split | 3 elements | 3,863.0 | 881.5 | 4.38× faster |
| indices | 32 × 32 | 2,375.0 | 541.5 | 4.39× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 440.0 | 4.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,473.5 | 1,016.0 | 4.40× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 340.0 | 4.41× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,330.0 | 980.0 | 4.42× faster |
| interp.unordered | 3 elements | 579.5 | 131.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 970.0 | 4.43× faster |
| Array protocol: iter | 1,024 int64 elements | 22,024.0 | 4,957.6 | 4.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| clip | 1,024 elements | 1,678.0 | 374.9 | 4.48× faster |
| vecdot | 1,024 elements | 840.0 | 187.0 | 4.49× faster |
| Output reuse: mean | 512 × 3, float64 | 7,055.0 | 1,570.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 180.0 | 4.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.0 | 280.0 | 4.50× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 376.5 | 83.5 | 4.51× faster |
| meshgrid | two 3-element vectors | 7,156.5 | 1,577.5 | 4.54× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,030.0 | 4.54× faster |
| argwhere | 1,024 elements | 3,436.2 | 752.0 | 4.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.0 | 1,030.0 | 4.59× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,882.0 | 9,985.0 | 4.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,500.0 | 2,500.0 | 4.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| in-place mod | 1,024 elements | 2,300.0 | 500.0 | 4.60× faster |
| split | 1,024 elements | 4,960.5 | 1,074.5 | 4.62× faster |
| 3D vector dot product | pre-existing rows | 363.0 | 78.4 | 4.63× faster |
| Arguments: var ddof | 512 × 3, float64 | 17,275.0 | 3,725.0 | 4.64× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 390.0 | 4.64× faster |
| hypot | 1,024 elements | 4,263.4 | 918.5 | 4.64× faster |
| operator.matmul | 3 elements | 444.0 | 95.5 | 4.65× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,400.0 | 2,450.0 | 4.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| 2D vector cross product | pre-existing rows | 339.4 | 72.2 | 4.70× faster |
| Arguments: var correction | 512 × 3, float64 | 16,555.0 | 3,515.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| dot | 3 elements | 365.8 | 77.4 | 4.73× faster |
| distance | 1,024 elements | 1,757.0 | 371.3 | 4.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,000.0 | 4.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 799.9 | 4.75× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,580.0 | 3,480.0 | 4.76× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 399.5 | 83.5 | 4.78× faster |
| Output reuse: var | 512 × 3, float64 | 17,450.0 | 3,640.0 | 4.79× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,590.0 | 540.0 | 4.80× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 200.0 | 4.80× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,592.0 | 331.0 | 4.81× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,410.0 | 500.0 | 4.82× faster |
| round | 1,024 elements | 860.3 | 178.0 | 4.83× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,335.0 | 5,440.0 | 4.84× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| around | 1,024 elements | 958.5 | 197.5 | 4.85× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,305.0 | 6,035.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| inner | 1,024 elements | 907.5 | 186.0 | 4.88× faster |
| Array method: mean | 1,024 elements | 1,575.5 | 322.5 | 4.89× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| operator.matmul | 1,024 elements | 868.5 | 177.0 | 4.91× faster |
| split | 3 elements | 4,513.5 | 917.5 | 4.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,320.0 | 470.0 | 4.94× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,363.5 | 6,550.5 | 4.94× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 340.0 | 4.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,000.0 | 4.95× faster |
| dot | 1,024 elements | 825.6 | 166.2 | 4.97× faster |
| Output reuse: round | 8 × 3, float64 | 795.0 | 160.0 | 4.97× faster |
| prod | 1,024 elements | 2,232.0 | 448.0 | 4.98× faster |
| inner | 3 elements | 464.0 | 93.0 | 4.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,673.5 | 334.5 | 5.00× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,200.0 | 6,030.0 | 5.01× faster |
| 2D vector dot product | pre-existing rows | 367.8 | 73.4 | 5.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 2,450.0 | 5.02× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,682.0 | 335.0 | 5.02× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,672.0 | 333.0 | 5.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 345.0 | 5.04× faster |
| Output reuse: take | 512 × 3, float64 | 2,120.0 | 420.0 | 5.05× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,681.5 | 332.0 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| take | 3 elements | 678.0 | 133.5 | 5.08× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,535.0 | 5,390.0 | 5.11× faster |
| array | 1,024 elements | 18,583.0 | 3,636.0 | 5.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,200.0 | 5.17× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 580.0 | 5.17× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,020.0 | 970.0 | 5.18× faster |
| squared length | 1,024 elements | 816.3 | 157.1 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,550.0 | 490.0 | 5.20× faster |
| Array method: mean | 3 elements | 1,396.0 | 268.0 | 5.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,830.0 | 350.0 | 5.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,045.0 | 960.0 | 5.26× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 620.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,045.0 | 1,720.0 | 5.26× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| 2D vector squared length | pre-existing rows | 390.8 | 74.2 | 5.27× faster |
| interp | 1,024 elements | 3,388.5 | 643.0 | 5.27× faster |
| bincount | 1,024 elements | 1,253.5 | 237.5 | 5.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| nonzero | 1,024 elements | 2,293.0 | 430.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| Arguments: unique options | 512 elements | 16,345.0 | 3,060.0 | 5.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,315.0 | 245.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| determinant | 32 × 32 | 6,386.1 | 1,187.3 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 500.0 | 5.38× faster |
| 3D vector squared length | pre-existing rows | 379.8 | 70.5 | 5.39× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.0 | 290.0 | 5.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| flatnonzero | 1,024 elements | 2,654.0 | 489.5 | 5.42× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,095.0 | 1,490.0 | 5.43× faster |
| linalg.det | 32 × 32 | 6,378.3 | 1,172.0 | 5.44× faster |
| squared length | 3 elements | 384.5 | 70.6 | 5.45× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 750.0 | 5.47× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 2,100.0 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| repeat | 3 elements | 819.5 | 149.0 | 5.50× faster |
| hstack | 3 elements | 895.0 | 162.6 | 5.50× faster |
| diagflat | 32 elements | 2,680.0 | 485.0 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 1,800.0 | 5.56× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,394.0 | 6,353.5 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| argmin | 1,024 elements | 1,066.5 | 190.5 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,580.0 | 3,130.0 | 5.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 160.0 | 5.62× faster |
| Output reuse: amax | 8 × 3, float64 | 1,470.0 | 260.0 | 5.65× faster |
| amin | 1,024 elements | 1,151.9 | 203.5 | 5.66× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,753.0 | 1,188.5 | 5.68× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,671.0 | 1,174.0 | 5.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,030.0 | 180.0 | 5.72× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| amax | 1,024 elements | 1,114.8 | 193.8 | 5.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 250.0 | 5.80× faster |
| ones | 3 elements | 538.2 | 92.7 | 5.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| Output reuse: sum | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,246.0 | 212.9 | 5.85× faster |
| ravel multi index | 1,024 elements | 3,764.5 | 639.0 | 5.89× faster |
| isclose | 1,024 elements | 10,439.5 | 1,767.5 | 5.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 800.0 | 5.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.0 | 480.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.0 | 1,695.0 | 5.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,100.0 | 1,690.0 | 5.98× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,420.0 | 5.99× faster |
| Output reuse: all | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,252.0 | 208.0 | 6.02× faster |
| argmax | 3 elements | 779.0 | 129.0 | 6.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 1,950.0 | 6.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,655.0 | 1,760.0 | 6.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 8,500.0 | 1,400.0 | 6.07× faster |
| Output reuse: amin | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| argmin | 3 elements | 782.0 | 128.5 | 6.09× faster |
| Output reuse: prod | 8 × 3, float64 | 1,350.0 | 220.0 | 6.14× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,045.0 | 170.0 | 6.15× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,710.0 | 440.0 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,180.0 | 840.0 | 6.17× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,480.0 | 240.0 | 6.17× faster |
| Output reuse: any | 8 × 3, float64 | 1,420.0 | 230.0 | 6.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| around | 3 elements | 724.5 | 117.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| zeros like | 1,024 elements | 921.4 | 148.0 | 6.23× faster |
| unique: return index | 8 elements | 2,930.0 | 470.0 | 6.23× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,973.0 | 4,786.5 | 6.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,005.0 | 320.0 | 6.27× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,845.0 | 930.0 | 6.28× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,950.0 | 1,900.0 | 6.29× faster |
| sum | 1,024 elements | 1,153.5 | 181.7 | 6.35× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,795.0 | 3,874.5 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,080.0 | 480.0 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,360.0 | 2,380.0 | 6.45× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,900.0 | 6.47× faster |
| outer | 3 elements | 1,098.5 | 169.5 | 6.48× faster |
| random.uniform | 3 elements | 1,219.5 | 188.0 | 6.49× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,340.0 | 1,130.0 | 6.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,800.0 | 6.50× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,270.0 | 1,115.0 | 6.52× faster |
| ones like | 3 elements | 771.5 | 118.0 | 6.54× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 260.0 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,880.0 | 440.0 | 6.55× faster |
| linspace | 1,024 elements | 3,138.6 | 478.3 | 6.56× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 1,900.0 | 6.58× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,146.0 | 174.0 | 6.59× faster |
| argsort | 3 elements, non-monotonic | 867.5 | 131.5 | 6.60× faster |
| linspace: dtype=int64 | 8 samples | 3,305.0 | 500.0 | 6.61× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 430.0 | 6.63× faster |
| searchsorted | 3 elements | 641.0 | 96.5 | 6.64× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,850.0 | 6.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| diagflat | 3 elements | 2,346.5 | 351.5 | 6.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 270.0 | 6.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,050.0 | 6.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,670.0 | 242.0 | 6.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,150.0 | 600.0 | 6.92× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,656.0 | 238.5 | 6.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,650.0 | 1,100.0 | 6.95× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,115.0 | 160.0 | 6.97× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,600.0 | 1,800.0 | 7.00× faster |
| allclose | 1,024 elements | 11,500.5 | 1,642.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 3,230.0 | 460.0 | 7.02× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,870.0 | 1,120.0 | 7.03× faster |
| round | 3 elements | 666.6 | 94.6 | 7.05× faster |
| ptp | 3 elements | 1,382.5 | 196.0 | 7.05× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 503.0 | 71.0 | 7.08× faster |
| any | 3 elements | 1,193.5 | 168.0 | 7.10× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,350.0 | 190.0 | 7.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| isneginf | 3 elements | 837.0 | 117.5 | 7.12× faster |
| cumsum | 3 elements | 1,014.5 | 142.0 | 7.14× faster |
| zeros like | 3 elements | 670.5 | 93.6 | 7.16× faster |
| linspace: retstep=True | 8 samples | 2,655.0 | 370.0 | 7.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| Arguments: interp period | 8 elements | 5,775.0 | 800.0 | 7.22× faster |
| tile | 1,024 elements | 2,301.5 | 318.5 | 7.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 600.0 | 7.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 255.0 | 7.33× faster |
| linspace: endpoint=False | 8 samples | 2,570.0 | 350.0 | 7.34× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,359.5 | 181.0 | 7.51× faster |
| prod | 3 elements | 951.5 | 126.5 | 7.52× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,200.0 | 3,470.0 | 7.55× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,650.0 | 7.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.0 | 440.0 | 7.59× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,740.0 | 3,450.0 | 7.75× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,225.0 | 3,620.0 | 7.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,960.0 | 3,440.0 | 7.84× faster |
| indices | 2 × 2 | 1,713.5 | 216.5 | 7.91× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,433.0 | 181.0 | 7.92× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,055.0 | 3,410.0 | 7.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,440.0 | 3,675.0 | 8.01× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,550.0 | 3,660.0 | 8.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,120.0 | 3,450.0 | 8.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,800.0 | 220.0 | 8.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| 3D vector squared distance | pre-existing rows | 635.9 | 77.4 | 8.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,162.5 | 140.5 | 8.27× faster |
| any | 1,024 elements | 1,394.5 | 168.0 | 8.30× faster |
| 2D vector squared distance | pre-existing rows | 641.7 | 76.5 | 8.39× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,793.0 | 213.5 | 8.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,440.0 | 170.0 | 8.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| mean | 1,024 elements | 1,885.0 | 219.0 | 8.61× faster |
| cross | 1,024 × 3 | 16,274.0 | 1,890.3 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,900.0 | 220.0 | 8.64× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,995.0 | 230.0 | 8.67× faster |
| squared distance | 3 elements | 636.9 | 73.4 | 8.68× faster |
| cumprod | 3 elements | 1,034.6 | 119.2 | 8.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,494.5 | 168.5 | 8.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,516.0 | 170.0 | 8.92× faster |
| isposinf | 3 elements | 1,032.0 | 115.5 | 8.94× faster |
| amin | 3 elements | 1,000.7 | 111.5 | 8.97× faster |
| clip | 3 elements | 1,314.3 | 146.4 | 8.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,560.0 | 1,510.0 | 8.98× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 463.0 | 51.5 | 8.99× faster |
| interp.periodic | 3 elements | 5,883.0 | 652.5 | 9.02× faster |
| sum | 3 elements | 995.2 | 109.4 | 9.10× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 200.0 | 9.10× faster |
| std | 1,024 elements | 6,046.0 | 658.0 | 9.19× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 473.5 | 51.5 | 9.19× faster |
| var | 1,024 elements | 5,666.5 | 615.5 | 9.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,450.0 | 700.0 | 9.21× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 255.0 | 9.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector length (norm) | pre-existing rows | 783.1 | 83.6 | 9.37× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,345.0 | 250.0 | 9.38× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 520.0 | 9.40× faster |
| linalg.norm | 3 elements | 744.8 | 79.2 | 9.40× faster |
| 3D vector length (norm) | pre-existing rows | 788.7 | 83.7 | 9.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| amax | 3 elements | 1,024.5 | 108.4 | 9.45× faster |
| roll | 1,024 elements | 4,665.0 | 492.0 | 9.48× faster |
| fabs | 1,024 elements | 2,153.5 | 225.5 | 9.55× faster |
| all | 3 elements | 1,154.8 | 120.0 | 9.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 170.0 | 9.76× faster |
| interp.unordered | 1,024 elements | 46,585.5 | 4,748.5 | 9.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 650.0 | 9.85× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,482.0 | 252.0 | 9.85× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,805.0 | 589.0 | 9.86× faster |
| tan | 1,024 elements | 4,357.6 | 434.2 | 10.04× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 700.0 | 10.14× faster |
| cos | 1,024 elements | 4,403.1 | 431.1 | 10.21× faster |
| sin | 1,024 elements | 4,142.6 | 403.1 | 10.28× faster |
| Output reuse: mean | 8 × 3, float64 | 2,490.0 | 240.0 | 10.38× faster |
| distance | 3 elements | 1,084.2 | 104.5 | 10.38× faster |
| 2D vector distance | pre-existing rows | 1,081.2 | 104.2 | 10.38× faster |
| 3D vector distance | pre-existing rows | 1,087.5 | 104.5 | 10.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,580.0 | 820.0 | 10.46× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,625.0 | 1,872.0 | 10.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,350.0 | 700.0 | 10.50× faster |
| Output reuse: all | 512 × 3, float64 | 5,040.0 | 480.0 | 10.50× faster |
| mean | 3 elements | 1,656.0 | 156.0 | 10.62× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,741.0 | 158.5 | 10.98× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 280.0 | 11.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 650.0 | 11.08× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,020.0 | 180.0 | 11.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,817.0 | 1,662.5 | 11.32× faster |
| determinant | 3 × 3 | 1,575.1 | 137.9 | 11.42× faster |
| Output reuse: var | 8 × 3, float64 | 5,540.0 | 480.0 | 11.54× faster |
| linalg.det | 3 × 3 | 1,516.9 | 130.4 | 11.63× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,695.0 | 144.5 | 11.73× faster |
| linspace | 3 elements | 2,418.7 | 203.3 | 11.90× faster |
| Output reuse: std | 8 × 3, float64 | 5,920.0 | 495.0 | 11.96× faster |
| 3D vector normalization | pre-existing rows | 1,194.9 | 98.9 | 12.08× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 92,818.0 | 7,678.5 | 12.09× faster |
| random.randint | 3 elements | 2,928.0 | 238.5 | 12.28× faster |
| nansum | 1,024 elements, finite/NaN | 4,394.5 | 354.0 | 12.41× faster |
| argwhere | 3 elements | 1,544.8 | 122.5 | 12.61× faster |
| unique: return counts | 8 elements | 5,310.0 | 420.0 | 12.64× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,920.0 | 230.0 | 12.70× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,950.5 | 151.5 | 12.87× faster |
| Arguments: unique equal nan | 8 elements | 4,975.0 | 385.0 | 12.92× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,300.0 | 945.0 | 13.02× faster |
| roll | 3 elements | 4,223.5 | 323.0 | 13.08× faster |
| normalize | 3 elements | 1,226.8 | 93.8 | 13.08× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,220.0 | 2,155.0 | 13.10× faster |
| 2D vector normalization | pre-existing rows | 1,250.6 | 95.4 | 13.11× faster |
| sum | 128 values, packed bool | 1,305.5 | 98.0 | 13.32× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,745.0 | 2,120.0 | 13.56× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,645.0 | 550.0 | 13.90× faster |
| tile | 3 elements | 1,940.5 | 138.0 | 14.06× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,915.0 | 560.0 | 14.13× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,195.0 | 650.0 | 14.15× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,705.0 | 2,150.0 | 14.28× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,017.0 | 3,822.0 | 14.66× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,500.0 | 1,800.0 | 14.72× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,405.0 | 2,120.0 | 14.81× faster |
| Arguments: var correction | 8 × 3, float64 | 5,360.0 | 360.0 | 14.89× faster |
| Arguments: unique options | 8 elements | 8,830.0 | 590.0 | 14.97× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,755.0 | 380.0 | 15.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,435.0 | 1,800.0 | 15.24× faster |
| nanmin | 3 elements, finite/NaN | 1,665.5 | 108.5 | 15.35× faster |
| nanmax | 3 elements, finite/NaN | 1,673.5 | 109.0 | 15.35× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,397.0 | 806.5 | 15.37× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,770.0 | 370.0 | 15.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,245.0 | 1,670.0 | 15.72× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,270.0 | 1,660.0 | 15.83× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,406.5 | 766.5 | 16.19× faster |
| Array protocol: contains | 3 int64 elements | 1,063.7 | 65.3 | 16.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,700.0 | 345.0 | 16.52× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,195.0 | 1,450.0 | 16.69× faster |
| Arguments: std correction | 8 × 3, float64 | 5,680.0 | 340.0 | 16.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,150.0 | 1,440.0 | 16.77× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,005.0 | 1,490.0 | 16.78× faster |
| unique | 1,024 elements | 8,097.6 | 476.7 | 16.99× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,427.5 | 661.5 | 17.28× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,390.0 | 310.0 | 17.39× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,833.0 | 162.0 | 17.49× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,890.0 | 1,415.0 | 17.59× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,754.0 | 1,321.0 | 17.98× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,780.5 | 209.0 | 18.09× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,220.0 | 880.0 | 18.43× faster |
| sum | 16,384 values, packed bool | 7,985.5 | 430.5 | 18.55× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,967.0 | 200.0 | 19.84× faster |
| nansum | 3 elements, finite/NaN | 2,300.0 | 108.5 | 21.20× faster |
| unique | 3 elements | 5,100.0 | 233.4 | 21.85× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,440.0 | 680.0 | 28.59× faster |
| unique: axis=0, return index | 8 × 2 | 16,995.0 | 550.0 | 30.90× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,200.0 | 710.0 | 31.27× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,445.0 | 4,875.0 | 31.27× faster |
| isclose | 3 elements | 8,342.0 | 261.5 | 31.90× faster |
| unique: axis=0, return counts | 512 × 2 | 139,720.1 | 4,325.0 | 32.31× faster |
| std | 3 elements | 5,101.0 | 154.0 | 33.12× faster |
| unique: axis=0, return counts | 8 × 2 | 18,435.0 | 520.0 | 35.45× faster |
| unique: axis=0, return index | 512 × 2 | 143,195.0 | 3,875.0 | 36.95× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,495.0 | 5,050.0 | 40.10× faster |
| var | 3 elements | 4,741.0 | 115.5 | 41.05× faster |
| allclose | 3 elements | 9,444.5 | 147.5 | 64.03× faster |
| cross | 3 elements | 11,046.0 | 99.6 | 110.90× faster |
| 3D vector cross product | pre-existing rows | 11,470.0 | 94.4 | 121.50× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,423.5 | 174.5 | 122.77× faster |
| Array protocol: repr | 3 int64 elements | 13,563.0 | 107.7 | 125.93× faster |
| coplanar | 4 points | 13,525.5 | 53.0 | 255.20× faster |
| coplanar | 1,024 points | 721,904.2 | 1,084.0 | 665.96× faster |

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
