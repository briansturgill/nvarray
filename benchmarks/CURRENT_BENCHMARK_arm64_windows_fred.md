# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-16 17:32 Mountain Standard Time on **fred**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2090/2125**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.85× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,338.5 | 17,811.0 | 3.34× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,392.0 | 17,899.5 | 3.32× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,360.5 | 17,265.0 | 3.22× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,374.5 | 15,828.5 | 2.95× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,357.5 | 15,616.0 | 2.91× slower |
| Strided predicates: isneginf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 12,526.5 | 21,776.5 | 1.74× slower |
| Strided predicates: isposinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 13,448.5 | 21,635.5 | 1.61× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 366.5 | 544.0 | 1.48× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,897.0 | 8,192.0 | 1.39× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 5,966.0 | 8,202.5 | 1.37× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 391.0 | 500.5 | 1.28× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 387.5 | 491.5 | 1.27× slower |
| Typed indices: unravel index **NumPy wins** | 1,024 indices, strided int64 matrix, C order | 3,813.5 | 4,711.0 | 1.24× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 412.5 | 493.0 | 1.20× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 330.5 | 367.0 | 1.11× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,516.5 | 2,769.0 | 1.10× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 340.5 | 372.0 | 1.09× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 353.0 | 381.0 | 1.08× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 346.5 | 373.0 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 341.5 | 363.5 | 1.06× slower |
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 12,278.0 | 13,017.0 | 1.06× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 12,276.5 | 13,009.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,796.0 | 5,959.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 80.5 | 82.0 | 1.02× slower |
| Strided predicates: signbit **NumPy wins** | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,693.0 | 2,709.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.5 | 51.8 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,754.5 | 8,800.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.5 | 51.7 | 1.00× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,749.5 | 8,766.5 | 1.00× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,902.0 | 5,912.5 | 1.00× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,769.5 | 8,774.5 | 1.00× slower |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Column-major output: add | 128 × 256, int64, transposed | 8,625.0 | 8,621.0 | 1.00× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,625.5 | 8,615.0 | 1.00× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,625.5 | 8,602.0 | 1.00× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,900.0 | 5,868.0 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,943.0 | 10,825.0 | 1.01× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,727.0 | 8,607.0 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,909.0 | 8,755.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 199.5 | 195.8 | 1.02× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,584.5 | 10,232.5 | 1.03× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,691.5 | 10,190.5 | 1.05× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 359.5 | 341.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 84.6 | 79.3 | 1.07× faster |
| Array method: tolist | 3 elements | 105.0 | 98.2 | 1.07× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 735.0 | 663.5 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,386.5 | 45,103.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,798.0 | 49,011.5 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 115.0 | 100.0 | 1.15× faster |
| Array method: reshape | 1,024 elements | 150.7 | 130.9 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,646.0 | 10,052.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 173.5 | 149.5 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 215.8 | 185.8 | 1.16× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,831.5 | 8,428.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 159.5 | 135.5 | 1.18× faster |
| Array method: transpose | 3 elements | 174.0 | 147.5 | 1.18× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 806.0 | 678.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 120.0 | 99.0 | 1.21× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,179.5 | 20,677.5 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,474.3 | 1,206.2 | 1.22× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 570.5 | 464.5 | 1.23× faster |
| Array method: ravel | 3 elements | 100.3 | 79.7 | 1.26× faster |
| Array method: ravel | 1,024 elements | 100.3 | 79.6 | 1.26× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,816.5 | 1,416.0 | 1.28× faster |
| Array method: reshape | 3 elements | 151.6 | 116.2 | 1.30× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,310.0 | 13,263.5 | 1.31× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 350.0 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,158.5 | 38,891.5 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,662.5 | 35,334.0 | 1.32× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,705.5 | 6,557.0 | 1.33× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,685.0 | 6,468.0 | 1.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,657.7 | 1,230.2 | 1.35× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,691.5 | 6,449.5 | 1.35× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,701.0 | 6,453.5 | 1.35× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,731.0 | 6,469.5 | 1.35× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,739.0 | 6,464.0 | 1.35× faster |
| Output reuse: isinf | 512 × 3, float64 | 475.0 | 350.0 | 1.36× faster |
| iterable | 3 elements | 107.5 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 107.5 | 78.0 | 1.38× faster |
| float64 | scalar 3 | 109.0 | 78.5 | 1.39× faster |
| float64 | scalar 1,024 | 109.5 | 78.5 | 1.39× faster |
| Output reuse: sqrt | 512 × 3, float64 | 820.0 | 580.0 | 1.41× faster |
| zeros | 1,024 elements | 244.0 | 172.5 | 1.41× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,103.0 | 2,182.5 | 1.42× faster |
| divide | 3 elements | 260.2 | 176.3 | 1.48× faster |
| mod | 3 elements | 298.1 | 199.8 | 1.49× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 368.5 | 245.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,337.8 | 1,549.6 | 1.51× faster |
| empty like | 3 elements | 232.5 | 154.0 | 1.51× faster |
| Column-major output: add | 16 × 8, float64, transposed | 369.5 | 243.5 | 1.52× faster |
| true divide | 3 elements | 267.2 | 175.9 | 1.52× faster |
| remainder | 3 elements | 303.6 | 198.9 | 1.53× faster |
| nvarray | 1,024 elements | 244.5 | 159.5 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,090.0 | 3,955.0 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,085.0 | 3,950.0 | 1.54× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 376.5 | 244.0 | 1.54× faster |
| integer add | 1,024 elements, int64 | 494.9 | 319.1 | 1.55× faster |
| negative | 1,024 elements | 448.5 | 288.6 | 1.55× faster |
| zeros | 3 elements | 134.6 | 86.1 | 1.56× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 363.0 | 232.0 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,853.5 | 16,446.0 | 1.57× faster |
| nvarray | 3 elements | 136.3 | 86.6 | 1.57× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,981.0 | 10,090.0 | 1.58× faster |
| frombuffer.writable | 1,024 elements | 168.0 | 104.5 | 1.61× faster |
| empty | 3 elements | 135.2 | 83.7 | 1.62× faster |
| frombuffer.writable | 3 elements | 168.5 | 104.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,945.0 | 9,745.0 | 1.64× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,973.0 | 2,427.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,347.0 | 3,869.0 | 1.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,020.0 | 9,720.0 | 1.65× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 361.0 | 219.0 | 1.65× faster |
| integer add | 3 elements, int64 | 265.5 | 160.9 | 1.65× faster |
| Column-major output: add | 16 × 8, int64, transposed | 366.0 | 221.5 | 1.65× faster |
| sqrt | 1,024 elements | 648.5 | 391.9 | 1.65× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,091.5 | 3,075.5 | 1.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,975.0 | 9,640.0 | 1.66× faster |
| trunc | 3 elements | 283.0 | 170.5 | 1.66× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 359.5 | 216.0 | 1.66× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 360.5 | 216.0 | 1.67× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 361.5 | 215.5 | 1.68× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 367.5 | 219.0 | 1.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 366.5 | 218.0 | 1.68× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 371.5 | 220.5 | 1.68× faster |
| floor divide | 3 elements | 295.8 | 175.4 | 1.69× faster |
| integer operator.add | 1,024 elements, int64 | 520.2 | 307.6 | 1.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 376.0 | 222.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,250.0 | 1.72× faster |
| abs | 1,024 elements | 457.2 | 265.8 | 1.72× faster |
| absolute | 1,024 elements | 457.9 | 265.9 | 1.72× faster |
| empty | 1,024 elements | 156.5 | 90.7 | 1.73× faster |
| fabs | 3 elements | 276.5 | 160.0 | 1.73× faster |
| frombuffer | 1,024 elements | 168.5 | 97.0 | 1.74× faster |
| Column-major output: less | 16 × 8, float64, transposed | 372.0 | 214.0 | 1.74× faster |
| integer subtract | 3 elements, int64 | 268.8 | 154.0 | 1.75× faster |
| frombuffer | 3 elements | 169.5 | 97.0 | 1.75× faster |
| left shift | 3 elements | 265.8 | 152.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 350.0 | 200.0 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,380.0 | 1,360.0 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 542.3 | 309.3 | 1.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 930.0 | 530.0 | 1.75× faster |
| Output reuse: minimum | 512 × 3, float64 | 930.0 | 530.0 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 544.7 | 309.7 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| sin out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| integer multiply | 3 elements, int64 | 271.3 | 153.7 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,260.0 | 1.77× faster |
| sqrt out | 512 elements | 495.0 | 280.0 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| array | 3 elements | 239.8 | 135.5 | 1.77× faster |
| fromiter | 3 elements | 411.5 | 231.5 | 1.78× faster |
| integer floor divide | 3 elements, int64 | 265.1 | 149.0 | 1.78× faster |
| floor divide | 1,024 elements | 7,553.8 | 4,243.5 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 2,007.2 | 1,125.6 | 1.78× faster |
| integer greater equal | 1,024 elements, int64 | 458.5 | 256.6 | 1.79× faster |
| logical not | 1,024 elements | 705.9 | 394.5 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| right shift | 3 elements | 266.4 | 148.7 | 1.79× faster |
| Output reuse: divmod | 8 × 3, float64 | 935.0 | 520.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| Array method: copy | 3 elements | 172.2 | 95.6 | 1.80× faster |
| integer not equal | 1,024 elements, int64 | 494.8 | 274.3 | 1.80× faster |
| integer pow | 3 elements, int64 | 266.0 | 147.1 | 1.81× faster |
| Output reuse: tan | 512 × 3, float64 | 4,630.0 | 2,560.0 | 1.81× faster |
| integer power | 3 elements, int64 | 265.8 | 146.8 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: expm1 | 8 × 3, float64 | 345.0 | 190.0 | 1.82× faster |
| integer equal | 1,024 elements, int64 | 465.6 | 256.4 | 1.82× faster |
| Output reuse: exp | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| integer less | 1,024 elements, int64 | 462.3 | 253.4 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,590.0 | 870.0 | 1.83× faster |
| size | 1,024 elements | 186.5 | 102.0 | 1.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: log2 | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| integer subtract | 1,024 elements, int64 | 499.7 | 272.2 | 1.84× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| integer less equal | 1,024 elements, int64 | 469.5 | 255.1 | 1.84× faster |
| Arguments: searchsorted right | 512 elements | 700.0 | 380.0 | 1.84× faster |
| Output reuse: arctan | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| size | 3 elements | 187.5 | 101.5 | 1.85× faster |
| integer greater | 1,024 elements, int64 | 469.9 | 253.3 | 1.86× faster |
| add | 1,024 elements | 518.5 | 279.3 | 1.86× faster |
| Output reuse: power | 512 × 3, float64 | 10,195.0 | 5,490.0 | 1.86× faster |
| Array method: prod | 1,024 elements | 1,732.0 | 932.0 | 1.86× faster |
| bitwise and | 3 elements | 263.9 | 141.9 | 1.86× faster |
| ndim | 3 elements | 178.0 | 95.5 | 1.86× faster |
| isscalar | 1,024 elements | 433.5 | 232.5 | 1.86× faster |
| copysign | 1,024 elements | 746.5 | 400.0 | 1.87× faster |
| bitwise or | 3 elements | 267.9 | 143.5 | 1.87× faster |
| ndim | 1,024 elements | 178.5 | 95.5 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,970.0 | 1.87× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| ones | 1,024 elements | 778.8 | 415.6 | 1.87× faster |
| bitwise xor | 3 elements | 267.1 | 142.0 | 1.88× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 466.0 | 247.5 | 1.88× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| bitwise xor | 1,024 elements | 500.3 | 265.2 | 1.89× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 466.0 | 247.0 | 1.89× faster |
| isnan | 1,024 elements | 451.0 | 239.0 | 1.89× faster |
| sinh | 3 elements | 292.5 | 155.0 | 1.89× faster |
| integer greater equal | 3 elements, int64 | 269.5 | 142.7 | 1.89× faster |
| multiply | 1,024 elements | 516.0 | 273.2 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 468.5 | 248.0 | 1.89× faster |
| divmod | 1,024 elements | 7,931.0 | 4,195.8 | 1.89× faster |
| deg2rad | 3 elements | 242.4 | 128.1 | 1.89× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,420.0 | 750.0 | 1.89× faster |
| radians | 3 elements | 242.5 | 128.0 | 1.89× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,460.0 | 770.0 | 1.90× faster |
| Arguments: fromiter count | 8 Python integers | 550.0 | 290.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 500.0 | 1.90× faster |
| Output reuse: sinh | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| integer greater | 3 elements, int64 | 266.6 | 139.9 | 1.91× faster |
| trunc | 1,024 elements | 477.5 | 250.5 | 1.91× faster |
| logical xor | 3 elements | 272.9 | 143.1 | 1.91× faster |
| bitwise and | 1,024 elements | 504.7 | 264.1 | 1.91× faster |
| bitwise or | 1,024 elements | 503.0 | 262.9 | 1.91× faster |
| subtract | 1,024 elements | 520.5 | 272.0 | 1.91× faster |
| square | 3 elements | 278.5 | 145.5 | 1.91× faster |
| 3D vector component-wise division | pre-existing rows | 284.3 | 148.5 | 1.91× faster |
| Array method: flatten | 3 elements | 183.2 | 95.6 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer less equal | 3 elements, int64 | 267.5 | 139.3 | 1.92× faster |
| integer less | 3 elements, int64 | 268.7 | 139.8 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| arcsinh | 3 elements | 303.0 | 157.5 | 1.92× faster |
| arctan | 3 elements | 292.5 | 152.0 | 1.92× faster |
| 2D vector component-wise division | pre-existing rows | 281.3 | 146.1 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| Output reuse: greater equal | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| Output reuse: degrees | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| isscalar | 3 elements | 439.0 | 227.0 | 1.93× faster |
| Output reuse: log | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 340.0 | 175.0 | 1.94× faster |
| operator.divmod | 3 elements | 598.8 | 308.0 | 1.94× faster |
| isinf | 1,024 elements | 458.0 | 235.5 | 1.94× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 576.0 | 295.5 | 1.95× faster |
| expm1 | 3 elements | 288.5 | 148.0 | 1.95× faster |
| Output reuse: equal | 512 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| integer mod | 3 elements, int64 | 272.2 | 139.4 | 1.95× faster |
| greater equal | 3 elements | 280.8 | 143.8 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,300.0 | 1.95× faster |
| equal | 3 elements | 276.5 | 141.5 | 1.95× faster |
| logical or | 3 elements | 278.1 | 142.1 | 1.96× faster |
| integer equal | 3 elements, int64 | 275.0 | 140.4 | 1.96× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| log1p | 3 elements | 296.0 | 151.0 | 1.96× faster |
| integer remainder | 3 elements, int64 | 273.4 | 139.4 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| integer not equal | 3 elements, int64 | 274.3 | 139.8 | 1.96× faster |
| integer operator.not equal | 1,024 elements, int64 | 505.5 | 257.5 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,600.0 | 1.96× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 876.5 | 445.5 | 1.97× faster |
| less equal | 3 elements | 275.8 | 140.1 | 1.97× faster |
| unique: return counts | 512 elements | 7,595.0 | 3,855.0 | 1.97× faster |
| full | 1,024 elements | 715.5 | 363.0 | 1.97× faster |
| exp | 3 elements | 283.0 | 143.5 | 1.97× faster |
| degrees | 3 elements | 241.8 | 122.4 | 1.98× faster |
| Output reuse: less | 512 × 3, float64 | 810.0 | 410.0 | 1.98× faster |
| Output reuse: less equal | 512 × 3, float64 | 810.0 | 410.0 | 1.98× faster |
| Output reuse: greater | 512 × 3, float64 | 810.0 | 410.0 | 1.98× faster |
| arcsin | 3 elements | 297.5 | 150.5 | 1.98× faster |
| rad2deg | 3 elements | 241.8 | 122.3 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 5,200.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 5,200.0 | 1.98× faster |
| less | 3 elements | 278.5 | 140.5 | 1.98× faster |
| not equal | 3 elements | 278.6 | 140.1 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 5,300.0 | 1.99× faster |
| integer divmod | 3 elements, int64 | 587.7 | 295.2 | 1.99× faster |
| greater | 3 elements | 281.5 | 141.3 | 1.99× faster |
| log | 3 elements | 279.0 | 140.0 | 1.99× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 456.0 | 228.5 | 2.00× faster |
| true divide | 1,024 elements | 510.5 | 255.3 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,500.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 150.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 150.0 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 510.0 | 2.00× faster |
| isfinite | 1,024 elements | 436.0 | 218.0 | 2.00× faster |
| arctan2 | 3 elements | 289.0 | 144.4 | 2.00× faster |
| integer operator.less | 1,024 elements, int64 | 477.7 | 238.4 | 2.00× faster |
| isnan | 3 elements | 280.5 | 139.5 | 2.01× faster |
| integer operator.equal | 1,024 elements, int64 | 479.4 | 238.3 | 2.01× faster |
| integer operator.subtract | 1,024 elements, int64 | 513.6 | 255.0 | 2.01× faster |
| integer operator.greater equal | 1,024 elements, int64 | 479.1 | 237.8 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,208.6 | 1,592.3 | 2.02× faster |
| integer operator.less equal | 1,024 elements, int64 | 481.4 | 238.4 | 2.02× faster |
| log2 | 3 elements | 287.5 | 142.0 | 2.02× faster |
| Output reuse: log1p | 8 × 3, float64 | 385.0 | 190.0 | 2.03× faster |
| integer multiply | 1,024 elements, int64 | 794.7 | 391.7 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,150.0 | 5,000.0 | 2.03× faster |
| square | 1,024 elements | 472.0 | 232.0 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,250.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 240.0 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 470.0 | 2.04× faster |
| logical and | 1,024 elements | 1,048.4 | 513.1 | 2.04× faster |
| integer operator.add | 3 elements, int64 | 283.6 | 138.3 | 2.05× faster |
| log10 | 3 elements | 303.0 | 147.5 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| divide | 1,024 elements | 527.1 | 256.1 | 2.06× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 447.0 | 217.0 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| Output reuse: floor divide | 8 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,816.0 | 5,244.0 | 2.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 620.0 | 2.06× faster |
| operator.xor | 1,024 elements | 510.0 | 246.9 | 2.07× faster |
| Array method: copy | 1,024 elements | 370.1 | 179.1 | 2.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,877.5 | 907.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| maximum | 1,024 elements | 521.2 | 251.0 | 2.08× faster |
| sqrt out | 8 elements | 270.0 | 130.0 | 2.08× faster |
| Array method: astype | 3 elements | 229.7 | 110.5 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,250.0 | 2.08× faster |
| rint | 3 elements | 272.5 | 131.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,000.0 | 480.0 | 2.08× faster |
| Output reuse: invert | 512 × 3, int64 | 500.0 | 240.0 | 2.08× faster |
| isfinite | 3 elements | 285.5 | 137.0 | 2.08× faster |
| fmin | 1,024 elements | 558.5 | 268.0 | 2.08× faster |
| operator.left shift | 3 elements | 281.2 | 134.9 | 2.08× faster |
| squeeze | 1 × 16 × 64 | 251.5 | 120.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 521.9 | 249.5 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,390.0 | 1,620.0 | 2.09× faster |
| logical and | 3 elements | 274.9 | 131.3 | 2.09× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 517.8 | 247.3 | 2.09× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 530.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| integer operator.greater | 1,024 elements, int64 | 499.4 | 238.1 | 2.10× faster |
| copysign | 3 elements | 297.0 | 141.5 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 5,500.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| right shift | 1,024 elements | 555.5 | 264.4 | 2.10× faster |
| hypot | 3 elements | 270.1 | 128.5 | 2.10× faster |
| minimum | 1,024 elements | 523.5 | 249.0 | 2.10× faster |
| isinf | 3 elements | 287.0 | 136.5 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,950.0 | 1,400.0 | 2.11× faster |
| integer operator.subtract | 3 elements, int64 | 285.2 | 135.3 | 2.11× faster |
| empty like | 1,024 elements | 253.0 | 120.0 | 2.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,550.0 | 2,630.0 | 2.11× faster |
| Output reuse: log10 | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,880.0 | 890.0 | 2.11× faster |
| signbit | 3 elements | 279.5 | 132.0 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| round.decimals | 3 elements | 1,539.0 | 726.0 | 2.12× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,040.0 | 490.0 | 2.12× faster |
| fmax | 1,024 elements | 562.5 | 265.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,000.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| signbit | 1,024 elements | 430.5 | 202.5 | 2.13× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,100.0 | 3,800.0 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,860.0 | 6,020.0 | 2.14× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,670.0 | 780.0 | 2.14× faster |
| operator.floordiv | 3 elements | 285.0 | 133.1 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 284.4 | 132.8 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,575.0 | 5,870.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| where(condition): 1d | 8 elements | 300.0 | 140.0 | 2.14× faster |
| fmin.different | 1,024 elements | 516.0 | 240.0 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 395.0 | 2.15× faster |
| left shift | 1,024 elements | 529.8 | 245.5 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,250.0 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,250.0 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,250.0 | 2.16× faster |
| integer minimum | 3 elements, int64 | 265.2 | 122.6 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: fmin | 512 × 3, float64 | 845.0 | 390.0 | 2.17× faster |
| Array method: flatten | 1,024 elements | 387.7 | 178.8 | 2.17× faster |
| full like | 1,024 elements | 876.5 | 404.0 | 2.17× faster |
| nanmax | 1,024 elements, finite/NaN | 1,971.5 | 907.5 | 2.17× faster |
| integer maximum | 3 elements, int64 | 265.7 | 122.0 | 2.18× faster |
| tan | 1,024 elements | 3,750.7 | 1,721.8 | 2.18× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| concatenate | 3 elements | 449.0 | 206.0 | 2.18× faster |
| Output reuse: exp | 512 × 3, float64 | 3,270.0 | 1,500.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: tan | 8 × 3, float64 | 350.0 | 160.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,050.0 | 2.19× faster |
| operator.right shift | 3 elements | 289.1 | 131.8 | 2.19× faster |
| integer operator.multiply | 1,024 elements, int64 | 817.4 | 372.5 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| integer operator.power | 3 elements, int64 | 283.3 | 128.8 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| Array method: min | 1,024 elements | 539.8 | 245.0 | 2.20× faster |
| expm1 | 1,024 elements | 3,028.5 | 1,373.0 | 2.21× faster |
| exp | 1,024 elements | 2,323.5 | 1,053.0 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,935.0 | 1,330.0 | 2.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,075.0 | 940.0 | 2.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Array method: max | 1,024 elements | 531.5 | 240.4 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| where(condition): 2d | 8 × 2 | 465.0 | 210.0 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,315.0 | 1,040.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: logical not | 8 × 3, float64 | 290.0 | 130.0 | 2.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,430.0 | 1,980.0 | 2.24× faster |
| result type | 1,024 elements | 151.9 | 67.7 | 2.24× faster |
| operator.right shift | 1,024 elements | 573.1 | 255.0 | 2.25× faster |
| result type | 3 elements | 152.0 | 67.6 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Output reuse: sqrt | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: rint | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: invert | 8 × 3, int64 | 270.0 | 120.0 | 2.25× faster |
| sin | 3 elements | 254.0 | 112.7 | 2.25× faster |
| integer operator.bitwise or | 3 elements, int64 | 286.7 | 127.0 | 2.26× faster |
| arccos | 3 elements | 252.9 | 112.0 | 2.26× faster |
| linspace: dtype=float64 | 512 samples | 3,550.0 | 1,570.0 | 2.26× faster |
| shape | 3 elements | 176.5 | 78.0 | 2.26× faster |
| shape | 1,024 elements | 177.0 | 78.0 | 2.27× faster |
| rint | 1,024 elements | 473.5 | 208.5 | 2.27× faster |
| fmin | 3 elements | 309.5 | 136.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,600.0 | 2,900.0 | 2.28× faster |
| invert | 3 elements | 244.7 | 107.5 | 2.28× faster |
| operator.xor | 3 elements | 285.5 | 125.3 | 2.28× faster |
| bitwise invert | 3 elements | 245.0 | 107.5 | 2.28× faster |
| cos | 3 elements | 247.7 | 108.6 | 2.28× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,250.0 | 2,300.0 | 2.28× faster |
| bitwise not | 3 elements | 245.5 | 107.5 | 2.28× faster |
| tan | 3 elements | 250.4 | 109.6 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 350.0 | 2.29× faster |
| arctan | 1,024 elements | 3,625.0 | 1,584.0 | 2.29× faster |
| fmax | 3 elements | 307.0 | 134.0 | 2.29× faster |
| integer operator.bitwise and | 3 elements, int64 | 288.7 | 126.0 | 2.29× faster |
| ones like | 1,024 elements | 1,020.5 | 444.5 | 2.30× faster |
| integer negative | 3 elements, int64 | 245.3 | 106.7 | 2.30× faster |
| around.decimals | 3 elements | 1,599.0 | 695.5 | 2.30× faster |
| minimum | 3 elements | 276.1 | 120.0 | 2.30× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,011.0 | 439.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,700.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,100.0 | 2.32× faster |
| transpose | 1 × 3 | 286.5 | 123.5 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,250.0 | 2.32× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| Output reuse: cos | 8 × 3, float64 | 325.0 | 140.0 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 286.8 | 123.5 | 2.32× faster |
| not equal | 1,024 elements | 622.2 | 267.8 | 2.32× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 668.0 | 287.5 | 2.32× faster |
| Output reuse: cos | 512 × 3, float64 | 4,230.0 | 1,820.0 | 2.32× faster |
| copy | 1,024 elements | 542.5 | 233.0 | 2.33× faster |
| bincount | 3 elements | 281.0 | 120.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,600.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: negative | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: isfinite | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 286.2 | 122.6 | 2.33× faster |
| transpose | 16 × 64 | 288.5 | 123.5 | 2.34× faster |
| cos | 1,024 elements | 2,880.8 | 1,231.7 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,450.0 | 2.34× faster |
| integer operator.less equal | 3 elements, int64 | 288.2 | 122.9 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 288.8 | 122.9 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| integer negative | 1,024 elements, int64 | 444.6 | 189.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,500.0 | 2.35× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 304.0 | 129.0 | 2.36× faster |
| maximum | 3 elements | 282.2 | 119.7 | 2.36× faster |
| copy | 3 elements | 356.5 | 151.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 6,600.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| integer operator.greater | 3 elements, int64 | 288.5 | 122.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| Arguments: interp period | 512 elements | 11,230.0 | 4,740.0 | 2.37× faster |
| operator.left shift | 1,024 elements | 559.0 | 235.9 | 2.37× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 685.0 | 288.5 | 2.37× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,221.0 | 1,777.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,050.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,450.0 | 6,500.0 | 2.38× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 690.0 | 290.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,350.0 | 2.38× faster |
| integer operator.less | 3 elements, int64 | 291.3 | 122.2 | 2.38× faster |
| integer abs | 3 elements, int64 | 247.3 | 103.6 | 2.39× faster |
| integer abs | 1,024 elements, int64 | 457.5 | 191.5 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,400.0 | 2.39× faster |
| integer absolute | 3 elements, int64 | 248.1 | 103.7 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,350.0 | 1,400.0 | 2.39× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 621.0 | 259.5 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 458.8 | 191.6 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,575.0 | 5,250.0 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,400.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,350.0 | 6,400.0 | 2.40× faster |
| around.decimals | 1,024 elements | 2,185.0 | 911.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 294.3 | 122.4 | 2.40× faster |
| floor | 1,024 elements | 449.4 | 186.9 | 2.40× faster |
| integer positive | 3 elements, int64 | 246.5 | 102.5 | 2.40× faster |
| operator.divmod | 1,024 elements | 1,961.2 | 814.5 | 2.41× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| sign | 3 elements | 250.6 | 103.9 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 120.0 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 290.0 | 120.0 | 2.42× faster |
| Output reuse: isnan | 8 × 3, float64 | 290.0 | 120.0 | 2.42× faster |
| Output reuse: isinf | 8 × 3, float64 | 290.0 | 120.0 | 2.42× faster |
| invert | 1,024 elements | 454.6 | 188.1 | 2.42× faster |
| bitwise not | 1,024 elements | 455.1 | 188.1 | 2.42× faster |
| positive | 3 elements | 246.6 | 101.9 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 950.0 | 2.42× faster |
| bitwise invert | 1,024 elements | 451.9 | 186.6 | 2.42× faster |
| integer positive | 1,024 elements, int64 | 446.8 | 184.4 | 2.42× faster |
| Output reuse: sin | 8 × 3, float64 | 340.0 | 140.0 | 2.43× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 280.0 | 2.43× faster |
| reshape | 1,024 elements | 476.5 | 196.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,700.0 | 4,400.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,150.0 | 2.43× faster |
| prod | 1,024 elements | 2,205.0 | 904.5 | 2.44× faster |
| frombuffer.offset | 1,024 elements | 336.5 | 138.0 | 2.44× faster |
| sqrt | 3 elements | 240.2 | 98.4 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,080.0 | 1,670.0 | 2.44× faster |
| arccos | 1,024 elements | 4,320.5 | 1,768.3 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Array method: all | 1,024 elements | 1,187.8 | 485.2 | 2.45× faster |
| equal | 1,024 elements | 617.6 | 252.1 | 2.45× faster |
| arcsin | 1,024 elements | 4,251.0 | 1,732.5 | 2.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| pow | 1,024 elements | 6,866.4 | 2,796.5 | 2.46× faster |
| power | 1,024 elements | 6,862.0 | 2,794.7 | 2.46× faster |
| less equal | 1,024 elements | 616.3 | 250.7 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,800.0 | 4,800.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,200.0 | 2.46× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| Output reuse: arccos | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| round.decimals | 1,024 elements | 2,201.5 | 891.0 | 2.47× faster |
| unravel index | 3 elements | 542.5 | 219.5 | 2.47× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,800.0 | 2.47× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,115.0 | 450.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,300.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,150.0 | 2.48× faster |
| ceil | 1,024 elements | 455.9 | 183.6 | 2.48× faster |
| greater | 1,024 elements | 622.7 | 250.7 | 2.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 2,500.0 | 2.48× faster |
| greater equal | 1,024 elements | 625.6 | 251.4 | 2.49× faster |
| less | 1,024 elements | 626.8 | 250.9 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 499.9 | 200.0 | 2.50× faster |
| integer divmod | 1,024 elements, int64 | 1,947.2 | 779.0 | 2.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| frombuffer.offset | 3 elements | 339.5 | 135.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 4,650.0 | 2.52× faster |
| linspace: retstep=True | 512 samples | 3,310.0 | 1,315.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,150.0 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 230.0 | 2.52× faster |
| negative | 3 elements | 248.7 | 98.4 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| count nonzero | 3 elements | 234.0 | 92.5 | 2.53× faster |
| 3D vector absolute value | pre-existing rows | 253.6 | 100.1 | 2.53× faster |
| abs | 3 elements | 253.3 | 99.9 | 2.54× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,200.0 | 2.54× faster |
| fmin.different | 3 elements | 274.5 | 108.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: trunc | 8 × 3, float64 | 280.0 | 110.0 | 2.55× faster |
| absolute | 3 elements | 254.5 | 99.9 | 2.55× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,370.0 | 930.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,450.0 | 4,100.0 | 2.55× faster |
| remainder | 1,024 elements | 7,555.3 | 2,960.8 | 2.55× faster |
| Output reuse: add | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 160.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,050.0 | 4,700.0 | 2.56× faster |
| where | 1,024 elements | 1,152.8 | 449.5 | 2.56× faster |
| mod | 1,024 elements | 7,571.8 | 2,950.1 | 2.57× faster |
| column stack | 1,024 elements | 2,371.5 | 923.5 | 2.57× faster |
| floor | 3 elements | 246.3 | 95.8 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| integer operator.negative | 1,024 elements, int64 | 461.6 | 178.8 | 2.58× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 120.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 850.0 | 2.59× faster |
| logical not | 3 elements | 248.0 | 95.7 | 2.59× faster |
| isclose | 1,024 elements | 11,172.5 | 4,311.0 | 2.59× faster |
| linspace: dtype=bool | 512 samples | 4,000.0 | 1,540.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 250.0 | 2.60× faster |
| Arguments: index range | 512 × 3, float64 | 17,210.0 | 6,610.0 | 2.60× faster |
| bool | scalar 3 | 201.5 | 77.0 | 2.62× faster |
| bool | scalar 1,024 | 201.5 | 77.0 | 2.62× faster |
| ceil | 3 elements | 248.1 | 94.7 | 2.62× faster |
| fliplr | 1,024 elements | 276.5 | 105.5 | 2.62× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 450.0 | 2.62× faster |
| integer operator.absolute | 1,024 elements, int64 | 477.2 | 181.8 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| atleast 1d | 1,024 elements | 233.0 | 88.5 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,850.0 | 4,500.0 | 2.63× faster |
| arange | 1,024 elements | 502.2 | 190.7 | 2.63× faster |
| concatenate | 1,024 elements | 1,004.5 | 380.5 | 2.64× faster |
| integer power | 1,024 elements, int64 | 1,332.9 | 504.6 | 2.64× faster |
| atleast 1d | 3 elements | 234.0 | 88.5 | 2.64× faster |
| fliplr | 3 elements | 279.0 | 105.5 | 2.64× faster |
| pow | 3 elements | 295.4 | 111.4 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 254.5 | 95.9 | 2.65× faster |
| add | 3 elements | 269.6 | 101.4 | 2.66× faster |
| power | 3 elements | 296.9 | 111.4 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: sin | 512 × 3, float64 | 4,590.0 | 1,720.0 | 2.67× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,483.5 | 10,298.5 | 2.67× faster |
| integer operator.positive | 1,024 elements, int64 | 469.8 | 175.8 | 2.67× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| normalize | 1,024 elements | 2,031.7 | 758.8 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| integer pow | 1,024 elements, int64 | 1,329.5 | 496.3 | 2.68× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 717.5 | 267.5 | 2.68× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Array method: min | 3 elements | 419.2 | 155.5 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 999.9 | 2.70× faster |
| atleast 2d | 3 elements | 407.0 | 150.5 | 2.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 5,450.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,200.0 | 2,660.0 | 2.71× faster |
| atleast 2d | 1,024 elements | 403.5 | 149.0 | 2.71× faster |
| Output reuse: remainder | 8 × 3, float64 | 650.0 | 240.0 | 2.71× faster |
| sinh | 1,024 elements | 4,955.5 | 1,826.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 350.0 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| integer operator.invert | 1,024 elements, int64 | 470.9 | 172.3 | 2.73× faster |
| Output reuse: copysign | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: vecdot | 8 × 3, float64 | 795.0 | 290.0 | 2.74× faster |
| integer operator.negative | 3 elements, int64 | 262.7 | 95.7 | 2.75× faster |
| diagonal | 32 × 32 | 490.5 | 178.5 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| in-place bitwise and | 3 elements | 550.0 | 200.0 | 2.75× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,700.0 | 2.75× faster |
| Output reuse: right shift | 512 × 3, int64 | 730.0 | 265.0 | 2.75× faster |
| integer floor divide | 1,024 elements, int64 | 1,443.6 | 523.5 | 2.76× faster |
| subtract | 3 elements | 267.8 | 97.1 | 2.76× faster |
| diagonal | 1 × 3 | 494.5 | 179.0 | 2.76× faster |
| divmod | 3 elements | 599.6 | 216.6 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,700.0 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 275.0 | 99.2 | 2.77× faster |
| Array method: max | 3 elements | 413.7 | 149.1 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 899.9 | 2.78× faster |
| reshape | 3 elements | 494.5 | 178.0 | 2.78× faster |
| integer operator.invert | 3 elements, int64 | 264.4 | 95.0 | 2.78× faster |
| linspace: dtype=int64 | 512 samples | 4,400.0 | 1,580.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 975.0 | 350.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 5,700.0 | 2.79× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,065.0 | 1,456.0 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,400.0 | 4,080.0 | 2.79× faster |
| squeeze | 1 × 3 | 260.0 | 93.0 | 2.80× faster |
| 3D vector unary plus | pre-existing rows | 259.1 | 92.6 | 2.80× faster |
| integer mod | 1,024 elements, int64 | 1,424.5 | 509.1 | 2.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 250.0 | 2.80× faster |
| integer operator.power | 1,024 elements, int64 | 1,345.7 | 479.7 | 2.81× faster |
| integer remainder | 1,024 elements, int64 | 1,431.0 | 510.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,000.0 | 5,700.0 | 2.81× faster |
| multiply | 3 elements | 274.6 | 97.7 | 2.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 745.0 | 265.0 | 2.81× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| operator.floordiv | 1,024 elements | 1,445.7 | 513.4 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,500.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 5,500.0 | 2.82× faster |
| nonzero | 3 elements | 417.5 | 148.0 | 2.82× faster |
| integer operator.absolute | 3 elements, int64 | 263.8 | 93.5 | 2.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,950.0 | 2.83× faster |
| array equiv | 3 elements | 1,137.5 | 402.0 | 2.83× faster |
| diag | 32 elements | 1,012.0 | 357.5 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,500.0 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,310.0 | 1,165.0 | 2.84× faster |
| 2D vector unary plus | pre-existing rows | 263.1 | 92.5 | 2.84× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 740.0 | 260.0 | 2.85× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,509.0 | 6,845.0 | 2.85× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,271.0 | 3,954.5 | 2.85× faster |
| arange | 3 elements | 305.1 | 106.9 | 2.85× faster |
| matmul | 1,024 elements | 931.4 | 326.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,440.3 | 504.0 | 2.86× faster |
| flip | 1,024 elements | 357.5 | 125.0 | 2.86× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 360.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,200.0 | 2.88× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,200.0 | 2.88× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 400.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| integer operator.positive | 3 elements, int64 | 265.4 | 92.3 | 2.88× faster |
| flip | 3 elements | 358.0 | 124.5 | 2.88× faster |
| sign | 1,024 elements | 971.0 | 337.3 | 2.88× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 750.0 | 260.0 | 2.88× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 750.0 | 260.0 | 2.88× faster |
| eye | 32 × 32 | 1,046.5 | 362.5 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: var | 512 × 3, float64 | 13,450.0 | 4,650.0 | 2.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 558.6 | 192.9 | 2.90× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,160.0 | 1,090.0 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 262.5 | 90.5 | 2.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 569.3 | 196.0 | 2.90× faster |
| unravel index | 1,024 elements | 2,058.0 | 708.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,300.0 | 5,600.0 | 2.91× faster |
| log2 | 1,024 elements | 3,141.0 | 1,079.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| where(condition): 2d | 512 × 2 | 4,270.0 | 1,460.0 | 2.92× faster |
| allclose | 1,024 elements | 12,377.5 | 4,223.5 | 2.93× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 564.5 | 192.5 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 800.0 | 2.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 564.1 | 191.5 | 2.95× faster |
| log | 1,024 elements | 3,175.0 | 1,077.5 | 2.95× faster |
| Array method: prod | 3 elements | 480.5 | 163.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,050.0 | 2.95× faster |
| Arguments: index range | 8 × 3, float64 | 1,300.0 | 440.0 | 2.95× faster |
| Array method: sum | 1,024 elements | 616.8 | 208.5 | 2.96× faster |
| array equal | 3 elements | 963.5 | 325.5 | 2.96× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,540.0 | 1,530.0 | 2.97× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 564.2 | 190.1 | 2.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 560.5 | 188.7 | 2.97× faster |
| log1p | 1,024 elements | 4,880.0 | 1,642.5 | 2.97× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,158.5 | 726.5 | 2.97× faster |
| eye | 2 × 2 | 754.0 | 253.5 | 2.97× faster |
| Output reuse: log | 512 × 3, float64 | 4,570.0 | 1,530.0 | 2.99× faster |
| intp | scalar 3 | 228.5 | 76.5 | 2.99× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,274.5 | 4,438.0 | 2.99× faster |
| intp | scalar 1,024 | 229.0 | 76.5 | 2.99× faster |
| sort | 3 elements, non-monotonic | 611.0 | 204.0 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,270.5 | 4,427.5 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 899.9 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 370.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 150.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,110.0 | 2,370.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 899.9 | 3.00× faster |
| Array method: any | 3 elements | 784.0 | 261.0 | 3.00× faster |
| array equiv | 1,024 elements | 1,551.0 | 515.5 | 3.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,250.0 | 4,400.0 | 3.01× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 592.7 | 196.6 | 3.01× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,630.0 | 540.0 | 3.02× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,145.0 | 2,032.5 | 3.02× faster |
| outer | 1,024 elements | 7,442.5 | 2,460.5 | 3.02× faster |
| 3D vector addition | indexed row, tuple as right operand | 591.9 | 195.5 | 3.03× faster |
| 3D vector negation | pre-existing rows | 268.2 | 88.4 | 3.03× faster |
| 2D vector negation | pre-existing rows | 265.6 | 87.5 | 3.04× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,570.0 | 4,470.0 | 3.04× faster |
| arctan2 | 1,024 elements | 8,700.9 | 2,865.7 | 3.04× faster |
| Arguments: reshape copy | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| 3D vector addition | indexed row, tuple as left operand | 581.2 | 191.0 | 3.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,100.0 | 4,300.0 | 3.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 586.4 | 192.3 | 3.05× faster |
| Arguments: var correction | 512 × 3, float64 | 13,740.0 | 4,500.0 | 3.05× faster |
| int64 | scalar 1,024 | 227.5 | 74.5 | 3.05× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,755.0 | 4,500.0 | 3.06× faster |
| clip | 1,024 elements | 1,986.7 | 649.9 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,330.0 | 435.0 | 3.06× faster |
| diag | 3 elements | 794.5 | 259.5 | 3.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 790.0 | 3.06× faster |
| linspace: endpoint=False | 512 samples | 3,095.0 | 1,010.0 | 3.06× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 559.3 | 182.5 | 3.06× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 576.9 | 188.0 | 3.07× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 589.3 | 192.0 | 3.07× faster |
| column stack | 3 elements | 1,329.5 | 433.0 | 3.07× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,630.0 | 530.0 | 3.08× faster |
| int64 | scalar 3 | 229.5 | 74.5 | 3.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 596.0 | 193.4 | 3.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 563.5 | 182.8 | 3.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,650.0 | 3.09× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 990.0 | 320.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| vstack | 3 elements | 1,402.5 | 453.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| logical or | 1,024 elements | 1,050.2 | 338.1 | 3.11× faster |
| linalg.norm | 1,024 elements | 1,274.2 | 409.9 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| vstack | 1,024 elements | 2,019.0 | 648.5 | 3.11× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,590.0 | 510.0 | 3.12× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 29,224.0 | 9,367.5 | 3.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,560.0 | 820.0 | 3.12× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,225.0 | 1,350.0 | 3.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,150.0 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,505.0 | 800.0 | 3.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,850.0 | 4,100.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| random.rand | 1,024 elements | 3,843.5 | 1,224.5 | 3.14× faster |
| Output reuse: std | 512 × 3, float64 | 14,095.0 | 4,490.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 4,100.0 | 3.15× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 190.0 | 3.16× faster |
| Array method: astype | 1,024 elements | 677.5 | 214.3 | 3.16× faster |
| logical xor | 1,024 elements | 954.5 | 301.8 | 3.16× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 950.0 | 300.0 | 3.17× faster |
| squared distance | 1,024 elements | 1,429.9 | 450.1 | 3.18× faster |
| Output reuse: round | 512 × 3, float64 | 890.0 | 280.0 | 3.18× faster |
| array equal | 1,024 elements | 1,383.0 | 434.5 | 3.18× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,600.0 | 3.19× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 410.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,789.5 | 558.5 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,150.0 | 3.21× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 594.5 | 184.4 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| Arguments: index tuple | 8 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| 3D vector addition | pre-existing rows | 286.8 | 88.7 | 3.23× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,490.0 | 770.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,150.0 | 1,900.0 | 3.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,220.0 | 2,230.0 | 3.24× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,300.0 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,980.0 | 610.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 650.0 | 200.0 | 3.25× faster |
| matmul | 3 elements | 508.4 | 156.2 | 3.25× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 135.0 | 3.26× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 135.0 | 3.26× faster |
| Output reuse: logical not | 512 × 3, float64 | 880.0 | 270.0 | 3.26× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,804.0 | 553.5 | 3.26× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,155.0 | 4,330.0 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,995.0 | 610.0 | 3.27× faster |
| trace | 32 × 32 | 780.5 | 238.5 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 900.0 | 3.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| linalg.det | 32 × 32 | 6,415.4 | 1,950.4 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,250.0 | 1,900.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,250.0 | 1,900.0 | 3.29× faster |
| 2D vector addition | existing row, tuple as right operand | 468.9 | 142.4 | 3.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,470.0 | 750.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| operator.matmul | 1,024 elements | 949.0 | 287.5 | 3.30× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,490.0 | 1,360.0 | 3.30× faster |
| 2D vector addition | pre-existing rows | 287.4 | 87.0 | 3.30× faster |
| diff | 1,024 elements | 1,620.0 | 490.0 | 3.31× faster |
| Arguments: std correction | 512 × 3, float64 | 14,285.0 | 4,320.0 | 3.31× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 130.0 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,650.0 | 800.0 | 3.31× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,345.0 | 4,330.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,950.0 | 3,900.0 | 3.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,950.0 | 3,900.0 | 3.32× faster |
| determinant | 32 × 32 | 6,433.3 | 1,936.5 | 3.32× faster |
| random.rand | 3 elements | 439.0 | 132.0 | 3.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 580.0 | 3.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,150.0 | 3,950.0 | 3.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 135.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 299.9 | 3.33× faster |
| Arguments: fromiter count | 512 Python integers | 7,350.0 | 2,200.0 | 3.34× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,200.0 | 3.34× faster |
| 3D vector component-wise multiplication | pre-existing rows | 285.3 | 85.3 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 4,000.0 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 4,000.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,350.0 | 1,000.0 | 3.35× faster |
| Arguments: searchsorted right | 8 elements | 670.0 | 200.0 | 3.35× faster |
| diff | 3 elements | 1,330.0 | 397.0 | 3.35× faster |
| 2D vector subtraction | existing row, tuple as right operand | 474.4 | 141.6 | 3.35× faster |
| repeat | 1,024 elements | 1,758.0 | 524.5 | 3.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 3,900.0 | 3.36× faster |
| 3D vector subtraction | pre-existing rows | 286.9 | 85.4 | 3.36× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.4 | 83.7 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,050.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 800.0 | 3.38× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 3,300.0 | 3.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 469.4 | 138.9 | 3.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,900.0 | 3.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 130.0 | 3.38× faster |
| 2D vector subtraction | existing row, tuple as left operand | 472.8 | 139.5 | 3.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,150.0 | 3.39× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 3,300.0 | 3.39× faster |
| cumprod | 1,024 elements | 4,342.5 | 1,279.4 | 3.39× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,400.0 | 6,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,770.0 | 520.0 | 3.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,150.0 | 3,850.0 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| random.uniform | 1,024 elements | 4,688.0 | 1,371.0 | 3.42× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 862.0 | 252.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D vector addition | existing row, tuple as left operand | 470.2 | 137.3 | 3.42× faster |
| count nonzero | 1,024 elements | 589.5 | 172.0 | 3.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 471.3 | 137.5 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 494.6 | 144.1 | 3.43× faster |
| trace | 1 × 3 | 769.5 | 224.0 | 3.44× faster |
| rollaxis | 16 × 64 | 532.5 | 155.0 | 3.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,900.0 | 3.44× faster |
| 2D vector subtraction | pre-existing rows | 288.0 | 83.8 | 3.44× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.9 | 132.4 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| fromiter | 1,024 elements | 14,153.0 | 4,105.0 | 3.45× faster |
| stack | 1,024 elements | 1,897.0 | 549.3 | 3.45× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 25,739.0 | 7,450.5 | 3.45× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,420.0 | 700.0 | 3.46× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 240.0 | 3.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,500.0 | 3,900.0 | 3.46× faster |
| Output reuse: hypot | 8 × 3, float64 | 485.0 | 140.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 2,000.0 | 3.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 486.9 | 140.0 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,850.0 | 3.49× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,325.0 | 380.0 | 3.49× faster |
| integer divide | 3 elements, int64 | 588.6 | 168.6 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,900.0 | 3.51× faster |
| rollaxis | 1 × 3 | 544.5 | 155.0 | 3.51× faster |
| 3D vector addition | existing row, tuple as right operand | 500.8 | 142.5 | 3.51× faster |
| Arguments: unique equal nan | 512 elements | 7,990.0 | 2,270.0 | 3.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,750.0 | 3.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 489.9 | 139.0 | 3.52× faster |
| vecdot | 3 elements | 483.0 | 137.0 | 3.53× faster |
| 3D vector addition | existing row, tuple as left operand | 488.9 | 138.2 | 3.54× faster |
| integer true divide | 3 elements, int64 | 593.5 | 167.6 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 5,420.0 | 1,530.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,000.0 | 3.55× faster |
| dot | 1,024 elements | 853.1 | 240.3 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| sin | 1,024 elements | 4,148.1 | 1,166.6 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 899.9 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,080.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,100.0 | 3.57× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 700.0 | 3.57× faster |
| Array protocol: iter | 3 int64 elements | 403.3 | 112.9 | 3.57× faster |
| 3D vector subtraction | existing row, tuple as left operand | 504.8 | 141.3 | 3.57× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,290.0 | 1,200.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| identity | 32 × 32 | 1,400.0 | 389.5 | 3.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 477.4 | 132.8 | 3.59× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,030.0 | 1,120.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 250.0 | 3.60× faster |
| moveaxis | 1 × 3 | 1,750.0 | 486.0 | 3.60× faster |
| moveaxis | 16 × 64 | 1,752.0 | 486.5 | 3.60× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 468.3 | 129.9 | 3.61× faster |
| inner | 1,024 elements | 996.5 | 276.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| Arguments: take clip | 8 × 3, float64 | 760.0 | 210.0 | 3.62× faster |
| broadcast arrays | 1,024 elements | 860.0 | 237.5 | 3.62× faster |
| broadcast arrays | 3 elements | 862.0 | 237.5 | 3.63× faster |
| Array protocol: iter | 1,024 int64 elements | 19,544.0 | 5,383.6 | 3.63× faster |
| positive | 1,024 elements | 671.3 | 184.9 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,100.0 | 1,400.0 | 3.64× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 140.0 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,000.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,000.0 | 3.65× faster |
| all | 1,024 elements | 1,619.9 | 443.3 | 3.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,052.5 | 5,485.3 | 3.66× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,082.0 | 1,660.5 | 3.66× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 3,000.0 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 660.0 | 180.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 899.9 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,500.0 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,500.0 | 3.68× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,379.3 | 374.4 | 3.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 950.0 | 3.68× faster |
| arcsinh | 1,024 elements | 6,738.0 | 1,826.5 | 3.69× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 486.4 | 131.8 | 3.69× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 496.6 | 134.4 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,000.0 | 3.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 520.0 | 140.0 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 930.0 | 250.0 | 3.72× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,860.0 | 2,650.0 | 3.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 501.7 | 134.4 | 3.73× faster |
| cross | 1,024 × 3 | 16,716.5 | 4,468.0 | 3.74× faster |
| interp.unordered | 1,024 elements | 41,620.5 | 11,123.5 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,020.0 | 1,065.0 | 3.77× faster |
| ravel multi index | 3 elements | 679.5 | 179.5 | 3.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,590.0 | 420.0 | 3.79× faster |
| ix  | 1,024 elements | 1,526.4 | 401.9 | 3.80× faster |
| argmax | 1,024 elements | 1,231.5 | 321.5 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,650.0 | 950.0 | 3.84× faster |
| squared length | 1,024 elements | 891.9 | 232.1 | 3.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,150.0 | 1,600.0 | 3.84× faster |
| distance | 1,024 elements | 1,885.6 | 489.6 | 3.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,800.0 | 2,800.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 430.0 | 3.86× faster |
| isneginf | 1,024 elements | 1,375.5 | 355.5 | 3.87× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 910.0 | 235.0 | 3.87× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,695.0 | 1,470.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 799.9 | 3.88× faster |
| meshgrid | two 32-element vectors | 7,217.5 | 1,859.5 | 3.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,490.0 | 1,670.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,686.0 | 433.5 | 3.89× faster |
| identity | 2 × 2 | 1,089.0 | 280.0 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: take clip | 512 × 3, float64 | 3,750.0 | 960.0 | 3.91× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 130.0 | 3.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 130.0 | 3.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,600.0 | 3.94× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 220.0 | 3.95× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 910.0 | 230.0 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| ix  | 3 elements | 1,523.0 | 382.7 | 3.98× faster |
| stack | 3 elements | 1,419.8 | 356.7 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,680.0 | 420.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| in-place mod | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 110.0 | 4.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 520.0 | 130.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 799.9 | 4.00× faster |
| Array protocol: repr | 1,024 int64 elements | 16,124.0 | 4,007.2 | 4.02× faster |
| unique: return index | 512 elements | 13,235.0 | 3,280.0 | 4.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| full | 3 elements | 554.0 | 136.0 | 4.07× faster |
| take | 3 elements | 631.5 | 155.0 | 4.07× faster |
| where | 3 elements | 525.4 | 128.7 | 4.08× faster |
| interp.unordered | 3 elements | 672.0 | 164.5 | 4.09× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 555.5 | 135.5 | 4.10× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,610.0 | 880.0 | 4.10× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,750.5 | 8,947.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| rad2deg | 1,024 elements | 1,234.2 | 300.1 | 4.11× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,360.0 | 330.0 | 4.12× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 410.0 | 4.12× faster |
| broadcast shapes | 1,024 elements | 866.0 | 210.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| full like | 3 elements | 697.5 | 168.5 | 4.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 215.0 | 4.14× faster |
| searchsorted | 3 elements | 619.0 | 149.5 | 4.14× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,230.5 | 14,531.0 | 4.14× faster |
| degrees | 1,024 elements | 1,246.5 | 300.6 | 4.15× faster |
| sin out | 512 elements | 2,780.0 | 670.0 | 4.15× faster |
| integer operator.true divide | 3 elements, int64 | 604.4 | 145.4 | 4.16× faster |
| vecdot | 1,024 elements | 916.0 | 220.0 | 4.16× faster |
| flatnonzero | 3 elements | 822.5 | 197.5 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,835.5 | 9,772.5 | 4.18× faster |
| around | 1,024 elements | 895.0 | 212.5 | 4.21× faster |
| repeat | 3 elements | 619.5 | 147.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,293.5 | 1,016.0 | 4.23× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,440.0 | 340.0 | 4.24× faster |
| broadcast shapes | 3 elements | 888.0 | 209.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| hypot | 1,024 elements | 3,070.0 | 721.4 | 4.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,985.0 | 465.0 | 4.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 530.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 210.0 | 4.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 800.0 | 4.31× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,200.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 750.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 600.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,390.0 | 550.0 | 4.35× faster |
| operator.matmul | 3 elements | 513.5 | 118.0 | 4.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,915.0 | 440.0 | 4.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,730.0 | 1,080.0 | 4.38× faster |
| log10 | 1,024 elements | 4,738.5 | 1,079.5 | 4.39× faster |
| interp | 3 elements | 682.5 | 155.0 | 4.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 430.0 | 4.42× faster |
| Array method: all | 3 elements | 693.3 | 156.6 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,705.0 | 1,060.0 | 4.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 380.0 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,450.0 | 1,000.0 | 4.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,280.0 | 510.0 | 4.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,340.0 | 6,995.0 | 4.48× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,880.0 | 1,530.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| ptp | 1,024 elements | 1,744.0 | 387.5 | 4.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,420.0 | 315.0 | 4.51× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 860.0 | 190.0 | 4.53× faster |
| broadcast to | 3 elements | 1,530.5 | 338.0 | 4.53× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,435.0 | 1,200.0 | 4.53× faster |
| integer true divide | 1,024 elements, int64 | 1,771.7 | 390.6 | 4.54× faster |
| integer divide | 1,024 elements, int64 | 1,779.6 | 391.2 | 4.55× faster |
| broadcast to | 1,024 elements | 1,540.0 | 338.5 | 4.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,912.0 | 9,587.0 | 4.58× faster |
| Array method: mean | 1,024 elements | 1,681.0 | 366.5 | 4.59× faster |
| Array method: sum | 3 elements | 415.2 | 90.2 | 4.60× faster |
| round | 1,024 elements | 855.3 | 185.7 | 4.61× faster |
| expand dims | 1,024 elements | 1,071.0 | 232.5 | 4.61× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,735.0 | 6,880.0 | 4.61× faster |
| argmax | 3 elements | 703.0 | 152.0 | 4.62× faster |
| expand dims | 3 elements | 1,080.5 | 233.5 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,995.0 | 6,030.0 | 4.64× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,580.0 | 340.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,580.0 | 1,190.0 | 4.69× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 51,889.0 | 11,052.0 | 4.69× faster |
| hstack | 1,024 elements | 1,535.7 | 325.7 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,370.0 | 500.0 | 4.74× faster |
| argmin | 3 elements | 702.0 | 148.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 950.0 | 200.0 | 4.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 800.0 | 4.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 950.0 | 200.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,706.5 | 775.0 | 4.78× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,080.0 | 640.0 | 4.81× faster |
| fabs | 1,024 elements | 1,573.0 | 326.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,263.6 | 260.6 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,789.8 | 368.1 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 800.0 | 4.88× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,810.0 | 5,880.0 | 4.90× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,480.0 | 710.0 | 4.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,530.0 | 720.0 | 4.90× faster |
| Array method: any | 1,024 elements | 1,285.0 | 261.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| Output reuse: stack | 512 × 3, float64 | 4,505.0 | 915.0 | 4.92× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,370.0 | 480.0 | 4.94× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,630.0 | 330.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,450.0 | 900.0 | 4.94× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,990.0 | 2,020.0 | 4.95× faster |
| 2D vector cross product | pre-existing rows | 347.6 | 70.2 | 4.95× faster |
| isposinf | 1,024 elements | 1,765.5 | 356.5 | 4.95× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,980.0 | 2,015.0 | 4.95× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,540.0 | 310.0 | 4.97× faster |
| split | 1,024 elements | 4,400.5 | 884.0 | 4.98× faster |
| around | 3 elements | 696.0 | 139.5 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,750.0 | 350.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 380.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,275.0 | 5,035.0 | 5.02× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,323.0 | 1,259.5 | 5.02× faster |
| array split | 1,024 elements | 4,039.0 | 803.0 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,390.0 | 5,030.0 | 5.05× faster |
| meshgrid | two 3-element vectors | 6,634.5 | 1,310.5 | 5.06× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,570.0 | 310.0 | 5.06× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,700.0 | 335.0 | 5.07× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,780.0 | 350.0 | 5.09× faster |
| amin | 1,024 elements | 1,009.1 | 198.1 | 5.09× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,790.0 | 940.0 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 450.0 | 5.11× faster |
| amax | 1,024 elements | 1,013.5 | 197.9 | 5.12× faster |
| split | 3 elements | 3,865.5 | 753.5 | 5.13× faster |
| array split | 3 elements | 3,425.0 | 667.5 | 5.13× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,900.0 | 370.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| argsort | 3 elements, non-monotonic | 805.5 | 156.5 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 600.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,875.0 | 5,000.0 | 5.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,710.0 | 330.0 | 5.18× faster |
| array | 1,024 elements | 21,006.5 | 4,049.4 | 5.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,940.0 | 4,990.0 | 5.20× faster |
| Output reuse: amax | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| sum | 1,024 elements | 1,148.3 | 220.2 | 5.21× faster |
| indices | 32 × 32 | 2,490.0 | 475.5 | 5.24× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,580.0 | 1,065.0 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,650.0 | 5.25× faster |
| inner | 3 elements | 559.0 | 106.5 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 120.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,710.0 | 5,060.0 | 5.28× faster |
| Output reuse: amin | 8 × 3, float64 | 1,320.0 | 250.0 | 5.28× faster |
| take | 1,024 elements | 2,492.0 | 471.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| nonzero | 1,024 elements | 3,018.5 | 567.0 | 5.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,920.0 | 5,040.0 | 5.34× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| flatnonzero | 1,024 elements | 3,403.0 | 630.5 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,140.0 | 5,020.0 | 5.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,010.0 | 555.0 | 5.42× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,550.0 | 470.0 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 110.0 | 5.45× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,330.0 | 5,010.0 | 5.46× faster |
| zeros like | 1,024 elements | 931.5 | 170.6 | 5.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,200.0 | 2,600.0 | 5.46× faster |
| interp | 1,024 elements | 4,838.5 | 880.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 600.0 | 5.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,580.0 | 830.0 | 5.52× faster |
| argwhere | 1,024 elements | 4,069.8 | 737.4 | 5.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,880.0 | 700.0 | 5.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,900.0 | 700.0 | 5.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,250.0 | 400.0 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,650.0 | 2,600.0 | 5.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,800.0 | 2,600.0 | 5.69× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 170.0 | 5.71× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 170.0 | 5.71× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 140.0 | 5.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| deg2rad | 1,024 elements | 1,239.9 | 214.1 | 5.79× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,505.0 | 605.0 | 5.79× faster |
| radians | 1,024 elements | 1,241.3 | 214.0 | 5.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,380.0 | 410.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 900.0 | 5.83× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 290.0 | 5.86× faster |
| 3D vector dot product | pre-existing rows | 421.9 | 71.8 | 5.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| dot | 3 elements | 422.3 | 71.6 | 5.90× faster |
| Array method: mean | 3 elements | 1,439.5 | 244.0 | 5.90× faster |
| argmin | 1,024 elements | 1,229.0 | 208.0 | 5.91× faster |
| round | 3 elements | 636.7 | 107.7 | 5.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,745.0 | 460.0 | 5.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 550.0 | 6.00× faster |
| in-place floor divide | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 899.9 | 6.00× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 100,295.0 | 16,689.0 | 6.01× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,410.0 | 400.0 | 6.03× faster |
| searchsorted | 1,024 elements | 9,663.0 | 1,585.5 | 6.09× faster |
| nansum | 1,024 elements, finite/NaN | 4,559.5 | 748.0 | 6.10× faster |
| 2D vector dot product | pre-existing rows | 429.2 | 70.3 | 6.11× faster |
| Output reuse: prod | 8 × 3, float64 | 1,160.0 | 190.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,243.5 | 200.0 | 6.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,740.0 | 440.0 | 6.23× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 130.0 | 6.23× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,319.5 | 211.0 | 6.25× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 140.0 | 6.29× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,565.0 | 3,430.0 | 6.29× faster |
| random.randint | 1,024 elements | 8,123.0 | 1,285.0 | 6.32× faster |
| bincount | 1,024 elements | 1,566.0 | 247.5 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| cumsum | 3 elements | 931.0 | 146.5 | 6.35× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 130.0 | 6.38× faster |
| Output reuse: sum | 8 × 3, float64 | 1,220.0 | 190.0 | 6.42× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,791.5 | 278.5 | 6.43× faster |
| Arguments: unique options | 512 elements | 21,155.0 | 3,280.0 | 6.45× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,803.0 | 277.5 | 6.50× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,170.0 | 180.0 | 6.50× faster |
| ones like | 3 elements | 856.0 | 130.5 | 6.56× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,120.0 | 170.0 | 6.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,190.0 | 180.0 | 6.61× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,590.0 | 240.0 | 6.62× faster |
| Output reuse: take | 8 × 3, float64 | 1,060.0 | 160.0 | 6.62× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,160.0 | 175.0 | 6.63× faster |
| diagflat | 32 elements | 2,753.5 | 414.0 | 6.65× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,215.0 | 1,220.0 | 6.73× faster |
| ones | 3 elements | 592.2 | 87.9 | 6.74× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 145.0 | 6.76× faster |
| outer | 3 elements | 1,217.0 | 179.5 | 6.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 500.0 | 6.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,020.0 | 150.0 | 6.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 700.0 | 6.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 700.0 | 6.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,682.5 | 1,991.5 | 6.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,470.0 | 1,230.0 | 6.89× faster |
| Arguments: interp period | 8 elements | 6,345.0 | 920.0 | 6.90× faster |
| any | 3 elements | 1,211.5 | 175.5 | 6.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,950.0 | 2,300.0 | 6.93× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,930.0 | 420.0 | 6.98× faster |
| mean | 1,024 elements | 1,918.5 | 275.0 | 6.98× faster |
| unique: return index | 8 elements | 2,935.0 | 420.0 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| prod | 3 elements | 936.0 | 133.5 | 7.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,250.0 | 600.0 | 7.08× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,280.0 | 180.0 | 7.11× faster |
| random.uniform | 3 elements | 1,208.5 | 169.5 | 7.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 600.0 | 7.17× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,010.0 | 140.0 | 7.21× faster |
| ptp | 3 elements | 1,509.0 | 209.0 | 7.22× faster |
| tile | 1,024 elements | 2,269.0 | 314.0 | 7.23× faster |
| hstack | 3 elements | 1,016.2 | 140.4 | 7.24× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,539.5 | 212.5 | 7.24× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,138.0 | 157.0 | 7.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| Output reuse: all | 8 × 3, float64 | 1,240.0 | 170.0 | 7.29× faster |
| clip | 3 elements | 1,241.9 | 169.5 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,852.5 | 252.0 | 7.35× faster |
| Output reuse: any | 8 × 3, float64 | 1,250.0 | 170.0 | 7.35× faster |
| squared length | 3 elements | 458.6 | 62.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,090.0 | 415.0 | 7.45× faster |
| 3D vector squared length | pre-existing rows | 463.1 | 62.0 | 7.47× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 303,364.5 | 40,481.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,680.0 | 1,690.0 | 7.50× faster |
| isneginf | 3 elements | 958.5 | 127.0 | 7.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,950.0 | 1,715.0 | 7.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 500.0 | 7.60× faster |
| zeros like | 3 elements | 746.4 | 97.9 | 7.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,590.0 | 1,650.0 | 7.63× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 360.0 | 7.64× faster |
| interp.periodic | 3 elements | 6,082.0 | 795.5 | 7.65× faster |
| Output reuse: isneginf | 8 × 3, float64 | 920.0 | 120.0 | 7.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 500.0 | 7.70× faster |
| 2D vector squared length | pre-existing rows | 465.3 | 60.4 | 7.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,390.0 | 310.0 | 7.71× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,780.0 | 360.0 | 7.72× faster |
| cumprod | 3 elements | 864.8 | 111.7 | 7.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,170.0 | 150.0 | 7.80× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,600.0 | 7.81× faster |
| diagflat | 3 elements | 2,489.5 | 318.0 | 7.83× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,362.5 | 173.5 | 7.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,100.0 | 140.0 | 7.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| var | 1,024 elements | 5,782.0 | 733.0 | 7.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| std | 1,024 elements | 6,137.5 | 766.5 | 8.01× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,359.5 | 169.0 | 8.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,500.0 | 1,550.0 | 8.06× faster |
| amin | 3 elements | 893.1 | 110.2 | 8.10× faster |
| linspace: dtype=int64 | 8 samples | 3,490.0 | 430.0 | 8.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,689.5 | 1,306.5 | 8.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| amax | 3 elements | 898.8 | 108.2 | 8.31× faster |
| indices | 2 × 2 | 1,670.5 | 200.5 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| linspace: dtype=float64 | 8 samples | 3,030.0 | 360.0 | 8.42× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,395.0 | 283.0 | 8.46× faster |
| Output reuse: take | 512 × 3, float64 | 3,510.0 | 410.0 | 8.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.0 | 799.9 | 8.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,400.0 | 160.0 | 8.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,810.0 | 1,540.0 | 8.97× faster |
| linspace: dtype=bool | 8 samples | 3,240.0 | 360.0 | 9.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,160.0 | 240.0 | 9.00× faster |
| isposinf | 3 elements | 1,156.0 | 128.0 | 9.03× faster |
| sum | 3 elements | 926.3 | 102.4 | 9.05× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,810.0 | 200.0 | 9.05× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,630.5 | 178.0 | 9.16× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,439.5 | 157.0 | 9.17× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 140.0 | 9.21× faster |
| Output reuse: any | 512 × 3, float64 | 4,370.0 | 470.0 | 9.30× faster |
| roll | 1,024 elements | 4,059.5 | 433.5 | 9.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,525.0 | 370.0 | 9.53× faster |
| linspace | 1,024 elements | 3,394.6 | 356.0 | 9.54× faster |
| any | 1,024 elements | 1,682.0 | 175.5 | 9.58× faster |
| linspace: retstep=True | 8 samples | 2,830.0 | 295.0 | 9.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 500.0 | 9.60× faster |
| squared distance | 3 elements | 727.2 | 75.5 | 9.63× faster |
| linspace: endpoint=False | 8 samples | 2,610.0 | 270.0 | 9.67× faster |
| 3D vector squared distance | pre-existing rows | 732.6 | 75.3 | 9.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 500.0 | 9.80× faster |
| all | 3 elements | 1,106.3 | 112.8 | 9.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| Output reuse: all | 512 × 3, float64 | 4,660.0 | 470.0 | 9.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,950.0 | 700.0 | 9.93× faster |
| 3D vector distance | pre-existing rows | 1,169.2 | 115.0 | 10.17× faster |
| 2D vector squared distance | pre-existing rows | 734.8 | 72.2 | 10.18× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,790.5 | 174.5 | 10.26× faster |
| distance | 3 elements | 1,180.6 | 114.9 | 10.28× faster |
| 2D vector distance | pre-existing rows | 1,174.7 | 113.9 | 10.31× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,140.0 | 110.0 | 10.36× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,870.0 | 180.0 | 10.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| random.randint | 3 elements | 2,511.0 | 240.0 | 10.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,420.0 | 230.0 | 10.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,425.0 | 230.0 | 10.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 700.0 | 10.57× faster |
| mean | 3 elements | 1,685.5 | 158.5 | 10.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 3D vector length (norm) | pre-existing rows | 844.3 | 78.2 | 10.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 250.0 | 10.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 300.0 | 10.83× faster |
| determinant | 3 × 3 | 1,481.0 | 136.6 | 10.84× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,845.0 | 170.0 | 10.85× faster |
| linalg.norm | 3 elements | 846.2 | 77.7 | 10.89× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 175.0 | 10.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 200.0 | 11.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,365.0 | 760.0 | 11.01× faster |
| 2D vector length (norm) | pre-existing rows | 842.1 | 76.5 | 11.01× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,119.0 | 464.0 | 11.03× faster |
| linalg.det | 3 × 3 | 1,528.5 | 136.5 | 11.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 300.0 | 11.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 599.9 | 11.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 200.0 | 11.80× faster |
| tile | 3 elements | 1,768.5 | 147.5 | 11.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 200.0 | 12.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,420.0 | 1,110.0 | 12.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 300.0 | 12.33× faster |
| Output reuse: var | 8 × 3, float64 | 5,595.0 | 450.0 | 12.43× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,780.0 | 2,140.0 | 12.51× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,905.0 | 2,130.0 | 12.63× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,851.0 | 224.0 | 12.73× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,310.0 | 2,105.0 | 12.97× faster |
| argwhere | 3 elements | 1,423.3 | 109.0 | 13.06× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,250.0 | 171.5 | 13.12× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,205.0 | 930.0 | 13.12× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,365.0 | 2,080.0 | 13.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.0 | 130.0 | 13.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 200.0 | 13.50× faster |
| unique: return counts | 8 elements | 5,140.0 | 380.0 | 13.53× faster |
| roll | 3 elements | 3,707.5 | 271.0 | 13.68× faster |
| Output reuse: std | 8 × 3, float64 | 5,885.0 | 430.0 | 13.69× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 200.0 | 13.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 200.0 | 14.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.0 | 500.0 | 14.10× faster |
| nanmax | 3 elements, finite/NaN | 1,738.5 | 122.5 | 14.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 400.0 | 14.25× faster |
| nanmin | 3 elements, finite/NaN | 1,746.0 | 122.5 | 14.25× faster |
| normalize | 3 elements | 1,318.4 | 92.2 | 14.30× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,730.0 | 610.0 | 14.31× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 25,045.0 | 1,748.5 | 14.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 500.0 | 14.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 500.0 | 14.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,900.0 | 400.0 | 14.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 500.0 | 14.80× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,217.0 | 3,722.0 | 14.84× faster |
| 3D vector normalization | pre-existing rows | 1,375.3 | 92.3 | 14.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,090.0 | 140.0 | 14.93× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,850.0 | 1,990.0 | 15.00× faster |
| 2D vector normalization | pre-existing rows | 1,364.2 | 90.0 | 15.16× faster |
| linspace | 3 elements | 2,662.4 | 175.1 | 15.21× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,670.0 | 500.0 | 15.34× faster |
| random.seed | seed value | 1,432.0 | 93.0 | 15.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,020.0 | 1,610.0 | 15.54× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,400.0 | 1,950.0 | 15.59× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,225.0 | 1,610.0 | 15.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| Arguments: unique equal nan | 8 elements | 4,915.0 | 310.0 | 15.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,545.0 | 470.0 | 16.05× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,595.0 | 160.0 | 16.22× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,500.0 | 400.0 | 16.25× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,585.0 | 1,570.0 | 16.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,775.0 | 1,580.0 | 16.31× faster |
| Array protocol: contains | 3 int64 elements | 998.9 | 59.9 | 16.68× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,520.0 | 2,010.0 | 16.68× faster |
| Arguments: unique options | 8 elements | 8,705.0 | 520.0 | 16.74× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,750.0 | 400.0 | 16.88× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,820.0 | 340.0 | 17.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,790.0 | 1,950.0 | 17.33× faster |
| Arguments: var correction | 8 × 3, float64 | 5,660.0 | 325.0 | 17.42× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,922.5 | 222.0 | 17.67× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,878.5 | 211.5 | 18.34× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,675.0 | 300.0 | 18.92× faster |
| nansum | 3 elements, finite/NaN | 2,422.0 | 124.0 | 19.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,000.0 | 300.0 | 20.00× faster |
| Arguments: std correction | 8 × 3, float64 | 6,010.0 | 300.0 | 20.03× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,135.0 | 300.0 | 20.45× faster |
| unique | 3 elements | 4,100.0 | 194.0 | 21.13× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,140.0 | 830.0 | 21.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,990.0 | 650.0 | 27.68× faster |
| unique | 1,024 elements | 12,951.5 | 440.5 | 29.40× faster |
| isclose | 3 elements | 8,568.0 | 272.5 | 31.44× faster |
| std | 3 elements | 5,271.0 | 158.5 | 33.26× faster |
| unique: axis=0, return index | 8 × 2 | 14,635.0 | 410.0 | 35.70× faster |
| unique: axis=0, return counts | 512 × 2 | 137,665.0 | 3,830.0 | 35.94× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,465.0 | 5,310.0 | 36.06× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,080.0 | 550.0 | 38.33× faster |
| var | 3 elements | 4,923.5 | 126.5 | 38.92× faster |
| unique: axis=0, return counts | 8 × 2 | 16,830.0 | 410.0 | 41.05× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,660.0 | 3,800.0 | 41.23× faster |
| unique: axis=0, return index | 512 × 2 | 148,295.0 | 3,485.0 | 42.55× faster |
| allclose | 3 elements | 9,498.5 | 180.0 | 52.77× faster |
| 3D vector cross product | pre-existing rows | 10,155.0 | 97.5 | 104.15× faster |
| cross | 3 elements | 10,195.0 | 97.3 | 104.78× faster |
| Array protocol: repr | 3 int64 elements | 11,557.0 | 88.0 | 131.33× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 35,846.5 | 207.5 | 172.75× faster |
| coplanar | 4 points | 12,663.5 | 65.5 | 193.34× faster |
| coplanar | 1,024 points | 803,938.5 | 987.5 | 814.11× faster |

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
