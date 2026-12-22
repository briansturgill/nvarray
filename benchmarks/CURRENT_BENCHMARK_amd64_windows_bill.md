# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-21 23:32 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**5813 benchmark measurements** · **2905 NumPy comparisons**

nvarray faster than NumPy: **2889/2905**
Output reuse at or above 2.0× NumPy: **742/854**
Median nvarray vs NumPy: **3.74× faster** · Average nvarray vs NumPy: **5.72× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 15,519.8 | 207,930.5 | 13.40× slower |
| mean: empty rows **NumPy wins** | 576 elements | 8,917.3 | 12,555.0 | 1.41× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 15,273.8 | 20,679.7 | 1.35× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 20,851.2 | 22,409.0 | 1.07× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 75,197.5 | 79,892.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 81.0 | 85.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 87.5 | 1.05× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,392.2 | 1,465.6 | 1.05× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 512 elements | 2,617.5 | 2,734.5 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 22,456.6 | 23,438.3 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,402.7 | 1,451.6 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 84.3 | 87.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 81.8 | 84.3 | 1.03× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,493.5 | 14,830.0 | 1.02× slower |
| arange: integer step **NumPy wins** | 10,000 elements | 3,822.0 | 3,870.8 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.9 | 53.0 | 1.00× slower |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 14,674.5 | 14,638.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 52.7 | 52.4 | 1.01× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 12,211.5 | 12,134.5 | 1.01× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 12,115.5 | 12,009.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 249.2 | 245.0 | 1.02× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 11,800.0 | 11,533.5 | 1.02× faster |
| Array method: tobytes | 3 elements | 95.8 | 93.1 | 1.03× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,436.5 | 11,083.0 | 1.03× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,840.5 | 5,619.8 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 19,161.8 | 18,402.0 | 1.04× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 12,464.0 | 11,961.0 | 1.04× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 28,012.8 | 26,880.7 | 1.04× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,996.8 | 7,642.5 | 1.05× faster |
| Array method: tolist | 3 elements | 130.1 | 124.1 | 1.05× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 7,938.7 | 7,505.0 | 1.06× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 26,123.7 | 24,671.5 | 1.06× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,470.5 | 9,802.5 | 1.07× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,031.5 | 11,236.0 | 1.07× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 9,528.0 | 8,894.2 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,473.8 | 6,953.2 | 1.07× faster |
| log1p | 1,024 elements | 7,472.0 | 6,926.0 | 1.08× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 10,103.8 | 9,353.7 | 1.08× faster |
| arcsinh | 1,024 elements | 17,986.0 | 16,473.0 | 1.09× faster |
| log2 | 1,024 elements | 8,826.5 | 8,054.5 | 1.10× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 42,575.6 | 38,428.6 | 1.11× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 742.0 | 669.0 | 1.11× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,683.8 | 8,707.5 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,655.3 | 5,959.5 | 1.12× faster |
| sinh | 1,024 elements | 8,486.7 | 7,592.0 | 1.12× faster |
| log10 | 1,024 elements | 5,872.3 | 5,243.7 | 1.12× faster |
| expm1 | 1,024 elements | 6,255.5 | 5,570.0 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 131.8 | 117.0 | 1.13× faster |
| arcsin | 1,024 elements | 6,719.3 | 5,935.5 | 1.13× faster |
| exp | 1,024 elements | 5,371.5 | 4,716.5 | 1.14× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,806.0 | 1,583.8 | 1.14× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,046.0 | 12,285.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 339.6 | 296.7 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,481.0 | 79,923.8 | 1.14× faster |
| arange: integer step float dtype | 10,000 elements | 5,298.2 | 4,612.5 | 1.15× faster |
| log | 1,024 elements | 5,623.3 | 4,893.0 | 1.15× faster |
| sin out **Below 2.0×** | 512 elements | 2,820.0 | 2,430.0 | 1.16× faster |
| arange: float dtype | 10,000 elements | 5,144.5 | 4,418.7 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 21,259.7 | 18,159.2 | 1.17× faster |
| Array method: tolist | 1,024 elements | 16,659.0 | 14,229.0 | 1.17× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,108.0 | 6,880.3 | 1.18× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,794.2 | 1,522.5 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,621.5 | 59,051.2 | 1.18× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,562.5 | 3,021.0 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.0 | 116.5 | 1.18× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 723.2 | 609.2 | 1.19× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 82,930.0 | 69,596.7 | 1.19× faster |
| arange: descending float | 10,000 elements | 5,314.0 | 4,450.3 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,110.8 | 46,895.7 | 1.20× faster |
| arange: float stop | 10,000 elements | 5,244.8 | 4,375.2 | 1.20× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,814.7 | 1,513.2 | 1.20× faster |
| arange: fractional step | 10,000 elements | 5,375.5 | 4,481.5 | 1.20× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 30,450.8 | 25,260.0 | 1.21× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,717.9 | 3,048.1 | 1.22× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,722.5 | 2,231.0 | 1.22× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 23,457.5 | 19,144.0 | 1.23× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,882.5 | 3,959.2 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 207.5 | 168.3 | 1.23× faster |
| arctan | 1,024 elements | 5,903.8 | 4,780.0 | 1.24× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,903.7 | 1,536.3 | 1.24× faster |
| Array method: reshape | 1,024 elements | 219.9 | 174.4 | 1.26× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 949.9 | 1.26× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 949.9 | 749.9 | 1.27× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,924.8 | 1,516.0 | 1.27× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,910.0 | 1,500.0 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 970,052.5 | 751,061.3 | 1.29× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,153.0 | 10,144.5 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,692.1 | 2,076.1 | 1.30× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 751.5 | 579.0 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,626.7 | 1,251.0 | 1.30× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 851,277.0 | 651,319.0 | 1.31× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 172.0 | 130.7 | 1.32× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,799.8 | 2,125.7 | 1.32× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,110.0 | 2,358.5 | 1.32× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,918.2 | 7,517.6 | 1.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| in-place floor divide | 1,024 elements | 2,000.0 | 1,499.9 | 1.33× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 740.2 | 555.0 | 1.33× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,875.0 | 10,341.8 | 1.34× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 119,860.2 | 89,228.5 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 146.0 | 108.5 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 886,253.3 | 657,290.2 | 1.35× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 118,922.8 | 88,015.5 | 1.35× faster |
| Array method: transpose | 3 elements | 283.0 | 209.2 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,256.0 | 3,872.7 | 1.36× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 3,410.5 | 2,502.5 | 1.36× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 845.8 | 620.3 | 1.36× faster |
| Array method: transpose | 1,024 elements | 289.0 | 211.5 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,547.2 | 2,576.3 | 1.38× faster |
| power | 3 elements | 480.5 | 348.7 | 1.38× faster |
| pow | 3 elements | 477.9 | 344.9 | 1.39× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,782.0 | 11,354.3 | 1.39× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 894,346.5 | 638,290.5 | 1.40× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,328.8 | 23,052.0 | 1.40× faster |
| arange: integer step float dtype | 576 elements | 718.5 | 510.2 | 1.41× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 811.0 | 573.5 | 1.41× faster |
| Array method: reshape | 3 elements | 219.4 | 155.1 | 1.42× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 120.0 | 1.42× faster |
| float64 | scalar 1,024 | 134.2 | 94.5 | 1.42× faster |
| logical and: int64 / float scalar first | 10,000 elements | 15,490.5 | 10,902.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 135.2 | 94.5 | 1.43× faster |
| negative | 1,024 elements | 722.8 | 502.5 | 1.44× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 514.5 | 357.2 | 1.44× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,554.7 | 22,591.3 | 1.44× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,524.3 | 10,730.5 | 1.45× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,373.5 | 11,211.5 | 1.46× faster |
| trunc | 1,024 elements | 799.2 | 546.3 | 1.46× faster |
| logical and: int64 / float scalar | 10,000 elements | 15,703.7 | 10,709.8 | 1.47× faster |
| arange: integer step | 576 elements | 695.3 | 471.8 | 1.47× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 26,858.9 | 18,197.2 | 1.48× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 189,058.2 | 124,959.0 | 1.51× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 16,189.0 | 10,695.0 | 1.51× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 15,955.5 | 10,531.3 | 1.52× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 544.5 | 358.7 | 1.52× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 26,635.8 | 17,546.6 | 1.52× faster |
| sqrt | 1,024 elements | 1,184.8 | 779.6 | 1.52× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 30,617.4 | 20,086.9 | 1.52× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,540.0 | 14,090.6 | 1.53× faster |
| add | 3 elements | 442.3 | 288.8 | 1.53× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,570.7 | 2,327.2 | 1.53× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 488.8 | 315.7 | 1.55× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 498.5 | 322.0 | 1.55× faster |
| floor | 1,024 elements | 753.1 | 484.7 | 1.55× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 592.8 | 379.7 | 1.56× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,643.5 | 10,002.8 | 1.56× faster |
| ceil | 1,024 elements | 753.7 | 480.6 | 1.57× faster |
| minimum | 512 × 1, float64 | 755.8 | 481.2 | 1.57× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 20,691.3 | 13,175.6 | 1.57× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,106.2 | 3,867.6 | 1.58× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,815.8 | 16,951.5 | 1.58× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,574.2 | 9,830.5 | 1.58× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 566.7 | 357.2 | 1.59× faster |
| sqrt out **Below 2.0×** | 512 elements | 770.0 | 485.0 | 1.59× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 536.0 | 337.2 | 1.59× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 551.5 | 345.5 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,946.2 | 1,207.0 | 1.61× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 623.3 | 383.8 | 1.62× faster |
| Array method: ravel | 3 elements | 145.3 | 89.3 | 1.63× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 485,230.0 | 297,939.8 | 1.63× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 627.5 | 381.5 | 1.64× faster |
| Array method: ravel | 1,024 elements | 146.5 | 89.0 | 1.64× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 5,906.6 | 3,572.9 | 1.65× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,011.0 | 2,425.5 | 1.65× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 30,970.2 | 18,726.5 | 1.65× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,212.0 | 729.3 | 1.66× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 460.5 | 276.0 | 1.67× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,570.5 | 2,125.8 | 1.68× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,403.8 | 834.0 | 1.68× faster |
| iterable | 1,024 elements | 137.2 | 81.5 | 1.68× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 465.8 | 275.0 | 1.69× faster |
| iterable | 3 elements | 138.3 | 81.5 | 1.70× faster |
| nvarray | 3 elements | 191.3 | 112.7 | 1.70× faster |
| maximum | 1,024 elements | 823.6 | 482.3 | 1.71× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 519.7 | 303.5 | 1.71× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,196.3 | 5,946.5 | 1.71× faster |
| 3D vector addition | pre-existing rows | 462.9 | 269.9 | 1.72× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,899.9 | 1,100.0 | 1.73× faster |
| arange: fractional step | 576 elements | 813.0 | 469.8 | 1.73× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,967.0 | 2,288.5 | 1.73× faster |
| arange: bool | 1 elements | 289.5 | 167.0 | 1.73× faster |
| 2D vector addition | pre-existing rows | 461.6 | 266.2 | 1.73× faster |
| true divide | 1,024 elements | 1,153.6 | 661.9 | 1.74× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 436,362.5 | 250,176.3 | 1.74× faster |
| multiply | 3 elements | 442.5 | 253.3 | 1.75× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 443,485.5 | 252,674.7 | 1.76× faster |
| subtract | 1,024 elements | 884.4 | 502.2 | 1.76× faster |
| minimum | 1,024 elements | 846.5 | 480.2 | 1.76× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,755.3 | 2,120.6 | 1.77× faster |
| arange: descending float | 576 elements | 832.5 | 469.5 | 1.77× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 396,260.0 | 223,472.0 | 1.77× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| linalg.norm | 1,024 elements | 1,482.6 | 832.2 | 1.78× faster |
| arange: bool | 2 elements | 298.5 | 167.5 | 1.78× faster |
| remainder | 1,024 elements | 15,388.0 | 8,626.9 | 1.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 466.1 | 261.0 | 1.79× faster |
| divide | 1,024 elements | 1,027.7 | 574.5 | 1.79× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,813.3 | 7,163.0 | 1.79× faster |
| integer abs | 1,024 elements, int64 | 1,054.0 | 588.7 | 1.79× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 439,399.5 | 245,398.3 | 1.79× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 41,860.6 | 23,343.6 | 1.79× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,767.3 | 2,100.8 | 1.79× faster |
| integer absolute | 1,024 elements, int64 | 1,058.3 | 588.7 | 1.80× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 41,351.2 | 22,997.6 | 1.80× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,396.3 | 1,887.0 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 2,592.7 | 1,436.2 | 1.81× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 597.0 | 329.7 | 1.81× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 556.7 | 307.0 | 1.81× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 22,564.3 | 12,439.7 | 1.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 463.7 | 255.5 | 1.81× faster |
| isfinite | 1,024 elements | 755.5 | 416.3 | 1.82× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 18,538.5 | 10,209.8 | 1.82× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 501.5 | 275.2 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,623.6 | 1,439.1 | 1.82× faster |
| fmin | 1,024 elements | 973.5 | 533.3 | 1.83× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 565.0 | 309.3 | 1.83× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 582.8 | 318.8 | 1.83× faster |
| fmax | 1,024 elements | 1,019.8 | 556.7 | 1.83× faster |
| logical and | 1,024 elements | 1,588.7 | 864.0 | 1.84× faster |
| empty | 3 elements | 183.6 | 99.3 | 1.85× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 8,821.7 | 4,758.2 | 1.85× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 541.5 | 292.0 | 1.85× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,289.7 | 4,467.5 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,399.9 | 1.86× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,086.3 | 584.3 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 493.2 | 264.2 | 1.87× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,101.3 | 8,085.1 | 1.87× faster |
| mod | 1,024 elements | 15,031.0 | 8,043.2 | 1.87× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,644.3 | 4,088.0 | 1.87× faster |
| integer mod | 1,024 elements, int64 | 7,961.7 | 4,257.0 | 1.87× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 438,077.0 | 234,116.5 | 1.87× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 735.5 | 393.0 | 1.87× faster |
| integer remainder | 1,024 elements, int64 | 7,852.3 | 4,190.6 | 1.87× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 176,233.0 | 93,816.3 | 1.88× faster |
| abs | 1,024 elements | 745.7 | 396.9 | 1.88× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,044.7 | 2,152.1 | 1.88× faster |
| subtract | 3 elements | 503.0 | 267.5 | 1.88× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 651.0 | 346.3 | 1.88× faster |
| interp.periodic | 1,024 elements | 52,001.0 | 27,646.8 | 1.88× faster |
| absolute | 1,024 elements | 743.2 | 395.0 | 1.88× faster |
| floor divide | 3 elements | 483.5 | 256.7 | 1.88× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,444.9 | 6,603.6 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,642.3 | 1,400.9 | 1.89× faster |
| zeros | 3 elements | 185.5 | 98.1 | 1.89× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 929.8 | 490.5 | 1.90× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 369,360.3 | 194,713.3 | 1.90× faster |
| isscalar | 1,024 elements | 683.0 | 360.0 | 1.90× faster |
| zeros | 1,024 elements | 325.5 | 171.5 | 1.90× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 449,606.5 | 236,705.2 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 179,763.8 | 94,238.7 | 1.91× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,606.2 | 5,026.9 | 1.91× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,947.2 | 4,158.3 | 1.91× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 479.0 | 250.3 | 1.91× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 540.5 | 282.2 | 1.91× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 421,625.5 | 220,156.0 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,106.6 | 2,141.8 | 1.92× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 423,058.0 | 220,171.5 | 1.92× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,096.7 | 570.0 | 1.92× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 613.3 | 318.2 | 1.93× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,450.0 | 750.0 | 1.93× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 604.0 | 312.3 | 1.93× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 615.6 | 318.0 | 1.94× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 83,364.0 | 43,013.0 | 1.94× faster |
| Array method: astype | 1,024 elements | 1,033.2 | 531.6 | 1.94× faster |
| fmin.different | 1,024 elements | 965.0 | 496.3 | 1.94× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 406,480.0 | 209,003.3 | 1.94× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 538.0 | 276.3 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,511.0 | 1,287.7 | 1.95× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 606.2 | 310.8 | 1.95× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 630.2 | 323.0 | 1.95× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,795.7 | 8,085.6 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,489.5 | 1,782.4 | 1.96× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,102.2 | 563.0 | 1.96× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 85,063.0 | 43,445.5 | 1.96× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,365.5 | 1,718.5 | 1.96× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 543.8 | 277.5 | 1.96× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,643.8 | 838.5 | 1.96× faster |
| nvarray | 1,024 elements | 321.9 | 164.0 | 1.96× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 511,782.0 | 260,482.3 | 1.96× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,068.7 | 3,085.3 | 1.97× faster |
| normalize | 1,024 elements | 3,140.9 | 1,595.3 | 1.97× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,911.5 | 2,492.0 | 1.97× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 122,059.8 | 61,850.5 | 1.97× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 404,426.0 | 204,633.7 | 1.98× faster |
| size | 3 elements | 251.3 | 127.0 | 1.98× faster |
| size | 1,024 elements | 251.5 | 127.0 | 1.98× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,686.5 | 1,854.2 | 1.99× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,951.5 | 1,985.0 | 1.99× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,719.7 | 3,373.5 | 1.99× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 41,022.0 | 20,538.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| sin out | 8 elements | 420.0 | 210.0 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 669.2 | 334.5 | 2.00× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,031.7 | 1,514.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,407.4 | 1,697.3 | 2.01× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,826.2 | 3,893.5 | 2.01× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 368,680.5 | 182,760.0 | 2.02× faster |
| isscalar | 3 elements | 709.3 | 351.2 | 2.02× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 572.5 | 283.2 | 2.02× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 374,765.5 | 185,159.0 | 2.02× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,391.0 | 11,060.8 | 2.02× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 574.7 | 283.8 | 2.03× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,355.3 | 3,627.0 | 2.03× faster |
| Array method: max | 1,024 elements | 934.6 | 459.9 | 2.03× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,082.0 | 3,480.7 | 2.03× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 437,276.0 | 214,762.5 | 2.04× faster |
| signbit | 1,024 elements | 712.7 | 349.8 | 2.04× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,541.7 | 1,736.0 | 2.04× faster |
| Arguments: empty like shape | 512 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| arcsinh | 3 elements | 487.8 | 238.3 | 2.05× faster |
| pow | 1,024 elements | 17,062.0 | 8,323.3 | 2.05× faster |
| 3D vector subtraction | pre-existing rows | 498.2 | 242.9 | 2.05× faster |
| empty | 1,024 elements | 229.2 | 111.6 | 2.05× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 658.3 | 320.3 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,728.5 | 1,813.7 | 2.06× faster |
| Array method: min | 1,024 elements | 915.1 | 443.6 | 2.06× faster |
| frombuffer.writable | 1,024 elements | 278.5 | 134.5 | 2.07× faster |
| arcsin | 3 elements | 444.7 | 214.8 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,539.8 | 1,708.2 | 2.07× faster |
| frombuffer.writable | 3 elements | 271.5 | 131.0 | 2.07× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 913.5 | 440.8 | 2.07× faster |
| arctan2 | 1,024 elements | 13,904.0 | 6,704.6 | 2.07× faster |
| 2D vector subtraction | pre-existing rows | 496.4 | 239.3 | 2.07× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 199,855,116.6 | 96,029,466.7 | 2.08× faster |
| expm1 | 3 elements | 461.0 | 221.5 | 2.08× faster |
| power | 1,024 elements | 17,336.5 | 8,306.6 | 2.09× faster |
| Output reuse: tan | 8 × 3, float64 | 512.7 | 245.5 | 2.09× faster |
| sinh | 3 elements | 472.0 | 225.7 | 2.09× faster |
| arctan | 3 elements | 425.3 | 203.3 | 2.09× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,799.2 | 5,635.5 | 2.09× faster |
| exp | 3 elements | 444.0 | 212.0 | 2.09× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 601.0 | 286.5 | 2.10× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 522.5 | 249.0 | 2.10× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 553.0 | 263.0 | 2.10× faster |
| Output reuse: assign bool to bool | 576 elements | 570.5 | 270.8 | 2.11× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 119,000.5 | 56,356.7 | 2.11× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 554.8 | 262.5 | 2.11× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 560.8 | 265.0 | 2.12× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,308.7 | 3,451.8 | 2.12× faster |
| log2 | 3 elements | 465.0 | 219.5 | 2.12× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 26,273.5 | 12,359.0 | 2.13× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 561.5 | 263.7 | 2.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,521.1 | 1,653.1 | 2.13× faster |
| integer minimum | 1,024 elements, int64 | 790.6 | 370.6 | 2.13× faster |
| Arguments: empty like shape | 8 × 3, float64 | 445.0 | 208.5 | 2.13× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,430.0 | 670.0 | 2.13× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,630.5 | 1,700.3 | 2.14× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 556.0 | 259.7 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 563.0 | 262.5 | 2.14× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,240.0 | 1,510.0 | 2.15× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 11,950.7 | 5,569.2 | 2.15× faster |
| Output reuse: assign int to int | 576 elements | 617.2 | 287.5 | 2.15× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 584.8 | 272.2 | 2.15× faster |
| Column-major output: less | 16 × 8, float64, transposed | 592.7 | 275.8 | 2.15× faster |
| arctan2 | 3 elements | 491.8 | 228.6 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,355.8 | 2,487.3 | 2.15× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,265.3 | 3,367.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,033.7 | 3,249.0 | 2.16× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,485.8 | 1,607.3 | 2.17× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 26,636.0 | 12,264.5 | 2.17× faster |
| multiply | 1,024 elements | 757.1 | 348.6 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,364.0 | 2,468.2 | 2.17× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 12,092.3 | 5,559.7 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 617.2 | 283.6 | 2.18× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 12,131.0 | 5,565.8 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| log1p | 3 elements | 455.0 | 208.5 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,512.9 | 1,608.6 | 2.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,257.8 | 575.8 | 2.18× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,481.2 | 677.3 | 2.19× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,620.0 | 740.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,708.2 | 1,689.1 | 2.20× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 98,794.2 | 44,903.2 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,726.2 | 1,691.4 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,510.2 | 1,592.6 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,399.9 | 2,900.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| frombuffer | 1,024 elements | 280.7 | 127.0 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,143.7 | 1,420.3 | 2.21× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,063.2 | 4,546.2 | 2.21× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,520.0 | 1,590.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,800.0 | 2.21× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 646.5 | 291.8 | 2.22× faster |
| argmax | 1,024 elements | 1,313.8 | 592.5 | 2.22× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,898.0 | 3,556.7 | 2.22× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 582.0 | 261.7 | 2.22× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,824.0 | 3,064.3 | 2.23× faster |
| count nonzero | 16,384 values, packed bool | 962.0 | 430.7 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,553.1 | 695.3 | 2.23× faster |
| cumprod | 1,024 elements | 4,923.9 | 2,202.5 | 2.24× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,584.0 | 9,202.3 | 2.24× faster |
| Output reuse: assign float to float | 576 elements | 629.3 | 281.0 | 2.24× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,319.8 | 1,929.0 | 2.24× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 579.7 | 258.8 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| Output reuse: amax | 512 × 3, float64 | 15,707.7 | 6,996.5 | 2.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 829.2 | 369.2 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 472.0 | 210.1 | 2.25× faster |
| Output reuse: sin | 8 × 3, float64 | 477.8 | 212.5 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,568.4 | 1,585.9 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,094.5 | 1,817.2 | 2.25× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,927.7 | 4,845.2 | 2.26× faster |
| integer mod | 3 elements, int64 | 453.0 | 200.6 | 2.26× faster |
| empty like | 3 elements | 302.7 | 134.0 | 2.26× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,700.7 | 1,192.5 | 2.26× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,495.3 | 9,487.3 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,231.6 | 1,866.8 | 2.27× faster |
| frombuffer | 3 elements | 284.5 | 125.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,500.0 | 8,599.9 | 2.27× faster |
| integer floor divide | 3 elements, int64 | 451.7 | 199.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,776.6 | 1,662.9 | 2.27× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 677,273.7 | 298,112.7 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,868.0 | 1,261.7 | 2.27× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,787.3 | 786.0 | 2.27× faster |
| matmul | 1,024 elements | 1,044.1 | 458.9 | 2.28× faster |
| where(condition): 1d | 8 elements | 410.0 | 180.0 | 2.28× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 554.3 | 243.3 | 2.28× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,494.9 | 1,533.6 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 612.5 | 268.8 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,794.9 | 1,664.8 | 2.28× faster |
| arccos | 3 elements | 420.6 | 184.4 | 2.28× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 41,728.5 | 18,291.5 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.0 | 8,499.9 | 2.28× faster |
| Output reuse: cos | 8 × 3, float64 | 473.2 | 207.3 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,399.9 | 2,800.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,800.0 | 2.29× faster |
| where(condition): 2d | 512 × 2 | 6,265.0 | 2,740.0 | 2.29× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 791.7 | 346.0 | 2.29× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 11,175.2 | 4,876.5 | 2.29× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 558.5 | 243.5 | 2.29× faster |
| sqrt out | 8 elements | 390.0 | 170.0 | 2.29× faster |
| Output reuse: amin | 512 × 3, float64 | 15,637.0 | 6,813.7 | 2.29× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 696.3 | 303.2 | 2.30× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,656.5 | 3,331.3 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,405.5 | 611.3 | 2.30× faster |
| square | 3 elements | 436.3 | 189.8 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,056.3 | 1,329.3 | 2.30× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,520.5 | 5,003.7 | 2.30× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,588.2 | 689.5 | 2.30× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 538.0 | 233.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 632.0 | 274.2 | 2.30× faster |
| rint | 1,024 elements | 818.5 | 355.0 | 2.31× faster |
| integer negative | 1,024 elements, int64 | 663.7 | 287.7 | 2.31× faster |
| isinf | 1,024 elements | 750.5 | 325.0 | 2.31× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 33,535.0 | 14,520.2 | 2.31× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,245.0 | 4,434.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,500.0 | 7,999.9 | 2.31× faster |
| Column-major output: add | 16 × 8, float64, transposed | 636.8 | 275.0 | 2.32× faster |
| ndim | 1,024 elements | 205.0 | 88.5 | 2.32× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,496.7 | 5,394.8 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,321.9 | 570.3 | 2.32× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 166,027.5 | 71,613.3 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 449.8 | 193.7 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,600.0 | 8,000.0 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,580.1 | 1,537.5 | 2.33× faster |
| ndim | 3 elements | 205.0 | 88.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,964.5 | 1,701.6 | 2.33× faster |
| integer remainder | 3 elements, int64 | 459.5 | 197.1 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 619.5 | 264.7 | 2.34× faster |
| log10 | 3 elements | 494.2 | 210.5 | 2.35× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 583.5 | 248.5 | 2.35× faster |
| dot | 1,024 elements | 824.3 | 350.7 | 2.35× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 525.5 | 223.5 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,973.4 | 1,688.7 | 2.35× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 578.3 | 245.8 | 2.35× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,572.3 | 1,940.5 | 2.36× faster |
| floor divide | 1,024 elements | 15,088.5 | 6,402.8 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,894.5 | 803.9 | 2.36× faster |
| cos | 3 elements | 409.1 | 173.2 | 2.36× faster |
| log | 3 elements | 486.5 | 206.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,319.5 | 558.6 | 2.36× faster |
| integer maximum | 1,024 elements, int64 | 858.0 | 363.2 | 2.36× faster |
| signbit | 3 elements | 421.0 | 178.0 | 2.37× faster |
| Output reuse: add | 512 × 3, float64 | 977.5 | 413.2 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,450.0 | 7,799.9 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,635.5 | 1,536.7 | 2.37× faster |
| Output reuse: greater | 512 × 3, float64 | 872.5 | 368.7 | 2.37× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 614.3 | 259.5 | 2.37× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 699.5 | 295.3 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,500.0 | 7,799.9 | 2.37× faster |
| Output reuse: degrees | 8 × 3, float64 | 385.0 | 162.3 | 2.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,657.0 | 1,540.2 | 2.37× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 732.0 | 308.0 | 2.38× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,391.5 | 4,792.0 | 2.38× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,890.0 | 795.0 | 2.38× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 478.5 | 201.3 | 2.38× faster |
| Output reuse: trunc | 8 × 3, float64 | 372.2 | 156.5 | 2.38× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,500.0 | 630.5 | 2.38× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 290.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,335.9 | 560.9 | 2.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 413.2 | 173.5 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,453.5 | 2,289.5 | 2.38× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 582.0 | 243.7 | 2.39× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,390.0 | 5,188.2 | 2.39× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 174,253.7 | 72,871.0 | 2.39× faster |
| Output reuse: multiply | 512 × 3, float64 | 991.0 | 414.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,500.0 | 7,300.1 | 2.40× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,712.6 | 9,889.3 | 2.40× faster |
| Output reuse: sign | 512 × 3, float64 | 1,423.5 | 593.5 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| tan | 3 elements | 414.3 | 172.4 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,028.1 | 1,675.8 | 2.40× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,660.0 | 690.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,368.4 | 568.8 | 2.41× faster |
| Output reuse: square | 8 × 3, float64 | 373.7 | 155.3 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,999.9 | 8,300.1 | 2.41× faster |
| isnan | 3 elements | 411.5 | 170.8 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,304.3 | 1,784.4 | 2.41× faster |
| Output reuse: isnan | 512 × 3, float64 | 634.2 | 262.7 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,679.7 | 695.3 | 2.42× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,810.2 | 1,577.0 | 2.42× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,984.5 | 2,890.2 | 2.42× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 676,931.0 | 279,943.5 | 2.42× faster |
| Arguments: transpose axes | 8 × 3, float64 | 485.0 | 200.5 | 2.42× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 600.2 | 247.8 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,215.6 | 1,737.9 | 2.43× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,382.8 | 3,041.3 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,200.0 | 4,200.0 | 2.43× faster |
| isfinite | 3 elements | 451.3 | 185.5 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,131.3 | 1,286.3 | 2.43× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,927.0 | 2,845.5 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,921.1 | 2,020.3 | 2.44× faster |
| greater equal | 1,024 elements | 726.5 | 298.2 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,361.3 | 558.6 | 2.44× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,560.0 | 640.0 | 2.44× faster |
| not equal | 1,024 elements | 685.5 | 281.1 | 2.44× faster |
| floor | 3 elements | 415.0 | 170.2 | 2.44× faster |
| clip | 64 × 64, int64, broadcast array bounds | 12,371.3 | 5,072.5 | 2.44× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,926.8 | 4,883.5 | 2.44× faster |
| isinf | 3 elements | 415.7 | 170.0 | 2.45× faster |
| transpose | 1 × 3 | 403.0 | 164.7 | 2.45× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 736.3 | 300.7 | 2.45× faster |
| squared length | 128 values, packed bool | 303.7 | 124.0 | 2.45× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,624.3 | 662.3 | 2.45× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,222.2 | 498.0 | 2.45× faster |
| less equal | 1,024 elements | 741.2 | 301.6 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,383.9 | 969.1 | 2.46× faster |
| greater | 1,024 elements | 723.0 | 293.9 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,189.1 | 1,702.7 | 2.46× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.3 | 195.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,749.6 | 710.2 | 2.46× faster |
| Output reuse: add | 1,024 elements, packed float64 | 812.3 | 329.5 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,938.7 | 1,597.7 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,405.5 | 569.9 | 2.47× faster |
| Output reuse: subtract | 512 × 3, float64 | 972.2 | 394.3 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,532.4 | 1,432.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| operator.matmul | 1,024 elements | 1,023.0 | 414.0 | 2.47× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 632.0 | 255.7 | 2.47× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 650,444.7 | 263,083.5 | 2.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,400.0 | 4,200.0 | 2.48× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,709.3 | 2,708.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| sin | 3 elements | 422.4 | 170.2 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 737.5 | 296.9 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,420.3 | 568.7 | 2.50× faster |
| rad2deg | 3 elements | 405.1 | 162.0 | 2.50× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,247.2 | 898.5 | 2.50× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 622,858.2 | 249,024.5 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 740.6 | 296.1 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,865.6 | 1,544.5 | 2.50× faster |
| Array method: flatten | 3 elements | 286.5 | 114.4 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,739.1 | 1,492.6 | 2.51× faster |
| Column-major output: square | 16 × 8, float64, transposed | 618.8 | 246.5 | 2.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,016.8 | 1,998.4 | 2.51× faster |
| reshape | 1,024 elements | 770.2 | 306.8 | 2.51× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 439.0 | 174.8 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.1 | 4,100.0 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,301.6 | 518.0 | 2.51× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,750.0 | 2.51× faster |
| hypot | 3 elements | 443.7 | 176.4 | 2.51× faster |
| degrees | 3 elements | 403.0 | 160.2 | 2.52× faster |
| column stack | 1,024 elements | 3,389.0 | 1,347.0 | 2.52× faster |
| equal | 1,024 elements | 745.1 | 296.0 | 2.52× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,134.5 | 2,435.7 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,269.9 | 1,695.3 | 2.52× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,676.0 | 4,238.2 | 2.52× faster |
| ceil | 3 elements | 421.3 | 167.2 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.5 | 1,694.1 | 2.52× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,640.0 | 650.0 | 2.52× faster |
| logical and | 3 elements | 457.6 | 181.2 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,164.5 | 1,649.2 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,907.4 | 1,545.3 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,799.9 | 1,500.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| less | 1,024 elements | 753.1 | 297.2 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,100.0 | 10,300.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,100.0 | 10,300.0 | 2.53× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,283.0 | 2,477.5 | 2.54× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 7,078.3 | 2,791.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,040.2 | 1,591.8 | 2.54× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 195,150.0 | 76,863.8 | 2.54× faster |
| fromiter | 3 elements | 691.3 | 272.3 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,923.4 | 1,544.5 | 2.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 560.0 | 220.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,457.0 | 1,749.2 | 2.55× faster |
| integer pow | 1,024 elements, int64 | 2,106.6 | 825.8 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,019.5 | 1,966.4 | 2.55× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,417.5 | 2,905.7 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,300.0 | 10,300.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,300.0 | 10,300.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,742.2 | 1,464.8 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,799.9 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,458.6 | 1,352.7 | 2.56× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,548.0 | 1,387.5 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,157.0 | 1,623.4 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,960.5 | 1,544.9 | 2.56× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 465,177.3 | 181,418.3 | 2.56× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,407.3 | 2,887.3 | 2.57× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 433.0 | 168.7 | 2.57× faster |
| logical or | 1,024 elements | 1,589.4 | 618.8 | 2.57× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,021.5 | 4,676.3 | 2.57× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 6,706.6 | 2,608.0 | 2.57× faster |
| integer power | 1,024 elements, int64 | 2,119.8 | 823.9 | 2.57× faster |
| radians | 3 elements | 403.7 | 156.8 | 2.57× faster |
| Output reuse: not equal | 512 × 3, float64 | 831.0 | 322.8 | 2.57× faster |
| squared length | 1,024 elements | 878.1 | 341.0 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,430.5 | 555.5 | 2.58× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,530.5 | 2,921.3 | 2.58× faster |
| logical not | 1,024 elements | 1,235.4 | 479.1 | 2.58× faster |
| minimum | 3 elements | 462.9 | 179.5 | 2.58× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 57,373,283.3 | 22,244,150.0 | 2.58× faster |
| empty like | 1,024 elements | 346.0 | 134.0 | 2.58× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 573,034.7 | 221,761.2 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,278.1 | 1,267.6 | 2.59× faster |
| Array method: copy | 3 elements | 284.0 | 109.6 | 2.59× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 450.7 | 174.0 | 2.59× faster |
| Output reuse: less | 512 × 3, float64 | 849.7 | 328.0 | 2.59× faster |
| 2D vector component-wise division | pre-existing rows | 488.8 | 188.4 | 2.59× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,332.2 | 3,211.3 | 2.59× faster |
| Array method: astype | 3 elements | 390.2 | 150.4 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.4 | 1,268.7 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,603.9 | 616.4 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,500.0 | 9,800.0 | 2.60× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,331.8 | 1,279.7 | 2.60× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,377.6 | 3,216.8 | 2.60× faster |
| where(condition): 1d | 512 elements | 1,930.0 | 740.0 | 2.61× faster |
| Arguments: fromiter count | 8 Python integers | 755.2 | 289.5 | 2.61× faster |
| Array protocol: pickle | 3 int64 elements | 6,295.3 | 2,413.0 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,280.1 | 490.6 | 2.61× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 43,801.5 | 16,787.0 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,505.9 | 1,724.6 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,421.5 | 1,691.4 | 2.61× faster |
| Output reuse: less equal | 512 × 3, float64 | 843.5 | 322.5 | 2.62× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,262.0 | 2,393.7 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,367.6 | 1,669.5 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.8 | 573.4 | 2.62× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,365.6 | 3,193.6 | 2.62× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,461.3 | 3,229.7 | 2.62× faster |
| squeeze | 1 × 16 × 64 | 396.3 | 151.2 | 2.62× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 576,098.8 | 219,701.5 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,700.0 | 9,800.0 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,550.0 | 4,400.0 | 2.62× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,637.0 | 4,052.0 | 2.63× faster |
| concatenate | 3 elements | 772.2 | 293.7 | 2.63× faster |
| invert | 3 elements | 407.1 | 154.5 | 2.63× faster |
| shape | 1,024 elements | 228.2 | 86.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,600.0 | 9,700.1 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,300.0 | 11,100.1 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,401.6 | 530.9 | 2.64× faster |
| Array protocol: unpickle | 3 int64 elements | 3,910.8 | 1,479.5 | 2.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.8 | 215.8 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,360.2 | 514.1 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,394.1 | 526.6 | 2.65× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,515.7 | 3,215.3 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,296.9 | 489.5 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,334.4 | 2,012.1 | 2.65× faster |
| bitwise invert | 3 elements | 408.8 | 154.2 | 2.65× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 48,954.5 | 18,460.5 | 2.65× faster |
| bitwise not | 3 elements | 408.2 | 153.8 | 2.65× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 160,860.7 | 60,601.0 | 2.65× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,453.9 | 3,179.0 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,293.0 | 485.9 | 2.66× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,105.5 | 2,294.0 | 2.66× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,566.1 | 3,217.7 | 2.66× faster |
| atleast 1d | 3 elements | 278.3 | 104.5 | 2.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,296.9 | 486.7 | 2.66× faster |
| shape | 3 elements | 228.2 | 85.5 | 2.67× faster |
| deg2rad | 3 elements | 416.0 | 155.5 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,123.0 | 1,167.2 | 2.68× faster |
| atleast 1d | 1,024 elements | 280.5 | 104.8 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.1 | 2,500.0 | 2.68× faster |
| integer greater equal | 1,024 elements, int64 | 797.0 | 297.0 | 2.68× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,500.9 | 3,167.5 | 2.68× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 479.7 | 178.7 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,502.3 | 1,303.9 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,181.6 | 1,556.6 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.8 | 1,675.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 357,348.5 | 132,921.2 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,564.8 | 1,697.3 | 2.69× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,230.3 | 3,059.5 | 2.69× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,965.2 | 1,474.0 | 2.69× faster |
| transpose | 16 × 64 | 442.0 | 164.3 | 2.69× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 697.0 | 259.0 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,319.1 | 489.8 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,559.4 | 1,692.6 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,084.8 | 7,824.6 | 2.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,394.1 | 517.2 | 2.70× faster |
| random.rand | 1,024 elements | 7,372.2 | 2,733.3 | 2.70× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 655.0 | 242.7 | 2.70× faster |
| integer operator.negative | 1,024 elements, int64 | 720.7 | 266.7 | 2.70× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,464.3 | 3,132.7 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,353.9 | 500.8 | 2.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,308.6 | 484.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,444.1 | 534.0 | 2.70× faster |
| inner | 1,024 elements | 1,149.8 | 425.0 | 2.71× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 14,161.5 | 5,233.5 | 2.71× faster |
| arange: float stop | 576 elements | 732.0 | 270.3 | 2.71× faster |
| integer less equal | 1,024 elements, int64 | 792.4 | 292.5 | 2.71× faster |
| isclose | 128 × 128, strided int64, broadcast column | 74,380.3 | 27,451.5 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,918.0 | 707.0 | 2.71× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,705.0 | 3,576.2 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,323.0 | 7,857.4 | 2.71× faster |
| integer greater | 1,024 elements, int64 | 788.8 | 290.5 | 2.72× faster |
| Output reuse: square | 512 × 3, float64 | 873.7 | 321.5 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 358,687.3 | 131,953.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,384.0 | 1,612.1 | 2.72× faster |
| maximum | 3 elements | 461.8 | 169.8 | 2.72× faster |
| Arguments: tobytes order | 8 × 3, float64 | 415.0 | 152.5 | 2.72× faster |
| count nonzero | 3 elements | 298.7 | 109.7 | 2.72× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,298.0 | 476.6 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,636.7 | 600.8 | 2.72× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 162,679.3 | 59,701.0 | 2.72× faster |
| integer negative | 3 elements, int64 | 398.6 | 146.3 | 2.73× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,700.5 | 3,924.7 | 2.73× faster |
| linspace: dtype=int64 | 512 samples | 7,730.0 | 2,835.0 | 2.73× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,852.0 | 129,373.0 | 2.73× faster |
| Output reuse: logical not | 8 × 3, float64 | 373.7 | 137.0 | 2.73× faster |
| operator.floordiv | 3 elements | 499.8 | 183.2 | 2.73× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,491.8 | 7,871.1 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,315.6 | 1,580.1 | 2.73× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,543.2 | 931.0 | 2.73× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,578.0 | 3,139.8 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 988.0 | 361.5 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.0 | 7,500.1 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,351.6 | 493.8 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,533.6 | 560.2 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,091.0 | 398.4 | 2.74× faster |
| Output reuse: radians | 8 × 3, float64 | 404.3 | 147.5 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,411.3 | 514.8 | 2.74× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 626.5 | 228.5 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,502.0 | 547.7 | 2.74× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 740.7 | 270.0 | 2.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,984.3 | 1,451.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,454.7 | 529.7 | 2.75× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 359,876.5 | 131,029.5 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,599.9 | 7,500.1 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,465.6 | 533.2 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,320.7 | 480.5 | 2.75× faster |
| Column-major output: add | 16 × 8, int64, transposed | 780.0 | 283.7 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,505.5 | 546.9 | 2.75× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 768,613.0 | 279,133.5 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,564.1 | 1,657.4 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,332.0 | 483.6 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 997.5 | 362.0 | 2.76× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,522.0 | 1,278.0 | 2.76× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,384.8 | 502.3 | 2.76× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,891.2 | 3,225.4 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,462.9 | 1,254.7 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,466.8 | 1,255.5 | 2.76× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 580.0 | 210.0 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,125.4 | 407.4 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,341.0 | 1,571.1 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,464.1 | 1,976.6 | 2.76× faster |
| copysign | 3 elements | 510.5 | 184.5 | 2.77× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 899,996.5 | 324,703.0 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,934.0 | 1,418.4 | 2.77× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,521.1 | 547.7 | 2.78× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 394,508.7 | 142,008.0 | 2.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,338.0 | 841.5 | 2.78× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,891.5 | 3,199.5 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,923.4 | 1,051.6 | 2.78× faster |
| isnan | 1,024 elements | 683.2 | 245.7 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,190.6 | 1,507.0 | 2.78× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,495.7 | 1,256.2 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,288.7 | 462.9 | 2.78× faster |
| reshape | 3 elements | 782.0 | 280.7 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,500.0 | 7,000.1 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,177.3 | 1,499.2 | 2.79× faster |
| squared distance | 1,024 elements | 1,863.7 | 668.3 | 2.79× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,294.8 | 2,256.5 | 2.79× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,473.4 | 528.1 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,414.1 | 1,580.9 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,503.5 | 1,970.7 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,052.7 | 1,450.8 | 2.79× faster |
| unravel index | 3 elements | 968.5 | 346.2 | 2.80× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 954.0 | 341.0 | 2.80× faster |
| result type | 1,024 elements | 223.5 | 79.9 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,400.0 | 8,000.1 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.1 | 2,500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,129.0 | 760.0 | 2.80× faster |
| Output reuse: floor | 8 × 3, float64 | 385.3 | 137.5 | 2.80× faster |
| logical and: int64 / float scalar first | 576 elements | 2,120.2 | 755.5 | 2.81× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,087.5 | 5,013.3 | 2.81× faster |
| Output reuse: remainder | 8 × 3, float64 | 997.0 | 354.7 | 2.81× faster |
| array | 3 elements | 383.9 | 136.6 | 2.81× faster |
| operator.divmod | 3 elements | 1,169.9 | 416.1 | 2.81× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,602.2 | 569.7 | 2.81× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,611.9 | 3,768.1 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,474.6 | 523.4 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,205.1 | 1,492.6 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,421.9 | 504.7 | 2.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 397.2 | 141.0 | 2.82× faster |
| around.decimals | 3 elements | 2,926.7 | 1,037.5 | 2.82× faster |
| nanmax | 1,024 elements, finite/NaN | 3,666.2 | 1,299.2 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,799.5 | 637.5 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,980.9 | 1,410.2 | 2.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,494.5 | 528.9 | 2.83× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,971.5 | 697.5 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 817.2 | 289.1 | 2.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,950.0 | 1,750.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,425.8 | 503.9 | 2.83× faster |
| linspace: dtype=float64 | 512 samples | 6,395.0 | 2,260.0 | 2.83× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 740,010.5 | 261,437.3 | 2.83× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 456.5 | 161.3 | 2.83× faster |
| logical xor | 1,024 elements | 2,157.9 | 762.1 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| logical and: int64 / float scalar | 576 elements | 2,133.5 | 752.0 | 2.84× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 10,156.5 | 3,579.1 | 2.84× faster |
| sign | 3 elements | 415.5 | 146.3 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,625.4 | 1,628.5 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,504.3 | 1,233.6 | 2.84× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,559.5 | 1,252.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,399.9 | 1,900.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| round.decimals | 3 elements | 2,945.3 | 1,036.2 | 2.84× faster |
| concatenate | 1,024 elements | 1,311.0 | 461.3 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,899.9 | 2.84× faster |
| integer less | 1,024 elements, int64 | 790.4 | 277.9 | 2.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,568.7 | 551.2 | 2.85× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,176.0 | 764.5 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,136.3 | 399.2 | 2.85× faster |
| result type | 3 elements | 228.2 | 80.2 | 2.85× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 365,213.0 | 128,051.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,474.6 | 1,218.0 | 2.85× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 4,001.8 | 1,402.5 | 2.85× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 421,278.2 | 147,625.3 | 2.85× faster |
| trunc | 3 elements | 436.8 | 153.0 | 2.85× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,055.5 | 369.7 | 2.85× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,966.3 | 11,198.0 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,154.3 | 404.3 | 2.86× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,085.3 | 380.0 | 2.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 950.7 | 332.7 | 2.86× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,534.1 | 3,336.3 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,407.8 | 491.8 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,330.9 | 464.8 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,767.3 | 617.0 | 2.86× faster |
| integer divmod | 3 elements, int64 | 1,115.8 | 389.2 | 2.87× faster |
| logical not | 3 elements | 409.8 | 142.8 | 2.87× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 177,600.5 | 61,911.0 | 2.87× faster |
| linspace: retstep=True | 512 samples | 5,710.0 | 1,990.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,636.7 | 1,613.7 | 2.87× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,161.7 | 404.3 | 2.87× faster |
| integer operator.less | 1,024 elements, int64 | 853.2 | 296.9 | 2.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.9 | 419.5 | 2.87× faster |
| isclose | 128 × 128, strided float64, broadcast column | 73,612.7 | 25,582.5 | 2.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 980.0 | 340.5 | 2.88× faster |
| Arguments: bincount weights | 512 elements | 1,240.0 | 430.0 | 2.88× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 178,028.0 | 61,718.8 | 2.88× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 345,534.3 | 119,679.8 | 2.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 980.0 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 830.5 | 287.5 | 2.89× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,792.8 | 4,082.2 | 2.89× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 650.0 | 225.0 | 2.89× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,200.0 | 6,299.9 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,128.5 | 390.6 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 830.9 | 287.5 | 2.89× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,018.0 | 1,390.3 | 2.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,168.3 | 3,517.3 | 2.89× faster |
| Output reuse: rint | 8 × 3, float64 | 375.5 | 129.7 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 22,908.2 | 7,911.3 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,424.2 | 491.4 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,182.0 | 1,096.9 | 2.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,687.9 | 581.3 | 2.90× faster |
| Array protocol: contains | 1,024 int64 elements | 2,339.4 | 805.4 | 2.90× faster |
| integer operator.remainder | 3 elements, int64 | 491.2 | 169.1 | 2.91× faster |
| interp.unordered | 1,024 elements | 39,725.5 | 13,659.3 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,070.7 | 1,055.5 | 2.91× faster |
| fmax | 3 elements | 523.0 | 179.8 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,894.9 | 1,682.0 | 2.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,729.3 | 593.0 | 2.92× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,189.5 | 407.8 | 2.92× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 27,292.0 | 9,355.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,421.5 | 487.1 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,986.7 | 1,708.6 | 2.92× faster |
| allclose | 128 × 128, strided float64, broadcast column | 75,846.3 | 25,970.8 | 2.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,450.0 | 6,300.0 | 2.93× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,269.0 | 3,164.0 | 2.93× faster |
| Array method: copy | 1,024 elements | 532.9 | 181.7 | 2.93× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,107.0 | 377.5 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,699.2 | 1,602.0 | 2.93× faster |
| Array method: flatten | 1,024 elements | 536.1 | 182.6 | 2.94× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 416,304.0 | 141,578.0 | 2.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,101.3 | 374.5 | 2.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,745.3 | 593.0 | 2.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 928.8 | 315.5 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,200.1 | 8,900.0 | 2.94× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 22,053.9 | 7,487.9 | 2.95× faster |
| rint | 3 elements | 489.0 | 166.0 | 2.95× faster |
| integer abs | 3 elements, int64 | 395.9 | 134.3 | 2.95× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 164,330.7 | 55,716.5 | 2.95× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,824.7 | 2,651.8 | 2.95× faster |
| Output reuse: equal | 512 × 3, float64 | 980.7 | 332.2 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,011.3 | 1,697.7 | 2.95× faster |
| squared length | 16,384 values, packed bool | 956.7 | 324.0 | 2.95× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,828.5 | 1,296.5 | 2.95× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 679.2 | 230.0 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,094.5 | 1,725.0 | 2.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 951.0 | 322.0 | 2.95× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 885,311.2 | 299,619.0 | 2.95× faster |
| Output reuse: sign | 8 × 3, float64 | 389.0 | 131.5 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,521.1 | 1,865.2 | 2.96× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 4,000.5 | 1,351.0 | 2.96× faster |
| bincount | 3 elements | 438.3 | 148.0 | 2.96× faster |
| Output reuse: negative | 8 × 3, float64 | 410.3 | 138.5 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,100.0 | 8,800.1 | 2.97× faster |
| add | 1,024 elements | 830.5 | 279.7 | 2.97× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,237.5 | 416.4 | 2.97× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 658,293.8 | 221,406.5 | 2.97× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,592.7 | 4,234.8 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,200.0 | 8,800.1 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,200.0 | 8,800.0 | 2.98× faster |
| fabs | 3 elements | 434.0 | 145.7 | 2.98× faster |
| true divide | 3 elements | 452.6 | 151.9 | 2.98× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,533.5 | 14,276.5 | 2.98× faster |
| linspace: dtype=bool | 512 samples | 7,330.0 | 2,460.0 | 2.98× faster |
| integer absolute | 3 elements, int64 | 400.5 | 134.3 | 2.98× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,101.0 | 369.2 | 2.98× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,158.2 | 1,728.9 | 2.98× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 8,046.9 | 2,696.5 | 2.98× faster |
| square | 1,024 elements | 781.5 | 261.7 | 2.99× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,233.2 | 412.9 | 2.99× faster |
| Output reuse: abs | 8 × 3, float64 | 407.7 | 136.5 | 2.99× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,594.8 | 3,211.8 | 2.99× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,766.7 | 2,598.5 | 2.99× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,733.6 | 579.7 | 2.99× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 162,299.0 | 54,259.3 | 2.99× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 453,095.7 | 151,333.0 | 2.99× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| diagonal | 32 × 32 | 809.8 | 269.7 | 3.00× faster |
| diagonal | 1 × 3 | 806.8 | 268.8 | 3.00× faster |
| sqrt | 3 elements | 403.4 | 134.4 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,097.3 | 1,697.3 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,323.8 | 1,772.7 | 3.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,150.0 | 6,699.9 | 3.01× faster |
| atleast 2d | 3 elements | 569.3 | 189.3 | 3.01× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.9 | 400.8 | 3.01× faster |
| logical xor | 3 elements | 447.9 | 148.8 | 3.01× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 27,662.2 | 9,190.2 | 3.01× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,082.8 | 1,686.3 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,556.6 | 516.4 | 3.01× faster |
| atleast 2d | 1,024 elements | 587.5 | 194.7 | 3.02× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,314.5 | 2,092.3 | 3.02× faster |
| fmin | 3 elements | 525.5 | 174.0 | 3.02× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 762.7 | 252.5 | 3.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,800.0 | 3,900.0 | 3.03× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 13,486.0 | 4,447.0 | 3.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,321.5 | 1,754.3 | 3.03× faster |
| Output reuse: sum | 512 × 3, float64 | 7,298.7 | 2,403.2 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,890.6 | 1,610.2 | 3.04× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,787.1 | 588.3 | 3.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,403.5 | 1,120.3 | 3.04× faster |
| 3D vector absolute value | pre-existing rows | 397.1 | 130.6 | 3.04× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 20,185.5 | 6,640.0 | 3.04× faster |
| Output reuse: ceil | 8 × 3, float64 | 377.2 | 124.0 | 3.04× faster |
| Output reuse: signbit | 8 × 3, float64 | 373.5 | 122.8 | 3.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,650.0 | 5,800.0 | 3.04× faster |
| flip | 3 elements | 470.3 | 154.5 | 3.04× faster |
| divide | 3 elements | 438.1 | 143.8 | 3.05× faster |
| nonzero | 3 elements | 641.5 | 210.5 | 3.05× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 624,853.5 | 204,897.2 | 3.05× faster |
| Arguments: interp period | 512 elements | 23,680.0 | 7,760.0 | 3.05× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,989.1 | 1,634.4 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,561.7 | 1,166.4 | 3.05× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,085.9 | 355.5 | 3.05× faster |
| abs | 3 elements | 418.2 | 136.9 | 3.06× faster |
| absolute | 3 elements | 419.0 | 136.9 | 3.06× faster |
| Arguments: bincount weights | 8 elements | 606.7 | 198.3 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,100.0 | 9,500.0 | 3.06× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,016.5 | 1,964.0 | 3.06× faster |
| flip | 1,024 elements | 474.5 | 154.8 | 3.07× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,497.0 | 1,140.2 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,387.9 | 452.3 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,200.0 | 4,300.0 | 3.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 961.8 | 313.2 | 3.07× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,751.6 | 570.3 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,500.0 | 8,299.9 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,200.0 | 9,500.0 | 3.07× faster |
| integer not equal | 1,024 elements, int64 | 764.4 | 248.7 | 3.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,545.7 | 502.7 | 3.07× faster |
| logical or | 3 elements | 446.3 | 144.9 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,550.0 | 4,400.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,550.0 | 4,400.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,141.0 | 370.3 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,233.6 | 1,373.0 | 3.08× faster |
| 2D vector absolute value | pre-existing rows | 398.8 | 129.3 | 3.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 1,700.0 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,141.4 | 369.5 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,050.0 | 3,900.0 | 3.09× faster |
| arange | 3 elements | 438.9 | 142.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,650.0 | 8,300.1 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,473.0 | 1,770.7 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.5 | 365.6 | 3.09× faster |
| positive | 3 elements | 406.6 | 131.5 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,300.1 | 4,300.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,812.1 | 1,554.7 | 3.10× faster |
| negative | 3 elements | 434.8 | 140.5 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,581.6 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,325.8 | 427.7 | 3.10× faster |
| Output reuse: positive | 8 × 3, float64 | 401.5 | 129.5 | 3.10× faster |
| integer maximum | 3 elements, int64 | 450.6 | 145.2 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,378.1 | 443.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| Output reuse: invert | 8 × 3, int64 | 375.7 | 120.8 | 3.11× faster |
| Output reuse: isnan | 8 × 3, float64 | 373.5 | 120.0 | 3.11× faster |
| Column-major output: square | 128 × 256, float64, transposed | 9,758.9 | 3,134.9 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,744.9 | 1,202.7 | 3.11× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,509.7 | 484.6 | 3.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,042.7 | 334.5 | 3.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,154.7 | 370.3 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,191.5 | 382.0 | 3.12× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,113.0 | 356.8 | 3.12× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.3 | 402.0 | 3.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,289.8 | 413.3 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,134.8 | 363.3 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,411.3 | 450.8 | 3.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 21,362.9 | 6,821.1 | 3.13× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,267.5 | 3,276.0 | 3.13× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,394.2 | 1,401.2 | 3.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,171.1 | 373.4 | 3.14× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,768.0 | 563.7 | 3.14× faster |
| integer positive | 3 elements, int64 | 393.1 | 125.3 | 3.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,108.6 | 353.1 | 3.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,149.2 | 366.0 | 3.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 962.4 | 306.5 | 3.14× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 491,170.0 | 156,325.5 | 3.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,301.2 | 414.1 | 3.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,399.9 | 1,400.0 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,599.9 | 2,100.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 608.5 | 193.5 | 3.14× faster |
| integer equal | 1,024 elements, int64 | 754.5 | 239.9 | 3.15× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 21,225.8 | 6,744.5 | 3.15× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,190.6 | 378.1 | 3.15× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,152.0 | 365.6 | 3.15× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,262.5 | 1,987.0 | 3.15× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,366.8 | 433.6 | 3.15× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,078.9 | 342.2 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,900.0 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,321.1 | 1,369.5 | 3.16× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,786.3 | 1,197.7 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,156.3 | 365.6 | 3.16× faster |
| frombuffer.offset | 3 elements | 610.5 | 193.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,082.4 | 342.2 | 3.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 887.5 | 280.3 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,182.0 | 373.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,050.0 | 3,800.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,186.3 | 373.8 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 704.7 | 222.0 | 3.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,778.9 | 1,189.8 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,399.9 | 1,700.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,046.5 | 329.3 | 3.18× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,278.0 | 1,345.3 | 3.18× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,357.4 | 426.6 | 3.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 368.5 | 115.8 | 3.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,314.1 | 412.5 | 3.19× faster |
| where | 1,024 elements | 2,301.2 | 722.0 | 3.19× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,723.1 | 4,928.0 | 3.19× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 349,241.5 | 109,425.2 | 3.19× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,606.3 | 502.7 | 3.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 29,265.0 | 9,150.0 | 3.20× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,675.5 | 2,399.5 | 3.20× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,458,154.0 | 455,839.5 | 3.20× faster |
| Arguments: searchsorted right | 512 elements | 1,250.0 | 390.0 | 3.21× faster |
| divmod | 1,024 elements | 14,608.0 | 4,552.6 | 3.21× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,322.0 | 1,970.0 | 3.21× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,433,956.7 | 446,382.0 | 3.21× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,615.2 | 1,125.3 | 3.21× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,664.7 | 3,630.2 | 3.21× faster |
| integer operator.greater | 1,024 elements, int64 | 880.6 | 273.9 | 3.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,712.1 | 532.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 1,600.0 | 3.22× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,440,172.7 | 447,270.5 | 3.22× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,400.0 | 1,055.8 | 3.22× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,384.8 | 429.7 | 3.22× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,446,461.5 | 448,793.2 | 3.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,291.0 | 400.4 | 3.22× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,495.5 | 2,634.2 | 3.23× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 9,591.2 | 2,972.5 | 3.23× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,366.8 | 423.0 | 3.23× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,178.9 | 364.8 | 3.23× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 445,220.5 | 137,704.5 | 3.23× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 30,525.5 | 9,438.3 | 3.23× faster |
| integer minimum | 3 elements, int64 | 446.9 | 138.2 | 3.23× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,605.5 | 3,277.2 | 3.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,040.5 | 321.5 | 3.24× faster |
| argmin | 1,024 elements | 1,286.5 | 397.5 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,800.0 | 3.24× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,118.4 | 345.3 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,367.2 | 421.9 | 3.24× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,802.5 | 5,182.1 | 3.24× faster |
| linspace: endpoint=False | 512 samples | 4,965.0 | 1,530.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,491.0 | 459.4 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,204.7 | 371.1 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| integer operator.invert | 3 elements, int64 | 420.2 | 129.2 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.4 | 343.0 | 3.26× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,509,737.0 | 463,737.7 | 3.26× faster |
| integer multiply | 1,024 elements, int64 | 1,028.0 | 315.5 | 3.26× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.4 | 401.2 | 3.26× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 433,890.7 | 133,060.5 | 3.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.0 | 411.7 | 3.26× faster |
| Output reuse: isinf | 8 × 3, float64 | 390.3 | 119.5 | 3.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,985.9 | 1,218.8 | 3.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 986.2 | 301.5 | 3.27× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 9,438.2 | 2,882.2 | 3.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.3 | 354.3 | 3.28× faster |
| vecdot | 1,024 elements | 1,001.3 | 305.3 | 3.28× faster |
| operator.divmod | 1,024 elements | 9,039.4 | 2,745.9 | 3.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.1 | 370.3 | 3.29× faster |
| integer divmod | 1,024 elements, int64 | 8,907.1 | 2,704.9 | 3.29× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,148.2 | 348.5 | 3.29× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 830.2 | 251.7 | 3.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,145.3 | 347.3 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,599.9 | 2,000.0 | 3.30× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,410.2 | 3,153.2 | 3.30× faster |
| Output reuse: fabs | 8 × 3, float64 | 389.0 | 117.8 | 3.30× faster |
| integer operator.negative | 3 elements, int64 | 419.0 | 126.8 | 3.30× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 29,951.8 | 9,061.2 | 3.31× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,417.3 | 1,336.2 | 3.31× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,300.0 | 3.31× faster |
| Array method: prod | 1,024 elements | 1,948.5 | 589.0 | 3.31× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.2 | 352.0 | 3.31× faster |
| round.decimals | 1,024 elements | 4,256.2 | 1,285.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 30,630.0 | 9,245.0 | 3.31× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 9,466.5 | 2,854.2 | 3.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,328.5 | 400.4 | 3.32× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,034.8 | 311.8 | 3.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.8 | 301.5 | 3.32× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 8,002.0 | 2,409.3 | 3.32× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,673.8 | 503.8 | 3.32× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,319.8 | 3,402.7 | 3.33× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 5,025.8 | 1,510.5 | 3.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,175.0 | 353.1 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,198.4 | 960.9 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,384.0 | 415.6 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 156,405.8 | 46,921.2 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,335.0 | 1,000.0 | 3.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,118.0 | 335.2 | 3.34× faster |
| random.uniform | 1,024 elements | 9,638.0 | 2,887.7 | 3.34× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,293.4 | 387.5 | 3.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,241.0 | 970.3 | 3.34× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,548.7 | 1,062.2 | 3.34× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.0 | 391.8 | 3.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,800.0 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,700.0 | 3,500.0 | 3.34× faster |
| bitwise xor | 3 elements | 441.9 | 132.2 | 3.34× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.8 | 346.9 | 3.34× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 622,888.0 | 186,285.0 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,400.0 | 4,300.0 | 3.35× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 150,411.3 | 44,874.5 | 3.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,353.5 | 403.8 | 3.35× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,230.0 | 3,050.2 | 3.35× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,404.7 | 418.8 | 3.35× faster |
| remainder | 3 elements | 462.4 | 137.8 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,301.2 | 387.5 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,359.8 | 404.7 | 3.36× faster |
| Output reuse: concatenate | 8 × 3, float64 | 986.5 | 293.5 | 3.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,364.8 | 405.5 | 3.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.1 | 328.1 | 3.37× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 9,328.4 | 2,768.2 | 3.37× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,153.1 | 342.2 | 3.37× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,043.5 | 902.7 | 3.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 4,300.0 | 3.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.6 | 400.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,294.7 | 3,050.2 | 3.38× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 359,792.3 | 106,595.5 | 3.38× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,815.0 | 1,130.2 | 3.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.1 | 385.9 | 3.38× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 74,077.5 | 21,925.5 | 3.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,304.7 | 385.9 | 3.38× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,192.6 | 2,719.0 | 3.38× faster |
| column stack | 3 elements | 2,116.5 | 626.0 | 3.38× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 360,472.5 | 106,601.8 | 3.38× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,234.7 | 2,730.8 | 3.38× faster |
| fliplr | 1,024 elements | 428.8 | 126.8 | 3.38× faster |
| fliplr | 3 elements | 425.5 | 125.8 | 3.38× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 51,852.3 | 15,322.0 | 3.38× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,894.5 | 1,741.0 | 3.39× faster |
| isneginf | 1,024 elements | 2,275.3 | 672.0 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,246.1 | 368.0 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,900.0 | 3,800.0 | 3.39× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,176.2 | 346.1 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,767.0 | 6,402.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.7 | 331.3 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,157.0 | 339.8 | 3.40× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,178.3 | 2,695.7 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,300.0 | 4,200.0 | 3.40× faster |
| around.decimals | 1,024 elements | 4,350.2 | 1,277.5 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,357.2 | 692.0 | 3.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,650.0 | 4,300.0 | 3.41× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,210.0 | 355.0 | 3.41× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 597,380.7 | 175,215.0 | 3.41× faster |
| bitwise and | 3 elements | 444.6 | 130.4 | 3.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,414.5 | 1,001.2 | 3.41× faster |
| bool | scalar 3 | 311.5 | 91.2 | 3.41× faster |
| diag | 3 elements | 1,309.5 | 383.5 | 3.41× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.2 | 331.2 | 3.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 34,835.0 | 10,200.0 | 3.42× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,323.8 | 387.5 | 3.42× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 523.4 | 153.1 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,357.5 | 689.5 | 3.42× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 450,228.3 | 131,671.0 | 3.42× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,938.3 | 1,735.3 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,550.0 | 4,250.0 | 3.42× faster |
| bool | scalar 1,024 | 304.0 | 88.8 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,000.0 | 3,500.0 | 3.43× faster |
| Output reuse: argmin | 8 × 3, float64 | 991.2 | 289.0 | 3.43× faster |
| integer power | 3 elements, int64 | 426.1 | 124.2 | 3.43× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 940.2 | 274.0 | 3.43× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,656.6 | 1,356.6 | 3.43× faster |
| not equal | 3 elements | 447.3 | 130.3 | 3.43× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 925.8 | 269.0 | 3.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.2 | 329.7 | 3.44× faster |
| less equal | 3 elements | 459.4 | 133.4 | 3.44× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,459.5 | 2,455.8 | 3.44× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,405.8 | 1,857.0 | 3.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,693.4 | 1,360.2 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 947.2 | 274.4 | 3.45× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.1 | 380.5 | 3.45× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 368.8 | 106.7 | 3.45× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,317.2 | 381.3 | 3.45× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,315.2 | 380.5 | 3.46× faster |
| integer not equal | 3 elements, int64 | 426.0 | 123.2 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,900.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,300.0 | 3.46× faster |
| left shift | 3 elements | 441.6 | 127.4 | 3.47× faster |
| integer pow | 3 elements, int64 | 425.6 | 122.8 | 3.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,080.0 | 600.0 | 3.47× faster |
| eye | 2 × 2 | 1,150.3 | 331.7 | 3.47× faster |
| bitwise or | 3 elements | 453.5 | 130.7 | 3.47× faster |
| count nonzero | 1,024 elements | 948.8 | 273.5 | 3.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,374.6 | 396.1 | 3.47× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,253.2 | 2,089.5 | 3.47× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,590.0 | 458.0 | 3.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,783.6 | 1,377.3 | 3.47× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,215.8 | 2,077.5 | 3.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 636.8 | 183.3 | 3.47× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 811.5 | 233.5 | 3.48× faster |
| integer add | 3 elements, int64 | 420.3 | 120.9 | 3.48× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 954.3 | 274.5 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,300.0 | 4,400.0 | 3.48× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,632.1 | 6,504.2 | 3.48× faster |
| 3D vector addition | indexed row, tuple as left operand | 975.7 | 280.4 | 3.48× faster |
| integer add | 1,024 elements, int64 | 1,056.9 | 303.7 | 3.48× faster |
| Column-major output: add | 128 × 256, float64, transposed | 13,377.3 | 3,841.8 | 3.48× faster |
| integer equal | 3 elements, int64 | 424.6 | 121.8 | 3.49× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,387.5 | 398.0 | 3.49× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,030,445.0 | 295,550.0 | 3.49× faster |
| squeeze | 1 × 3 | 404.5 | 116.0 | 3.49× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,599.7 | 2,178.8 | 3.49× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,360.0 | 2,970.0 | 3.49× faster |
| greater | 3 elements | 461.2 | 132.1 | 3.49× faster |
| equal | 3 elements | 457.1 | 130.9 | 3.49× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,242.2 | 1,212.5 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,641.4 | 1,612.1 | 3.50× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,145.2 | 327.3 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,900.0 | 3,400.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,412.5 | 403.5 | 3.50× faster |
| integer multiply | 3 elements, int64 | 438.1 | 125.0 | 3.51× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 8,210.3 | 2,341.3 | 3.51× faster |
| right shift | 3 elements | 467.4 | 133.3 | 3.51× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,133.6 | 322.7 | 3.51× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,490.7 | 2,416.3 | 3.51× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,326.2 | 377.3 | 3.51× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,177.7 | 1,188.3 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,550.1 | 3,850.0 | 3.52× faster |
| cumsum | 1,024 elements | 3,956.0 | 1,123.8 | 3.52× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,252.2 | 2,058.0 | 3.52× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,806.8 | 2,215.2 | 3.52× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,865.4 | 2,795.0 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,080.9 | 1,439.5 | 3.53× faster |
| integer less | 3 elements, int64 | 429.0 | 121.5 | 3.53× faster |
| integer floor divide | 1,024 elements, int64 | 7,879.2 | 2,231.1 | 3.53× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,372.7 | 388.7 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 986.7 | 279.2 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 981.0 | 277.4 | 3.54× faster |
| fmin.different | 3 elements | 511.0 | 144.5 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,094.1 | 1,439.8 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,407.0 | 397.5 | 3.54× faster |
| integer subtract | 3 elements, int64 | 433.7 | 122.4 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,499.9 | 1,550.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,099.9 | 2,000.0 | 3.55× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 55,769.5 | 15,705.3 | 3.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,399.9 | 1,800.0 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 988.8 | 278.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,450.0 | 3,500.0 | 3.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,387.5 | 389.8 | 3.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.8 | 390.6 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,380.9 | 387.5 | 3.56× faster |
| integer less equal | 3 elements, int64 | 429.3 | 120.4 | 3.56× faster |
| greater equal | 3 elements | 467.7 | 131.2 | 3.57× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 535.2 | 150.0 | 3.57× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,034.8 | 290.0 | 3.57× faster |
| integer greater | 3 elements, int64 | 433.6 | 121.5 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 952.7 | 266.9 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,006.0 | 1,401.7 | 3.57× faster |
| integer greater equal | 3 elements, int64 | 439.9 | 123.1 | 3.57× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,800.2 | 1,343.0 | 3.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,607.4 | 449.2 | 3.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,256.6 | 1,189.1 | 3.58× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D vector addition | indexed row, tuple as right operand | 946.5 | 264.1 | 3.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 664.0 | 185.3 | 3.58× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,427.5 | 398.2 | 3.58× faster |
| diag | 32 elements | 1,741.5 | 484.8 | 3.59× faster |
| invert | 1,024 elements | 1,070.8 | 297.8 | 3.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,122.0 | 3,371.5 | 3.60× faster |
| bitwise not | 1,024 elements | 1,071.5 | 298.0 | 3.60× faster |
| integer operator.not equal | 1,024 elements, int64 | 821.3 | 228.2 | 3.60× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,138,392.7 | 316,259.7 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 534.4 | 148.4 | 3.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,429.3 | 396.9 | 3.60× faster |
| eye | 32 × 32 | 1,606.8 | 446.0 | 3.60× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,103.7 | 1,971.7 | 3.60× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,900.0 | 1,360.0 | 3.60× faster |
| bitwise invert | 1,024 elements | 1,072.5 | 297.5 | 3.60× faster |
| operator.floordiv | 1,024 elements | 7,990.5 | 2,216.4 | 3.61× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 164,713.7 | 45,685.5 | 3.61× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,325.3 | 2,863.2 | 3.61× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,525.8 | 422.3 | 3.61× faster |
| diff | 3 elements | 2,224.3 | 615.5 | 3.61× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 332.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,550.0 | 4,300.0 | 3.62× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,204.0 | 2,820.7 | 3.62× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,519.5 | 2,907.0 | 3.62× faster |
| 3D vector addition | indexed row, tuple as right operand | 984.8 | 271.8 | 3.62× faster |
| integer subtract | 1,024 elements, int64 | 1,118.5 | 308.6 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 949.0 | 261.6 | 3.63× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 971.2 | 267.5 | 3.63× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 12,029.3 | 3,312.2 | 3.63× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,576.0 | 3,186.0 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,640.0 | 2,100.0 | 3.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.5 | 387.5 | 3.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,187.5 | 326.2 | 3.64× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,262.0 | 1,719.8 | 3.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,419.9 | 389.8 | 3.64× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,149.3 | 315.5 | 3.64× faster |
| Array method: all | 1,024 elements | 2,302.1 | 631.3 | 3.65× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 586,629.3 | 160,794.7 | 3.65× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 166,900.5 | 45,733.5 | 3.65× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,839.3 | 1,600.0 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,305.5 | 357.4 | 3.65× faster |
| sort | 3 elements, non-monotonic | 1,088.2 | 297.7 | 3.65× faster |
| bincount | 1,024 elements | 1,515.5 | 414.5 | 3.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.5 | 385.9 | 3.66× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 587,865.0 | 160,571.8 | 3.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,750.0 | 4,300.0 | 3.66× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,199.2 | 327.2 | 3.66× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 586,701.2 | 160,097.5 | 3.66× faster |
| sign | 1,024 elements | 1,582.3 | 430.8 | 3.67× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 160,732.8 | 43,762.2 | 3.67× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,192.0 | 5,224.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 954.9 | 259.8 | 3.67× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 911,285.5 | 247,904.3 | 3.68× faster |
| nanmin | 1,024 elements, finite/NaN | 3,657.0 | 994.0 | 3.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 7,021.5 | 1,908.2 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 935.4 | 254.1 | 3.68× faster |
| ix | 1,024 elements | 2,154.8 | 585.1 | 3.68× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,781.7 | 1,569.8 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.1 | 1,900.0 | 3.68× faster |
| less | 3 elements | 493.4 | 133.9 | 3.69× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 12,310.7 | 3,338.4 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,271.0 | 9,021.3 | 3.69× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 168,180.5 | 45,589.2 | 3.69× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,428.2 | 1,200.0 | 3.69× faster |
| integer operator.absolute | 3 elements, int64 | 425.7 | 115.3 | 3.69× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,025,962.3 | 277,896.2 | 3.69× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 9,178.0 | 2,482.3 | 3.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 164,529.2 | 44,466.2 | 3.70× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,824.0 | 2,113.5 | 3.70× faster |
| mod | 3 elements | 479.3 | 129.4 | 3.70× faster |
| sort | 64 × 64, bool, strided axis 0 | 23,624.2 | 6,371.8 | 3.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.6 | 332.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,500.0 | 3,100.0 | 3.71× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,395.3 | 375.7 | 3.71× faster |
| integer operator.positive | 3 elements, int64 | 416.8 | 112.0 | 3.72× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,275.3 | 342.5 | 3.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,429.7 | 383.6 | 3.73× faster |
| arange | 1,024 elements | 799.8 | 214.6 | 3.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.0 | 379.7 | 3.73× faster |
| Array method: min | 3 elements | 687.4 | 184.3 | 3.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,435.2 | 384.4 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 990.8 | 265.2 | 3.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,853.5 | 496.1 | 3.74× faster |
| ix | 3 elements | 2,114.5 | 565.1 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,600.0 | 3,100.0 | 3.74× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,298.8 | 1,683.2 | 3.74× faster |
| broadcast arrays | 1,024 elements | 1,278.0 | 341.2 | 3.75× faster |
| ptp | 1,024 elements | 2,940.7 | 785.0 | 3.75× faster |
| random.rand | 3 elements | 735.5 | 196.3 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,499.9 | 400.0 | 3.75× faster |
| Array method: prod | 3 elements | 839.0 | 223.7 | 3.75× faster |
| count nonzero | 128 values, packed bool | 303.0 | 80.7 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,900.0 | 3,700.0 | 3.76× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,950.2 | 2,647.5 | 3.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,087.1 | 1,353.5 | 3.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,345.0 | 890.0 | 3.76× faster |
| integer operator.equal | 1,024 elements, int64 | 841.0 | 223.6 | 3.76× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,013.5 | 2,661.7 | 3.76× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,262.1 | 335.2 | 3.77× faster |
| 3D vector unary plus | pre-existing rows | 419.6 | 111.4 | 3.77× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,246.5 | 330.5 | 3.77× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 4,892.0 | 1,297.0 | 3.77× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,132.0 | 300.0 | 3.77× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 615,063.8 | 162,953.0 | 3.77× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 25,145.8 | 6,658.1 | 3.78× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,697.5 | 2,831.8 | 3.78× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,080.0 | 550.0 | 3.78× faster |
| bitwise or | 1,024 elements | 1,096.7 | 289.7 | 3.79× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,095.0 | 2,138.2 | 3.79× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 593,066.2 | 156,563.3 | 3.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 586.7 | 154.7 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,050.0 | 3,700.0 | 3.80× faster |
| Output reuse: round | 512 × 3, float64 | 1,715.7 | 451.7 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 534.0 | 140.5 | 3.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,262.5 | 332.0 | 3.80× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,279.7 | 2,176.0 | 3.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,512.9 | 1,185.9 | 3.81× faster |
| outer | 1,024 elements | 16,661.8 | 4,378.0 | 3.81× faster |
| isclose | 1,024 elements | 20,145.8 | 5,291.5 | 3.81× faster |
| Array protocol: iter | 1,024 int64 elements | 33,316.0 | 8,746.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.1 | 2,650.0 | 3.81× faster |
| flatnonzero | 3 elements | 1,252.0 | 328.2 | 3.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 332.0 | 3.82× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 154,868.2 | 40,537.2 | 3.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 759.6 | 198.8 | 3.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,499.9 | 1,700.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,499.9 | 1,700.0 | 3.82× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,180.0 | 570.0 | 3.82× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 25,897.0 | 6,763.2 | 3.83× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,620.0 | 1,990.0 | 3.83× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,754.7 | 2,804.8 | 3.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,396.1 | 885.2 | 3.84× faster |
| broadcast arrays | 3 elements | 1,281.0 | 333.7 | 3.84× faster |
| Array method: max | 3 elements | 701.6 | 182.6 | 3.84× faster |
| distance | 1,024 elements | 2,784.6 | 723.7 | 3.85× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,366.8 | 874.0 | 3.85× faster |
| intp | scalar 3 | 341.0 | 88.5 | 3.85× faster |
| 2D vector unary plus | pre-existing rows | 421.8 | 109.4 | 3.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,399.9 | 1,400.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,400.0 | 3.86× faster |
| Output reuse: add | 8 × 3, float64 | 629.3 | 163.0 | 3.86× faster |
| Array method: sum | 1,024 elements | 969.9 | 251.1 | 3.86× faster |
| array equal | 1,024 elements | 2,086.7 | 540.0 | 3.86× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,396.5 | 361.2 | 3.87× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 827,352.8 | 213,955.7 | 3.87× faster |
| coplanar: integer points | 10,000 elements | 113,484.7 | 29,319.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,127,109.0 | 290,808.8 | 3.88× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,013.0 | 2,065.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.1 | 1,700.0 | 3.88× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,545.0 | 910.5 | 3.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,410.0 | 362.0 | 3.90× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,256.3 | 322.3 | 3.90× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,112.1 | 285.2 | 3.90× faster |
| rollaxis | 16 × 64 | 747.5 | 191.3 | 3.91× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,429.7 | 365.8 | 3.91× faster |
| int64 | scalar 1,024 | 341.3 | 87.3 | 3.91× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 610,775.2 | 155,967.2 | 3.92× faster |
| Output reuse: divide | 8 × 3, float64 | 626.0 | 159.8 | 3.92× faster |
| Output reuse: invert | 512 × 3, int64 | 1,195.5 | 305.0 | 3.92× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,372.7 | 350.0 | 3.92× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,346.9 | 343.0 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,510.5 | 893.0 | 3.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,409.4 | 867.2 | 3.93× faster |
| amax | 1,024 elements | 1,558.1 | 396.0 | 3.93× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 801,480.3 | 203,672.5 | 3.94× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,194.3 | 2,081.3 | 3.94× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.1 | 1,700.0 | 3.94× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.1 | 1,700.0 | 3.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,523.8 | 1,401.5 | 3.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.8 | 1,078.5 | 3.94× faster |
| bitwise xor | 1,024 elements | 1,144.4 | 290.2 | 3.94× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 585.9 | 148.4 | 3.95× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,100.5 | 1,796.5 | 3.95× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 494,408.2 | 124,953.5 | 3.96× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 901,508.5 | 227,836.2 | 3.96× faster |
| int64 | scalar 3 | 350.3 | 88.5 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,270.7 | 1,078.9 | 3.96× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,706.5 | 2,450.3 | 3.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.1 | 2,600.0 | 3.96× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 582.8 | 146.9 | 3.97× faster |
| 2D vector addition | existing row, tuple as right operand | 758.1 | 190.9 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,403.9 | 353.1 | 3.98× faster |
| intp | scalar 1,024 | 351.0 | 88.2 | 3.98× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 815,770.5 | 205,085.2 | 3.98× faster |
| rollaxis | 1 × 3 | 754.2 | 189.5 | 3.98× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,433.7 | 862.5 | 3.98× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 60,591.0 | 15,173.0 | 3.99× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,136.7 | 2,788.7 | 3.99× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,000.0 | 4,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 84,172.5 | 21,016.2 | 4.01× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,179.6 | 294.3 | 4.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,885.2 | 1,218.4 | 4.01× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,834.0 | 1,203.5 | 4.02× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,495.0 | 870.0 | 4.02× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,368.7 | 340.6 | 4.02× faster |
| Output reuse: positive | 512 × 3, float64 | 981.8 | 244.3 | 4.02× faster |
| integer operator.invert | 1,024 elements, int64 | 1,064.6 | 264.8 | 4.02× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,131.8 | 2,767.7 | 4.02× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,683.3 | 418.5 | 4.02× faster |
| Output reuse: multiply | 8 × 3, float64 | 615.5 | 153.0 | 4.02× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 145,486.5 | 36,109.7 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 754.6 | 187.2 | 4.03× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,808.7 | 2,431.8 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 742.0 | 183.9 | 4.03× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,655.0 | 410.0 | 4.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,378.5 | 341.4 | 4.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.1 | 2,500.0 | 4.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,418.0 | 845.7 | 4.04× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 60,943.5 | 15,071.3 | 4.04× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,175.0 | 290.3 | 4.05× faster |
| 3D vector negation | pre-existing rows | 450.3 | 111.1 | 4.05× faster |
| clip | 1,024 elements | 2,735.4 | 674.8 | 4.05× faster |
| Output reuse: subtract | 8 × 3, float64 | 623.5 | 153.8 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.1 | 1,700.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,150.0 | 2,500.0 | 4.06× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,080.0 | 510.0 | 4.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.1 | 5,600.0 | 4.08× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 60,721.5 | 14,863.2 | 4.09× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,058.5 | 2,460.0 | 4.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,756.5 | 429.5 | 4.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,368.4 | 823.4 | 4.09× faster |
| integer operator.add | 1,024 elements, int64 | 1,178.8 | 288.0 | 4.09× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 15,765.5 | 3,851.8 | 4.09× faster |
| 2D vector addition | existing row, tuple as left operand | 758.3 | 185.1 | 4.10× faster |
| 3D vector addition | existing row, tuple as right operand | 791.3 | 193.1 | 4.10× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,634.5 | 2,106.5 | 4.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 3,899.9 | 4.10× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 15,801.0 | 3,850.5 | 4.10× faster |
| isposinf | 1,024 elements | 2,925.0 | 712.2 | 4.11× faster |
| amin | 1,024 elements | 1,587.5 | 386.4 | 4.11× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 900.0 | 4.11× faster |
| Array protocol: iter | 3 int64 elements | 618.5 | 150.3 | 4.12× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,157.4 | 5,139.8 | 4.12× faster |
| logical and: int64 / int scalar | 10,000 elements | 16,214.0 | 3,936.0 | 4.12× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 817,919.3 | 198,535.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.1 | 1,600.0 | 4.12× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,102.3 | 2,446.8 | 4.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,208.2 | 1,260.9 | 4.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,374.6 | 1,058.2 | 4.13× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 915.7 | 221.2 | 4.14× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,597.3 | 385.8 | 4.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,551.5 | 2,306.3 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 86,806.5 | 20,948.8 | 4.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,200.0 | 2,700.0 | 4.15× faster |
| bitwise and | 1,024 elements | 1,190.7 | 286.9 | 4.15× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,210.8 | 291.6 | 4.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 962.4 | 231.8 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,395.3 | 335.9 | 4.15× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,751.0 | 2,588.0 | 4.15× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,745.0 | 420.0 | 4.15× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,711.3 | 652.3 | 4.16× faster |
| allclose | 1,024 elements | 23,338.0 | 5,612.0 | 4.16× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,247.0 | 1,982.2 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| integer operator.less equal | 3 elements, int64 | 469.5 | 112.6 | 4.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,659.5 | 2,554.3 | 4.17× faster |
| positive | 1,024 elements | 867.0 | 207.7 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,099.9 | 1,700.0 | 4.18× faster |
| degrees | 1,024 elements | 2,083.1 | 498.3 | 4.18× faster |
| 2D vector negation | pre-existing rows | 460.0 | 110.0 | 4.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,874.2 | 925.8 | 4.18× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,435.5 | 5,121.1 | 4.19× faster |
| Output reuse: maximum | 8 × 3, float64 | 646.7 | 154.5 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 788.8 | 188.4 | 4.19× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 884.0 | 211.0 | 4.19× faster |
| 3D vector subtraction | existing row, tuple as left operand | 794.9 | 189.7 | 4.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,499.9 | 1,550.0 | 4.19× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,214.5 | 289.5 | 4.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,223.0 | 291.4 | 4.20× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,578.5 | 613.8 | 4.20× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,659.0 | 5,154.7 | 4.20× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 17,408.7 | 4,138.5 | 4.21× faster |
| vstack | 3 elements | 2,313.5 | 549.5 | 4.21× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,685.0 | 400.0 | 4.21× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 579,958.7 | 137,524.8 | 4.22× faster |
| logical and: int64 / int scalar first | 10,000 elements | 16,163.7 | 3,832.5 | 4.22× faster |
| 3D vector addition | existing row, tuple as left operand | 795.3 | 188.5 | 4.22× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,077.5 | 1,914.3 | 4.22× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,639.1 | 5,127.0 | 4.22× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,717.2 | 643.7 | 4.22× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,849.5 | 1,859.5 | 4.22× faster |
| diff | 1,024 elements | 3,064.7 | 725.8 | 4.22× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,778.1 | 1,367.6 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 796.8 | 188.5 | 4.23× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 577,434.5 | 136,620.0 | 4.23× faster |
| array equiv | 1,024 elements | 2,591.5 | 613.0 | 4.23× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,370.7 | 324.2 | 4.23× faster |
| Output reuse: not equal | 8 × 3, float64 | 607.5 | 143.5 | 4.23× faster |
| array equiv | 3 elements | 2,030.5 | 479.0 | 4.24× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,096.8 | 1,909.2 | 4.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,902.5 | 2,806.5 | 4.24× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,629.3 | 855.5 | 4.24× faster |
| array equal | 3 elements | 1,568.0 | 369.5 | 4.24× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,578.9 | 5,083.6 | 4.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,373.8 | 323.4 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 3,600.0 | 4.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.1 | 1,600.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.1 | 1,600.0 | 4.25× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,195.0 | 3,340.0 | 4.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,510.0 | 1,060.0 | 4.25× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,399.5 | 2,674.0 | 4.26× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,349.9 | 3,600.0 | 4.26× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,793.2 | 889.5 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,699.9 | 1,800.0 | 4.28× faster |
| Output reuse: minimum | 8 × 3, float64 | 661.3 | 154.5 | 4.28× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 472,654.5 | 110,303.7 | 4.29× faster |
| vstack | 1,024 elements | 3,048.7 | 711.0 | 4.29× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 326,109.5 | 76,039.3 | 4.29× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 550.0 | 4.29× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,119.0 | 260.8 | 4.29× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 459,714.5 | 107,109.7 | 4.29× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 458,121.7 | 106,634.0 | 4.30× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,154.5 | 1,665.2 | 4.30× faster |
| rad2deg | 1,024 elements | 2,148.9 | 500.1 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| Arguments: take clip | 8 × 3, float64 | 1,171.7 | 272.5 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 999.9 | 4.30× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,957.2 | 1,384.8 | 4.30× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 17,640.4 | 4,098.9 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,815.2 | 4,823.8 | 4.32× faster |
| Array method: any | 3 elements | 1,563.5 | 362.2 | 4.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 660.5 | 153.0 | 4.32× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,715.0 | 860.0 | 4.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,945.0 | 450.0 | 4.32× faster |
| operator.right shift | 3 elements | 473.2 | 109.4 | 4.33× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 472,080.5 | 109,035.0 | 4.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 600.0 | 4.33× faster |
| integer operator.add | 3 elements, int64 | 463.8 | 107.0 | 4.33× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 577,294.7 | 133,175.8 | 4.33× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 328,510.2 | 75,694.0 | 4.34× faster |
| Output reuse: less equal | 8 × 3, float64 | 633.5 | 145.7 | 4.35× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,220.8 | 1,661.0 | 4.35× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 22,493.4 | 5,169.9 | 4.35× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 344,743.0 | 79,201.8 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.1 | 1,700.0 | 4.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 849.9 | 4.35× faster |
| integer operator.not equal | 3 elements, int64 | 469.0 | 107.7 | 4.36× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 410,366.5 | 94,156.5 | 4.36× faster |
| identity | 2 × 2 | 1,605.2 | 368.0 | 4.36× faster |
| Output reuse: greater | 8 × 3, float64 | 646.0 | 148.0 | 4.36× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,319.3 | 760.0 | 4.37× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,390.7 | 2,378.2 | 4.37× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 408,213.5 | 93,398.0 | 4.37× faster |
| operator.left shift | 3 elements | 475.7 | 108.8 | 4.37× faster |
| copy | 3 elements | 598.0 | 136.7 | 4.37× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 326,793.2 | 74,617.0 | 4.38× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,132.0 | 258.5 | 4.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,328.1 | 1,444.5 | 4.38× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 596,250.2 | 136,011.2 | 4.38× faster |
| identity | 32 × 32 | 2,124.7 | 484.5 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,500.0 | 4,900.0 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| Output reuse: add | 32,768 elements, packed float64 | 13,591.0 | 3,096.1 | 4.39× faster |
| Arguments: searchsorted right | 8 elements | 1,124.0 | 256.0 | 4.39× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 597,453.5 | 135,997.0 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,400.0 | 5,550.0 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,303.9 | 296.5 | 4.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,771.3 | 2,220.8 | 4.40× faster |
| integer operator.less | 3 elements, int64 | 474.8 | 107.9 | 4.40× faster |
| interp.unordered | 3 elements | 1,077.5 | 244.7 | 4.40× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 759.8 | 172.6 | 4.40× faster |
| integer operator.greater | 3 elements, int64 | 474.5 | 107.8 | 4.40× faster |
| divmod | 3 elements | 1,227.9 | 278.9 | 4.40× faster |
| cross | 1,024 × 3 | 26,407.0 | 5,991.1 | 4.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,599.9 | 4,900.0 | 4.41× faster |
| operator.xor | 3 elements | 478.1 | 108.4 | 4.41× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,577.0 | 2,171.2 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,499.9 | 1,700.0 | 4.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,312.1 | 4,830.1 | 4.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,131.2 | 5,005.5 | 4.42× faster |
| Output reuse: greater equal | 8 × 3, float64 | 652.5 | 147.5 | 4.42× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,303.9 | 294.5 | 4.43× faster |
| squared length | 128 values, stepped bool | 365.2 | 82.5 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 364.1 | 82.0 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 781.3 | 176.0 | 4.44× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,943.7 | 1,787.5 | 4.44× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,296.5 | 2,091.7 | 4.44× faster |
| Output reuse: less | 8 × 3, float64 | 657.3 | 147.7 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,213.3 | 272.7 | 4.45× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 354.7 | 79.7 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| integer operator.greater equal | 3 elements, int64 | 478.7 | 107.4 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,229.3 | 275.8 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 788.2 | 176.8 | 4.46× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 362.5 | 81.3 | 4.46× faster |
| integer operator.bitwise or | 3 elements, int64 | 488.7 | 109.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.1 | 1,500.0 | 4.47× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 766.8 | 171.6 | 4.47× faster |
| integer true divide | 3 elements, int64 | 1,006.8 | 225.2 | 4.47× faster |
| integer operator.bitwise and | 3 elements, int64 | 508.1 | 113.6 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,241.4 | 277.3 | 4.48× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 350.0 | 78.1 | 4.48× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 599,360.0 | 133,756.2 | 4.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,700.0 | 5,500.0 | 4.49× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,162.1 | 258.4 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.1 | 5,000.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,353.9 | 300.8 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,165.6 | 923.8 | 4.51× faster |
| copy | 1,024 elements | 933.5 | 207.0 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,223.8 | 271.1 | 4.51× faster |
| Output reuse: equal | 8 × 3, float64 | 684.5 | 151.5 | 4.52× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,388.8 | 1,855.2 | 4.52× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,251.6 | 276.6 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.9 | 311.7 | 4.53× faster |
| integer divide | 3 elements, int64 | 1,009.4 | 222.9 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,699.9 | 1,700.0 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,387.5 | 306.2 | 4.53× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,992.5 | 1,763.8 | 4.53× faster |
| ravel multi index | 3 elements | 1,225.0 | 270.3 | 4.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,003.1 | 1,324.2 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 650.0 | 4.54× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,208.3 | 1,588.2 | 4.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.1 | 5,000.0 | 4.54× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,697.3 | 593.7 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| interp | 3 elements | 1,106.7 | 243.3 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,228.1 | 269.9 | 4.55× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 348.4 | 76.6 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 488,484.5 | 107,150.2 | 4.56× faster |
| integer positive | 1,024 elements, int64 | 889.6 | 195.0 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,236.7 | 271.1 | 4.56× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 487,359.7 | 106,716.5 | 4.57× faster |
| trace | 32 × 32 | 1,483.3 | 324.7 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,021.5 | 1,315.6 | 4.58× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,699.9 | 1,900.0 | 4.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 631,630.5 | 137,851.8 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,225.0 | 267.2 | 4.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,699.9 | 4,950.0 | 4.59× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,278.0 | 2,023.0 | 4.59× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,340.8 | 2,035.5 | 4.59× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 24,757.6 | 5,394.3 | 4.59× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 780.3 | 169.9 | 4.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,499.9 | 4,900.0 | 4.59× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,958.2 | 1,733.0 | 4.59× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 66,398.0 | 14,458.2 | 4.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,603.9 | 349.2 | 4.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,257.0 | 273.4 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,484.5 | 322.3 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 1,400.0 | 4.61× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,416.0 | 1,391.5 | 4.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,150.0 | 900.0 | 4.61× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 412,625.0 | 89,464.2 | 4.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.5 | 244.5 | 4.62× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,235.5 | 2,432.3 | 4.62× faster |
| integer operator.subtract | 3 elements, int64 | 489.0 | 105.8 | 4.62× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,229.3 | 1,778.5 | 4.63× faster |
| copysign | 1,024 elements | 3,030.8 | 655.0 | 4.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,634.0 | 353.1 | 4.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,396.5 | 301.6 | 4.63× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 766.3 | 165.5 | 4.63× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,529.3 | 1,409.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,546.1 | 1,410.2 | 4.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,382.4 | 297.7 | 4.64× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,501.0 | 2,044.0 | 4.65× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,355.7 | 291.5 | 4.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,389.5 | 298.4 | 4.66× faster |
| around | 1,024 elements | 1,756.5 | 377.2 | 4.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,287.9 | 920.3 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 300.0 | 4.67× faster |
| integer operator.multiply | 3 elements, int64 | 485.0 | 103.9 | 4.67× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 412,946.0 | 88,421.8 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,147.3 | 673.4 | 4.67× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,913.8 | 1,692.5 | 4.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,260.5 | 269.5 | 4.68× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,974.3 | 1,702.5 | 4.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,512.7 | 322.5 | 4.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.8 | 282.0 | 4.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,151.6 | 245.3 | 4.69× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,499.8 | 1,597.0 | 4.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,501.5 | 319.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,299.9 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,299.9 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.1 | 1,400.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.1 | 1,400.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,599.9 | 1,400.0 | 4.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,700.0 | 4,600.0 | 4.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,209.0 | 2,374.0 | 4.72× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 904,503.3 | 191,562.5 | 4.72× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 469,766.8 | 99,424.3 | 4.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| determinant | 32 × 32 | 10,516.0 | 2,222.9 | 4.73× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 147,368.0 | 31,131.3 | 4.73× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,426.0 | 723.5 | 4.74× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 19,780.2 | 4,176.5 | 4.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,800.0 | 4,600.0 | 4.74× faster |
| arange: float dtype | 576 elements | 866.0 | 182.5 | 4.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 949.9 | 200.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,800.0 | 4,800.0 | 4.75× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,484.0 | 312.0 | 4.76× faster |
| full like | 3 elements | 1,104.8 | 231.8 | 4.77× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,193.0 | 669.8 | 4.77× faster |
| Output reuse: mean | 512 × 3, float64 | 10,217.8 | 2,135.7 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.1 | 1,400.0 | 4.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,285.5 | 2,356.7 | 4.79× faster |
| round | 1,024 elements | 1,635.1 | 341.1 | 4.79× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 19,949.1 | 4,158.8 | 4.80× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,600.0 | 2,000.0 | 4.80× faster |
| integer operator.equal | 3 elements, int64 | 497.4 | 103.5 | 4.81× faster |
| all | 1,024 elements | 3,226.3 | 670.9 | 4.81× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,777.7 | 2,239.5 | 4.81× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,350.0 | 2,148.0 | 4.82× faster |
| operator.xor | 1,024 elements | 1,241.0 | 257.4 | 4.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,510.0 | 2,180.0 | 4.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,199.9 | 1,700.0 | 4.82× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,750.0 | 570.0 | 4.82× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,617.2 | 334.8 | 4.83× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 147,470.2 | 30,523.0 | 4.83× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,702.3 | 4,491.4 | 4.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| vecdot | 3 elements | 887.2 | 183.5 | 4.84× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,519.1 | 314.1 | 4.84× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,233.0 | 2,114.3 | 4.84× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 1,900.0 | 4.84× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 147,834.0 | 30,455.3 | 4.85× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,517.2 | 312.5 | 4.85× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,634.0 | 4,454.3 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.1 | 1,400.0 | 4.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,622.7 | 333.6 | 4.86× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,450.0 | 1,120.0 | 4.87× faster |
| unique: return index | 512 elements | 15,575.0 | 3,200.0 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,221.5 | 661.7 | 4.87× faster |
| Column-major output: add | 128 × 256, int64, transposed | 18,822.8 | 3,862.1 | 4.87× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 365.6 | 75.0 | 4.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,650.0 | 1,978.0 | 4.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,363.7 | 893.7 | 4.88× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 570,092.2 | 116,751.0 | 4.88× faster |
| flatnonzero | 1,024 elements | 5,085.8 | 1,041.5 | 4.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| prod | 1,024 elements | 2,459.0 | 501.8 | 4.90× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,489.0 | 303.7 | 4.90× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 674,477.8 | 137,581.3 | 4.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,750.0 | 560.0 | 4.91× faster |
| full | 3 elements | 868.7 | 176.8 | 4.92× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,805.8 | 570.5 | 4.92× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 388,429.5 | 78,959.5 | 4.92× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,085.0 | 2,050.0 | 4.92× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,574.5 | 4,381.7 | 4.92× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,524.0 | 309.5 | 4.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 567,315.5 | 115,124.0 | 4.93× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,575.0 | 1,740.0 | 4.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.1 | 1,400.0 | 4.93× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,267.6 | 257.0 | 4.93× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,069.5 | 1,837.3 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.1 | 1,600.0 | 4.94× faster |
| linalg.det | 32 × 32 | 11,822.0 | 2,389.1 | 4.95× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 147,383.5 | 29,763.0 | 4.95× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,494.0 | 503.3 | 4.96× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,347.7 | 2,082.8 | 4.97× faster |
| trace | 1 × 3 | 1,471.7 | 295.7 | 4.98× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,094.5 | 1,626.5 | 4.98× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,221.5 | 3,861.0 | 4.98× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 585,178.8 | 117,516.5 | 4.98× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 153,829.2 | 30,833.0 | 4.99× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 155,718.0 | 31,160.3 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,499.9 | 700.0 | 5.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,000.0 | 5.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,100.0 | 820.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,519.5 | 303.0 | 5.01× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,323.0 | 3,850.3 | 5.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,138.7 | 1,222.3 | 5.02× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,263.7 | 251.6 | 5.02× faster |
| moveaxis | 16 × 64 | 2,405.5 | 478.2 | 5.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,650.0 | 4,500.0 | 5.03× faster |
| searchsorted | 1,024 elements | 14,963.2 | 2,971.0 | 5.04× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 20,038.1 | 3,978.6 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,195.0 | 1,030.0 | 5.04× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 73,124.5 | 14,479.2 | 5.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,245.0 | 840.0 | 5.05× faster |
| full like | 1,024 elements | 1,437.0 | 284.0 | 5.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,373.0 | 1,259.4 | 5.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,457.8 | 1,077.3 | 5.07× faster |
| matmul | 3 elements | 926.7 | 182.7 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 649.9 | 5.08× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 612,477.0 | 120,578.5 | 5.08× faster |
| integer operator.positive | 1,024 elements, int64 | 926.3 | 182.0 | 5.09× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| fabs | 1,024 elements | 2,554.8 | 501.8 | 5.09× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 479,858.0 | 94,240.5 | 5.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,900.0 | 4,300.0 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,959.4 | 580.9 | 5.09× faster |
| full | 1,024 elements | 1,154.3 | 226.5 | 5.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,567.6 | 896.1 | 5.10× faster |
| nonzero | 1,024 elements | 4,774.0 | 936.5 | 5.10× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,932.8 | 1,751.2 | 5.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,000.0 | 4,900.0 | 5.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,464.1 | 482.8 | 5.10× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 560,050.7 | 109,480.8 | 5.12× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 481,254.5 | 93,908.7 | 5.12× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 91,604.3 | 17,865.0 | 5.13× faster |
| moveaxis | 1 × 3 | 2,416.5 | 470.8 | 5.13× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 560,418.0 | 109,162.3 | 5.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,181.2 | 230.1 | 5.13× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,600.0 | 4,400.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,599.9 | 700.0 | 5.14× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 92,432.8 | 17,963.2 | 5.15× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,818.5 | 1,518.5 | 5.15× faster |
| Output reuse: hypot | 8 × 3, float64 | 734.0 | 142.5 | 5.15× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 568,289.3 | 110,264.2 | 5.15× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,091.5 | 211.7 | 5.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,902.0 | 1,144.5 | 5.16× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 721.5 | 139.7 | 5.16× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,957.8 | 1,541.3 | 5.16× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,099.9 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,099.9 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,868.5 | 1,522.5 | 5.17× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,944.7 | 1,535.8 | 5.17× faster |
| stack | 1,024 elements | 3,312.3 | 639.8 | 5.18× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,290.8 | 1,789.7 | 5.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 643,130.5 | 123,507.0 | 5.21× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,298.8 | 1,395.5 | 5.23× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,855.3 | 1,496.8 | 5.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,955.5 | 372.5 | 5.25× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,534.3 | 2,005.0 | 5.25× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,943.8 | 1,511.5 | 5.26× faster |
| broadcast shapes | 1,024 elements | 1,330.0 | 252.8 | 5.26× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,022.0 | 1,711.5 | 5.27× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,936.5 | 1,504.7 | 5.27× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,570.7 | 1,624.8 | 5.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,250.0 | 5.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,923.0 | 1,121.0 | 5.28× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,395.0 | 1,020.0 | 5.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,110.5 | 1,153.5 | 5.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,968.8 | 1,504.0 | 5.30× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,203.3 | 13,812.5 | 5.30× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,098.0 | 1,525.0 | 5.31× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 227,489.2 | 42,788.0 | 5.32× faster |
| hstack | 1,024 elements | 2,498.2 | 469.6 | 5.32× faster |
| where | 3 elements | 1,027.6 | 192.9 | 5.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,989.8 | 1,124.2 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,447.0 | 10,748.7 | 5.34× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,650.5 | 1,618.3 | 5.35× faster |
| broadcast shapes | 3 elements | 1,375.2 | 257.2 | 5.35× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,070.0 | 573.5 | 5.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,793.4 | 334.8 | 5.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 1,200.0 | 5.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Array protocol: repr | 1,024 int64 elements | 33,984.0 | 6,321.6 | 5.38× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 670,340.7 | 124,572.8 | 5.38× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 638,989.8 | 118,331.5 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,939.7 | 1,466.2 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,833.8 | 522.5 | 5.42× faster |
| hypot | 1,024 elements | 5,429.3 | 1,000.3 | 5.43× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,949.2 | 1,464.0 | 5.43× faster |
| searchsorted | 3 elements | 1,073.3 | 197.5 | 5.43× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,443.4 | 817.2 | 5.44× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 751.5 | 138.0 | 5.45× faster |
| indices | 32 × 32 | 4,169.3 | 764.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,550.0 | 1,200.0 | 5.46× faster |
| Array method: mean | 1,024 elements | 2,829.0 | 517.0 | 5.47× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 138.7 | 5.48× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 16,038.5 | 2,923.5 | 5.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,024.6 | 4,012.1 | 5.49× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,448.3 | 1,538.8 | 5.49× faster |
| repeat | 3 elements | 1,042.7 | 189.8 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,599.9 | 1,200.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,653.8 | 1,572.8 | 5.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,090.0 | 560.0 | 5.52× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,634.5 | 1,377.5 | 5.54× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,000.5 | 1,080.7 | 5.55× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 27,095.5 | 4,868.2 | 5.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,026.2 | 3,957.4 | 5.57× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,200.0 | 2,550.0 | 5.57× faster |
| meshgrid | two 32-element vectors | 14,503.0 | 2,600.0 | 5.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,145.0 | 1,460.0 | 5.58× faster |
| Arguments: index range | 512 × 3, float64 | 30,380.0 | 5,445.0 | 5.58× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,823.5 | 506.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,699.9 | 1,200.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,201.2 | 3,970.3 | 5.59× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,713.0 | 1,200.5 | 5.59× faster |
| Output reuse: right shift | 8 × 3, int64 | 745.3 | 133.3 | 5.59× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,799.9 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,061.7 | 1,972.8 | 5.61× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 21,121.4 | 3,758.8 | 5.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,069.5 | 1,968.8 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,119.1 | 3,933.6 | 5.62× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 785.0 | 139.5 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,234.8 | 3,950.0 | 5.63× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 6,004.2 | 1,066.0 | 5.63× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,119.8 | 1,973.2 | 5.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,616.8 | 1,171.9 | 5.65× faster |
| integer operator.true divide | 3 elements, int64 | 1,049.0 | 185.7 | 5.65× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,489.8 | 1,500.5 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,799.9 | 1,200.0 | 5.67× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 2,100.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,199.2 | 3,915.6 | 5.67× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,112,015.2 | 195,874.5 | 5.68× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,115.0 | 1,952.5 | 5.69× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 2,500.0 | 5.72× faster |
| fromiter | 1,024 elements | 18,106.0 | 3,151.5 | 5.75× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,093.8 | 1,060.0 | 5.75× faster |
| broadcast to | 3 elements | 2,396.7 | 416.2 | 5.76× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,889.5 | 1,369.5 | 5.76× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,638.7 | 457.0 | 5.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,115.0 | 12,480.0 | 5.78× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 756.2 | 130.5 | 5.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,020.3 | 693.7 | 5.80× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,145.5 | 1,404.7 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 21,036.6 | 3,626.6 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,671.1 | 460.2 | 5.80× faster |
| left shift | 1,024 elements | 1,634.2 | 281.2 | 5.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,300.0 | 1,600.0 | 5.81× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,684.8 | 80,460.5 | 5.81× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 156,609.2 | 26,923.3 | 5.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,900.1 | 1,700.0 | 5.82× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 741.3 | 127.2 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,499.9 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 540,790.0 | 92,690.3 | 5.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,164.5 | 884.4 | 5.84× faster |
| broadcast to | 1,024 elements | 2,433.0 | 416.5 | 5.84× faster |
| integer operator.matmul | 3 elements, int64 | 982.8 | 168.2 | 5.84× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,983.0 | 1,022.7 | 5.85× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,743.7 | 1,323.0 | 5.85× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 548,364.5 | 93,420.8 | 5.87× faster |
| argmax | 3 elements | 1,043.5 | 177.8 | 5.87× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,337.8 | 1,415.0 | 5.89× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,825.0 | 12,350.0 | 5.90× faster |
| interp | 1,024 elements | 8,247.5 | 1,398.0 | 5.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| Arguments: index range | 8 × 3, float64 | 2,493.7 | 422.0 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,700.1 | 1,300.0 | 5.92× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,450.0 | 2,100.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.1 | 1,700.0 | 5.94× faster |
| Arguments: stack axis | 512 × 3, float64 | 7,250.0 | 1,220.0 | 5.94× faster |
| 2D vector cross product | pre-existing rows | 473.3 | 79.6 | 5.95× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 180,063.5 | 30,207.0 | 5.96× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,511.2 | 1,426.8 | 5.97× faster |
| Output reuse: left shift | 8 × 3, int64 | 781.5 | 131.0 | 5.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,107.4 | 687.5 | 5.97× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 399,122.8 | 66,706.7 | 5.98× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,635.0 | 11,130.0 | 5.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.1 | 1,100.0 | 6.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 600.0 | 6.00× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,526.5 | 1,417.0 | 6.02× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,070.5 | 1,006.7 | 6.03× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,187,504.3 | 196,632.7 | 6.04× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,349.6 | 223.4 | 6.04× faster |
| sum | 1,024 elements | 1,680.3 | 277.8 | 6.05× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,948.0 | 1,313.0 | 6.05× faster |
| argsort | 3 elements, non-monotonic | 1,354.8 | 223.7 | 6.05× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,298.5 | 1,040.0 | 6.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,750.0 | 2,600.0 | 6.06× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,575.0 | 10,825.0 | 6.06× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,630.5 | 2,084.5 | 6.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 1,600.0 | 6.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,153.9 | 685.2 | 6.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 538,227.2 | 88,750.5 | 6.06× faster |
| array | 1,024 elements | 35,240.0 | 5,807.6 | 6.07× faster |
| take | 3 elements | 1,130.0 | 186.0 | 6.08× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,604.7 | 921.9 | 6.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 461,200.8 | 75,543.0 | 6.11× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 448,581.7 | 73,432.0 | 6.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,096.3 | 506.8 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,900.0 | 2,600.0 | 6.12× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,966.2 | 1,299.8 | 6.13× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,031,590.8 | 168,283.5 | 6.13× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 538,609.0 | 87,766.0 | 6.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 451,659.2 | 73,529.0 | 6.14× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 688.5 | 112.0 | 6.15× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 465,969.7 | 75,798.5 | 6.15× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,107.3 | 1,643.0 | 6.15× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,353.5 | 219.5 | 6.17× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,502.0 | 1,378.0 | 6.17× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,241.8 | 363.3 | 6.17× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,068.0 | 1,306.5 | 6.18× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,090.0 | 500.0 | 6.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,698.8 | 921.1 | 6.19× faster |
| logical and: int64 / int scalar first | 576 elements | 2,206.0 | 356.5 | 6.19× faster |
| Output reuse: radians | 512 × 3, float64 | 2,621.0 | 423.5 | 6.19× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,099.9 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| zeros like: dtype=bool | 8 elements | 1,240.0 | 200.0 | 6.20× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,500.0 | 2,500.0 | 6.20× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 2,500.0 | 6.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: fromiter count | 512 Python integers | 10,050.0 | 1,620.0 | 6.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,603.1 | 1,064.1 | 6.21× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 413,210.7 | 66,471.2 | 6.22× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,550.0 | 2,500.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| ravel multi index | 1,024 elements | 6,418.5 | 1,030.5 | 6.23× faster |
| Arguments: unique equal nan | 512 elements | 15,575.0 | 2,500.0 | 6.23× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,786.7 | 286.7 | 6.23× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 10,054.0 | 1,612.5 | 6.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 2,499.9 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,673.0 | 268.0 | 6.24× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,298.0 | 367.7 | 6.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,750.0 | 600.0 | 6.25× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,713.5 | 1,873.7 | 6.25× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,070.0 | 1,288.5 | 6.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,048.4 | 486.7 | 6.26× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,563.7 | 1,206.8 | 6.27× faster |
| argmin | 3 elements | 1,147.3 | 182.7 | 6.28× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,464.5 | 1,346.7 | 6.29× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,601.7 | 2,003.5 | 6.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| logical and: int64 / int scalar | 576 elements | 2,222.5 | 352.8 | 6.30× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,296.8 | 523.0 | 6.30× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,030.0 | 480.0 | 6.31× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,796.5 | 284.4 | 6.32× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,038,395.7 | 164,373.0 | 6.32× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 17,067.1 | 2,697.5 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,819.1 | 287.5 | 6.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,799.9 | 600.0 | 6.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,621.5 | 729.3 | 6.34× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,070.3 | 484.5 | 6.34× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,474.8 | 704.0 | 6.36× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,697.3 | 1,209.2 | 6.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,077.5 | 1,268.8 | 6.37× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,050.2 | 948.7 | 6.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 508,207.0 | 79,324.2 | 6.41× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,825.5 | 596.7 | 6.41× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,664.0 | 2,129.5 | 6.42× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 507,918.3 | 79,090.8 | 6.42× faster |
| operator.right shift | 1,024 elements | 2,038.0 | 316.2 | 6.44× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,071.0 | 1,249.8 | 6.46× faster |
| right shift | 1,024 elements | 2,142.5 | 331.2 | 6.47× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,600.0 | 3,800.0 | 6.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 626,502.3 | 96,659.7 | 6.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,000.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 9,706.5 | 1,492.5 | 6.50× faster |
| operator.left shift | 1,024 elements | 1,666.1 | 256.1 | 6.51× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,217.2 | 955.2 | 6.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 603,668.7 | 92,524.2 | 6.52× faster |
| zeros like: dtype=int | 8 elements | 1,240.0 | 190.0 | 6.53× faster |
| Output reuse: stack | 512 × 3, float64 | 7,414.0 | 1,133.8 | 6.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 7,525.0 | 1,150.0 | 6.54× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 17,747.1 | 2,711.7 | 6.54× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,570.2 | 1,308.8 | 6.55× faster |
| Output reuse: stack | 8 × 3, float64 | 2,857.5 | 435.0 | 6.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 2,600.0 | 6.58× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,345.5 | 660.5 | 6.58× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 609,198.7 | 92,585.7 | 6.58× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 200.0 | 6.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 1,500.0 | 6.60× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,740.0 | 2,080.0 | 6.61× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,650.0 | 1,005.0 | 6.62× faster |
| expand dims | 1,024 elements | 1,530.2 | 231.0 | 6.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,180.9 | 328.9 | 6.63× faster |
| zeros like: dtype=float | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,250.0 | 2,600.0 | 6.63× faster |
| zeros like: dtype=int | 512 elements | 1,460.0 | 220.0 | 6.64× faster |
| expand dims | 3 elements | 1,523.5 | 229.5 | 6.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,000.1 | 1,500.0 | 6.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 450.0 | 6.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,000.0 | 1,500.0 | 6.67× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 605,269.0 | 90,694.5 | 6.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,660.0 | 4,140.0 | 6.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,216.8 | 779.7 | 6.69× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,705.0 | 1,000.0 | 6.70× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 460,026.5 | 68,593.0 | 6.71× faster |
| ones | 1,024 elements | 1,210.1 | 180.1 | 6.72× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,796.5 | 1,160.0 | 6.72× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 458,887.8 | 68,219.0 | 6.73× faster |
| take | 1,024 elements | 4,614.7 | 685.7 | 6.73× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,500.0 | 2,600.0 | 6.73× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 681,780.5 | 101,120.2 | 6.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,699.9 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| stack | 3 elements | 2,541.9 | 376.4 | 6.75× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 462,728.0 | 68,487.7 | 6.76× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 899,151.3 | 132,865.3 | 6.77× faster |
| around | 3 elements | 1,236.5 | 182.5 | 6.78× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,300.0 | 2,700.0 | 6.78× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 461,642.5 | 68,048.3 | 6.78× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 357,891.8 | 52,698.0 | 6.79× faster |
| Array method: sum | 3 elements | 659.2 | 97.0 | 6.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 343,486.8 | 50,457.2 | 6.81× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 903,674.0 | 132,564.3 | 6.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,625.0 | 971.1 | 6.82× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 914,064.7 | 133,750.5 | 6.83× faster |
| operator.matmul | 3 elements | 948.5 | 138.2 | 6.86× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 342,499.3 | 49,860.7 | 6.87× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,617.8 | 235.5 | 6.87× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 357,894.5 | 52,091.2 | 6.87× faster |
| Array method: mean | 3 elements | 2,359.0 | 343.2 | 6.87× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,422.7 | 934.3 | 6.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,190.0 | 2,060.0 | 6.89× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| deg2rad | 1,024 elements | 2,067.0 | 300.0 | 6.89× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 500.0 | 6.90× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,271.5 | 1,198.5 | 6.90× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,769.7 | 1,121.0 | 6.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,099.9 | 2,899.9 | 6.93× faster |
| random.randint | 1,024 elements | 12,570.7 | 1,813.3 | 6.93× faster |
| meshgrid | two 3-element vectors | 12,753.2 | 1,834.0 | 6.95× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,845.0 | 2,710.0 | 6.95× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,699.9 | 2,399.9 | 6.96× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,945.0 | 1,710.0 | 6.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 764.1 | 109.4 | 6.99× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 764.8 | 109.4 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,600.0 | 3,800.0 | 7.00× faster |
| zeros like: dtype=float | 512 elements | 1,470.0 | 210.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| Output reuse: prod | 512 × 3, float64 | 6,535.0 | 933.5 | 7.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 767.2 | 109.4 | 7.01× faster |
| radians | 1,024 elements | 2,034.0 | 289.7 | 7.02× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,733.2 | 246.9 | 7.02× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,380.0 | 480.0 | 7.04× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,755.1 | 248.4 | 7.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,900.0 | 1,400.0 | 7.07× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 478,556.7 | 67,657.5 | 7.07× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 13,796.7 | 1,944.5 | 7.10× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 765.6 | 107.8 | 7.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 450,819.2 | 63,138.0 | 7.14× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,751.5 | 1,085.3 | 7.14× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 765.6 | 107.0 | 7.15× faster |
| argwhere | 1,024 elements | 7,968.3 | 1,113.5 | 7.16× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,809.0 | 1,091.3 | 7.16× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,987.8 | 836.5 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,048.7 | 1,820.2 | 7.17× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,571.3 | 219.0 | 7.17× faster |
| cos | 1,024 elements | 4,330.4 | 602.4 | 7.19× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 764.1 | 106.3 | 7.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,300.0 | 2,400.0 | 7.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,258.6 | 313.3 | 7.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,455.5 | 889.8 | 7.25× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 17,597.7 | 2,420.8 | 7.27× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,354.7 | 871.2 | 7.29× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,322.5 | 1,826.0 | 7.30× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 465,094.8 | 63,604.0 | 7.31× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,965.8 | 815.8 | 7.31× faster |
| split | 1,024 elements | 8,131.5 | 1,110.8 | 7.32× faster |
| sin | 1,024 elements | 4,326.8 | 589.9 | 7.33× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,054.0 | 1,914.5 | 7.34× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,966.0 | 1,082.5 | 7.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,830.0 | 520.0 | 7.37× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,318.7 | 1,128.8 | 7.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.37× faster |
| indices | 2 × 2 | 2,656.5 | 360.0 | 7.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,731.0 | 1,854.5 | 7.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,185.0 | 700.0 | 7.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,450.0 | 600.0 | 7.42× faster |
| array split | 1,024 elements | 7,355.5 | 990.7 | 7.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,960.8 | 1,072.3 | 7.42× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,132.5 | 286.5 | 7.44× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 475,082.2 | 63,722.5 | 7.46× faster |
| Output reuse: floor divide | 512 × 3, float64 | 22,789.0 | 3,055.5 | 7.46× faster |
| inner | 3 elements | 1,026.7 | 137.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 399.9 | 7.50× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 1,005,646.7 | 133,945.0 | 7.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,234.4 | 1,094.5 | 7.52× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,140.0 | 550.0 | 7.53× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,792.0 | 3,426.0 | 7.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,244.1 | 1,094.9 | 7.53× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 2,415.0 | 320.0 | 7.55× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 342,609.2 | 45,112.8 | 7.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,980.3 | 1,050.5 | 7.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,799.9 | 500.0 | 7.60× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,518.8 | 857.7 | 7.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,050.0 | 2,900.0 | 7.60× faster |
| Array method: any | 1,024 elements | 2,913.3 | 382.5 | 7.62× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 340,312.0 | 44,608.7 | 7.63× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 9,540.0 | 1,250.0 | 7.63× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,970.0 | 520.0 | 7.63× faster |
| split | 3 elements | 7,312.7 | 957.8 | 7.64× faster |
| Arguments: interp period | 8 elements | 11,429.8 | 1,489.7 | 7.67× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 342,342.2 | 44,583.3 | 7.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,455.0 | 710.0 | 7.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,050.1 | 3,000.0 | 7.68× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 782,828.0 | 100,948.8 | 7.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,850.0 | 625.0 | 7.76× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,003.0 | 258.0 | 7.76× faster |
| Output reuse: amax | 8 × 3, float64 | 2,346.0 | 302.0 | 7.77× faster |
| array split | 3 elements | 6,447.0 | 828.8 | 7.78× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,790.0 | 230.0 | 7.78× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,069.8 | 1,807.0 | 7.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,160.5 | 1,046.5 | 7.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,996.1 | 1,793.4 | 7.80× faster |
| Output reuse: std | 512 × 3, float64 | 29,075.5 | 3,708.0 | 7.84× faster |
| ones like | 1,024 elements | 1,721.8 | 219.5 | 7.84× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 488,116.0 | 61,988.0 | 7.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| zeros like | 1,024 elements | 1,392.7 | 176.4 | 7.90× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,134,183.7 | 143,611.5 | 7.90× faster |
| round | 3 elements | 1,143.0 | 144.5 | 7.91× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,808.6 | 354.7 | 7.92× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,938.3 | 2,012.7 | 7.92× faster |
| ones like | 3 elements | 1,303.3 | 164.5 | 7.92× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,890.0 | 490.0 | 7.94× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 340,612.5 | 42,777.8 | 7.96× faster |
| Output reuse: amin | 8 × 3, float64 | 2,347.3 | 294.5 | 7.97× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,199.9 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,820.0 | 850.0 | 8.02× faster |
| Arguments: take clip | 512 × 3, float64 | 6,700.0 | 835.0 | 8.02× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,032.3 | 1,748.2 | 8.03× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 802,714.5 | 99,978.8 | 8.03× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 488,885.2 | 60,822.0 | 8.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,905.0 | 610.0 | 8.04× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,810.3 | 596.5 | 8.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,200.0 | 3,000.0 | 8.07× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 501,806.2 | 62,030.3 | 8.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,200.0 | 890.0 | 8.09× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 668,573.3 | 82,096.0 | 8.14× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 452,345.0 | 55,299.5 | 8.18× faster |
| cumsum | 3 elements | 1,584.7 | 193.5 | 8.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,400.0 | 3,100.0 | 8.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,000.0 | 8.20× faster |
| Output reuse: round | 8 × 3, float64 | 1,076.5 | 131.2 | 8.20× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,008.5 | 2,680.5 | 8.21× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 455,650.5 | 55,237.3 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 503,054.2 | 60,881.5 | 8.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,041.0 | 1,698.8 | 8.27× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 457,129.0 | 55,247.0 | 8.27× faster |
| Arguments: std correction | 512 × 3, float64 | 28,345.0 | 3,420.0 | 8.29× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 458,583.3 | 55,325.7 | 8.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 5,035.0 | 605.0 | 8.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,130.0 | 254.8 | 8.36× faster |
| prod | 3 elements | 1,359.8 | 162.2 | 8.38× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 17,783.0 | 2,120.8 | 8.39× faster |
| ones | 3 elements | 931.3 | 110.6 | 8.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 700.0 | 8.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 600.0 | 8.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,940.0 | 580.0 | 8.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 337,930.0 | 39,520.0 | 8.55× faster |
| Output reuse: var | 512 × 3, float64 | 28,079.5 | 3,268.7 | 8.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,340.0 | 3,410.0 | 8.60× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,986.5 | 346.5 | 8.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,096.2 | 242.5 | 8.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,599.9 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 600.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,099,898.5 | 126,873.0 | 8.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 979,121.7 | 112,925.0 | 8.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,350.0 | 500.0 | 8.70× faster |
| isneginf | 3 elements | 1,560.0 | 179.3 | 8.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,099.9 | 699.9 | 8.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 27,411.2 | 3,130.7 | 8.76× faster |
| mean | 1,024 elements | 3,157.5 | 360.5 | 8.76× faster |
| clip | 3 elements | 2,075.6 | 236.4 | 8.78× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,921.5 | 901.7 | 8.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| Output reuse: sum | 8 × 3, float64 | 2,112.7 | 240.0 | 8.80× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,068.5 | 915.5 | 8.81× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,308.5 | 375.2 | 8.82× faster |
| linspace | 1,024 elements | 6,174.2 | 700.1 | 8.82× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,952.0 | 221.2 | 8.82× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,030.0 | 570.0 | 8.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,712.2 | 872.7 | 8.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 700.0 | 8.86× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 787,107.2 | 88,860.0 | 8.86× faster |
| tile | 1,024 elements | 3,235.2 | 364.7 | 8.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,721.8 | 869.0 | 8.89× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 957,358.7 | 107,564.0 | 8.90× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 789,944.0 | 88,711.5 | 8.90× faster |
| repeat | 1,024 elements | 6,718.2 | 751.8 | 8.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,150.0 | 800.0 | 8.94× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,920.0 | 550.0 | 8.95× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,700.0 | 190.0 | 8.95× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 847,506.5 | 94,507.2 | 8.97× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 846,580.3 | 94,317.8 | 8.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| dot | 3 elements | 709.6 | 78.5 | 9.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 800.0 | 9.06× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,788.7 | 1,297.5 | 9.09× faster |
| 3D vector dot product | pre-existing rows | 711.2 | 78.2 | 9.09× faster |
| linspace: dtype=int64 | 8 samples | 6,575.0 | 720.0 | 9.13× faster |
| hstack | 3 elements | 1,707.0 | 186.8 | 9.14× faster |
| 2D vector dot product | pre-existing rows | 702.2 | 76.8 | 9.14× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,575.0 | 3,450.0 | 9.15× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 502,276.2 | 54,726.7 | 9.18× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,137,001.5 | 123,868.0 | 9.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,545.0 | 3,430.0 | 9.20× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,149.5 | 233.5 | 9.21× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,594.8 | 3,750.0 | 9.23× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,133,962.8 | 122,672.2 | 9.24× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.1 | 800.0 | 9.25× faster |
| diagflat | 32 elements | 5,329.2 | 574.7 | 9.27× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,027.2 | 1,403.0 | 9.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,850.0 | 3,430.0 | 9.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| Output reuse: prod | 8 × 3, float64 | 1,971.2 | 212.3 | 9.29× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 460,903.7 | 49,603.3 | 9.29× faster |
| outer | 3 elements | 2,237.5 | 240.5 | 9.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 470,444.0 | 50,418.5 | 9.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 474,273.5 | 50,639.0 | 9.37× faster |
| interp.periodic | 3 elements | 11,769.5 | 1,244.2 | 9.46× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,743.7 | 184.2 | 9.46× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| zeros like | 3 elements | 1,106.7 | 116.1 | 9.53× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 2,047.7 | 214.7 | 9.54× faster |
| random.uniform | 3 elements | 2,304.3 | 241.5 | 9.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,490.0 | 570.0 | 9.63× faster |
| ptp | 3 elements | 2,409.3 | 250.0 | 9.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,299.9 | 549.9 | 9.64× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 859,115.3 | 88,231.8 | 9.74× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,778.8 | 387.8 | 9.75× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 862,776.5 | 88,397.2 | 9.76× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,040.5 | 106.5 | 9.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 770.5 | 78.5 | 9.82× faster |
| unique: return index | 8 elements | 5,410.0 | 550.0 | 9.84× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,377.0 | 241.5 | 9.84× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,172.2 | 220.2 | 9.86× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 777.0 | 78.8 | 9.87× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,480.0 | 3,085.0 | 9.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,490.0 | 555.0 | 9.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,129.7 | 215.2 | 9.89× faster |
| linspace: dtype=float64 | 8 samples | 5,570.0 | 560.0 | 9.95× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,846.3 | 184.7 | 9.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.1 | 700.0 | 10.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 349.9 | 10.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,840.5 | 183.5 | 10.03× faster |
| Arguments: var correction | 512 × 3, float64 | 30,520.0 | 3,040.0 | 10.04× faster |
| tan | 1,024 elements | 6,366.7 | 633.9 | 10.04× faster |
| cumprod | 3 elements | 1,478.0 | 146.5 | 10.09× faster |
| squared length | 16,384 values, stepped bool | 8,042.7 | 794.7 | 10.12× faster |
| diagflat | 3 elements | 4,686.5 | 462.5 | 10.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,243.0 | 1,404.5 | 10.14× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,565.5 | 252.8 | 10.15× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,270.0 | 2,980.0 | 10.16× faster |
| std | 1,024 elements | 12,528.2 | 1,229.3 | 10.19× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,040.0 | 200.0 | 10.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 500.0 | 10.20× faster |
| any | 3 elements | 2,252.3 | 219.8 | 10.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,306.6 | 321.9 | 10.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,199.9 | 700.0 | 10.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,314.8 | 321.9 | 10.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| unique: axis=0, return counts | 512 × 2 | 221,800.0 | 21,335.0 | 10.40× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 16,666.8 | 1,599.5 | 10.42× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 465,257.2 | 44,579.0 | 10.44× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 446,135.8 | 42,532.3 | 10.49× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 300.0 | 10.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| amax | 3 elements | 1,287.4 | 122.5 | 10.51× faster |
| arccos | 1,024 elements | 6,714.4 | 638.7 | 10.51× faster |
| var | 1,024 elements | 12,183.7 | 1,156.8 | 10.53× faster |
| Output reuse: take | 512 × 3, float64 | 6,038.0 | 572.5 | 10.55× faster |
| amin | 3 elements | 1,317.2 | 123.5 | 10.66× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,760.0 | 540.0 | 10.67× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 446,469.3 | 41,592.5 | 10.73× faster |
| Output reuse: clip | 8 × 3, float64 | 2,163.0 | 201.0 | 10.76× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,250.0 | 5,030.0 | 10.79× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 449,070.5 | 41,572.2 | 10.80× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,036,306.5 | 95,922.8 | 10.80× faster |
| linspace: dtype=bool | 8 samples | 6,060.0 | 560.0 | 10.82× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,835.5 | 350.5 | 10.94× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,590.0 | 510.0 | 10.96× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,710.0 | 4,990.0 | 10.96× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,057,057.3 | 96,295.7 | 10.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 53,180.0 | 4,830.0 | 11.01× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,061,737.5 | 96,397.0 | 11.01× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,053,949.2 | 95,673.7 | 11.02× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,970.0 | 450.0 | 11.04× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,602.7 | 416.8 | 11.04× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,500.1 | 2,300.0 | 11.09× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,440.0 | 580.0 | 11.10× faster |
| nansum | 1,024 elements, finite/NaN | 9,704.0 | 872.5 | 11.12× faster |
| 3D vector squared length | pre-existing rows | 793.5 | 71.3 | 11.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,810.0 | 4,955.0 | 11.26× faster |
| squared length | 3 elements | 797.7 | 70.8 | 11.27× faster |
| unique: axis=0, return index | 512 × 2 | 238,630.0 | 21,170.0 | 11.27× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 2,300.0 | 11.30× faster |
| isposinf | 3 elements | 1,995.5 | 176.0 | 11.34× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,834.2 | 161.5 | 11.36× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,057.2 | 269.0 | 11.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,400.0 | 2,400.0 | 11.42× faster |
| Output reuse: all | 512 × 3, float64 | 9,633.8 | 843.8 | 11.42× faster |
| 2D vector squared length | pre-existing rows | 797.6 | 69.8 | 11.43× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 463,947.8 | 40,502.0 | 11.45× faster |
| Output reuse: all | 8 × 3, float64 | 2,308.7 | 200.8 | 11.50× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 479,719.5 | 41,627.3 | 11.52× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,000.0 | 4,500.0 | 11.56× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 56,865.0 | 4,910.0 | 11.58× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,900.1 | 2,150.0 | 11.58× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,015.0 | 5,000.0 | 11.60× faster |
| sum | 3 elements | 1,373.6 | 118.4 | 11.60× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,300.0 | 4,500.0 | 11.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,580.0 | 4,990.0 | 11.74× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 400.0 | 11.75× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 467,198.5 | 39,578.0 | 11.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,970.0 | 420.0 | 11.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,152.0 | 265.6 | 11.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,100.0 | 1,100.0 | 11.91× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 464,583.7 | 38,959.3 | 11.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,960.0 | 4,930.0 | 11.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 465,586.5 | 38,924.3 | 11.96× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,970.0 | 248.3 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 1,100.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,200.0 | 1,100.0 | 12.00× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,826.0 | 235.0 | 12.03× faster |
| Output reuse: take | 8 × 3, float64 | 1,900.7 | 157.8 | 12.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 468,405.8 | 38,736.2 | 12.09× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 478,729.3 | 39,513.7 | 12.12× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 262,920.0 | 21,605.0 | 12.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,450.1 | 1,100.0 | 12.23× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 507,292.8 | 41,435.8 | 12.24× faster |
| linspace: endpoint=False | 8 samples | 4,560.0 | 370.0 | 12.32× faster |
| Output reuse: any | 8 × 3, float64 | 2,400.0 | 194.0 | 12.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,539.7 | 123.5 | 12.47× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,690.7 | 215.5 | 12.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 400.0 | 12.50× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 809,255.3 | 64,486.5 | 12.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 300.0 | 12.67× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 803,820.7 | 63,348.0 | 12.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,000.0 | 1,100.0 | 12.73× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,610.5 | 204.0 | 12.80× faster |
| linspace: retstep=True | 8 samples | 5,120.0 | 400.0 | 12.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,150.0 | 1,100.0 | 12.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 664,007.5 | 50,829.5 | 13.06× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,650.7 | 279.0 | 13.09× faster |
| mean | 3 elements | 2,560.2 | 195.0 | 13.13× faster |
| Arguments: unique options | 512 elements | 43,155.0 | 3,280.0 | 13.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,576.6 | 345.3 | 13.25× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 767,457.0 | 57,892.5 | 13.26× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,065.0 | 530.0 | 13.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,605.5 | 344.5 | 13.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,760.0 | 205.0 | 13.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 400.0 | 13.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,785.9 | 1,241.0 | 13.53× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 687,375.2 | 50,784.0 | 13.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,752.7 | 1,237.5 | 13.54× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 737,204.7 | 53,477.0 | 13.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,899.9 | 500.0 | 13.80× faster |
| unravel index | 1,024 elements | 15,754.3 | 1,141.5 | 13.80× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 686,085.5 | 49,323.2 | 13.91× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,799.9 | 1,700.0 | 14.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,553.5 | 825.0 | 14.00× faster |
| tile | 3 elements | 2,714.0 | 192.8 | 14.08× faster |
| Array method: all | 3 elements | 1,349.9 | 95.3 | 14.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,612.5 | 254.2 | 14.21× faster |
| sum | 128 values, packed bool | 2,932.7 | 204.3 | 14.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,675.0 | 1,230.0 | 14.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 24,905.0 | 1,730.0 | 14.40× faster |
| any | 1,024 elements | 3,246.7 | 225.5 | 14.40× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,511.2 | 243.7 | 14.41× faster |
| random.seed | seed value | 1,472.2 | 102.0 | 14.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 23,955.0 | 1,655.0 | 14.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,560.7 | 245.7 | 14.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 23,855.0 | 1,640.0 | 14.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 4,156.6 | 282.8 | 14.70× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,258.7 | 628.0 | 14.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 450,832.5 | 30,376.0 | 14.84× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,050.0 | 3,900.0 | 14.88× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,303.0 | 154.0 | 14.95× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,960.0 | 1,730.0 | 15.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,360.2 | 887.9 | 15.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 849.9 | 15.06× faster |
| 2D vector distance | pre-existing rows | 2,007.1 | 131.8 | 15.23× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,878.0 | 121.8 | 15.43× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,700.1 | 1,600.0 | 15.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 3D vector distance | pre-existing rows | 2,077.4 | 134.0 | 15.51× faster |
| distance | 3 elements | 2,086.5 | 134.2 | 15.55× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,435.0 | 3,800.0 | 15.64× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,355.0 | 3,790.0 | 15.66× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,690.2 | 235.5 | 15.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,600.0 | 800.0 | 15.75× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 676,793.5 | 42,878.5 | 15.78× faster |
| 2D vector squared distance | pre-existing rows | 1,314.5 | 83.3 | 15.79× faster |
| argwhere | 3 elements | 2,392.2 | 151.4 | 15.80× faster |
| 3D vector squared distance | pre-existing rows | 1,313.5 | 83.1 | 15.80× faster |
| squared distance | 3 elements | 1,323.3 | 83.6 | 15.82× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,175.0 | 3,740.0 | 15.82× faster |
| linalg.norm | 3 elements | 1,388.3 | 87.6 | 15.85× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 194,871.8 | 12,183.2 | 16.00× faster |
| 3D vector length (norm) | pre-existing rows | 1,403.7 | 87.4 | 16.06× faster |
| 2D vector length (norm) | pre-existing rows | 1,401.0 | 87.2 | 16.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,950.0 | 800.0 | 16.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,499.9 | 400.0 | 16.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 900.0 | 16.33× faster |
| all | 3 elements | 2,392.9 | 146.3 | 16.36× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,145.0 | 1,899.5 | 16.40× faster |
| roll | 1,024 elements | 8,034.0 | 489.5 | 16.41× faster |
| determinant | 3 × 3 | 2,881.1 | 174.5 | 16.51× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 469,121.5 | 28,323.0 | 16.56× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 447,797.5 | 27,011.0 | 16.58× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 446,736.0 | 26,933.5 | 16.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 300.0 | 16.67× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 451,269.7 | 27,064.0 | 16.67× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 468,926.3 | 27,871.3 | 16.82× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 449,308.2 | 26,635.2 | 16.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,550.0 | 800.0 | 16.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 449,155.5 | 26,480.5 | 16.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,600.0 | 800.0 | 17.00× faster |
| in-place mod | 1,024 elements | 8,500.1 | 500.0 | 17.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,449.9 | 900.0 | 17.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,120.0 | 180.0 | 17.33× faster |
| random.randint | 3 elements | 5,287.0 | 305.0 | 17.33× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,645.0 | 210.0 | 17.36× faster |
| unique | 1,024 elements | 13,429.5 | 769.0 | 17.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,921.5 | 965.2 | 17.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,904.7 | 964.1 | 17.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,818.0 | 273.4 | 17.62× faster |
| linalg.det | 3 × 3 | 3,255.9 | 182.6 | 17.83× faster |
| roll | 3 elements | 7,186.8 | 391.0 | 18.38× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,252.3 | 231.3 | 18.39× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,720.0 | 361.0 | 18.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,783.2 | 254.7 | 18.78× faster |
| normalize | 3 elements | 2,239.5 | 118.4 | 18.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,400.0 | 600.0 | 19.00× faster |
| nanmin | 3 elements, finite/NaN | 3,121.0 | 163.0 | 19.15× faster |
| 3D vector normalization | pre-existing rows | 2,277.8 | 118.2 | 19.26× faster |
| nanmax | 3 elements, finite/NaN | 3,168.7 | 160.0 | 19.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,074.2 | 254.7 | 19.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 600.0 | 20.00× faster |
| 2D vector normalization | pre-existing rows | 2,296.0 | 114.5 | 20.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,250.4 | 211.7 | 20.08× faster |
| unique: return counts | 8 elements | 9,840.0 | 490.0 | 20.08× faster |
| Output reuse: any | 512 × 3, float64 | 9,083.3 | 441.5 | 20.57× faster |
| Output reuse: mean | 8 × 3, float64 | 4,743.3 | 229.2 | 20.69× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,660.0 | 3,450.0 | 20.77× faster |
| Output reuse: var | 8 × 3, float64 | 11,121.2 | 531.7 | 20.91× faster |
| linspace | 3 elements | 4,957.2 | 236.7 | 20.94× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 73,270.0 | 3,455.0 | 21.21× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,542.7 | 306.8 | 21.33× faster |
| coplanar: integer points | 576 elements | 37,404.2 | 1,724.3 | 21.69× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 600.0 | 21.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,100.0 | 600.0 | 21.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,750.0 | 2,450.0 | 22.35× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,328.8 | 283.0 | 22.36× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,745.0 | 2,420.0 | 22.62× faster |
| Output reuse: std | 8 × 3, float64 | 11,544.0 | 507.3 | 22.76× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,415.0 | 720.0 | 22.80× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 79,830.0 | 3,490.0 | 22.87× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,570.0 | 3,470.0 | 22.93× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,585.0 | 810.0 | 22.94× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,240.0 | 2,360.0 | 23.41× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,350.1 | 600.0 | 23.92× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,278.0 | 470.2 | 23.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 500.0 | 24.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,760.0 | 2,320.0 | 24.03× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,550.0 | 600.0 | 24.25× faster |
| allclose | 16 × 16, strided float64, broadcast column | 25,157.7 | 1,030.8 | 24.41× faster |
| Array protocol: contains | 3 int64 elements | 1,776.0 | 71.4 | 24.86× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 40,348.7 | 1,616.0 | 24.97× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,669.3 | 225.8 | 25.11× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,872.3 | 700.0 | 25.53× faster |
| Arguments: var correction | 8 × 3, float64 | 11,323.7 | 443.0 | 25.56× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,800.0 | 500.0 | 25.60× faster |
| Arguments: unique equal nan | 8 elements | 10,116.5 | 384.5 | 26.31× faster |
| Arguments: unique options | 8 elements | 18,724.2 | 710.5 | 26.35× faster |
| isclose | 16 × 16, strided float64, broadcast column | 22,489.8 | 846.3 | 26.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,544.2 | 167.5 | 27.13× faster |
| unique: return counts | 512 elements | 13,385.0 | 480.0 | 27.89× faster |
| nansum | 3 elements, finite/NaN | 4,467.5 | 154.3 | 28.96× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,867.7 | 397.0 | 29.89× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,028.7 | 360.5 | 30.59× faster |
| isclose | 16 × 16, strided int64, broadcast column | 23,622.5 | 766.0 | 30.84× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,529.0 | 360.0 | 32.02× faster |
| Arguments: std correction | 8 × 3, float64 | 12,009.5 | 369.5 | 32.50× faster |
| sum | 16,384 values, packed bool | 17,251.5 | 502.5 | 34.33× faster |
| unique | 3 elements | 8,099.9 | 220.2 | 36.78× faster |
| isclose | 3 elements | 15,147.8 | 384.5 | 39.40× faster |
| std | 3 elements | 10,760.0 | 227.2 | 47.35× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,023.7 | 897.8 | 49.04× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 127,480.5 | 2,337.0 | 54.55× faster |
| unique: axis=0, return index | 8 × 2 | 33,850.0 | 610.0 | 55.49× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,400.0 | 860.0 | 59.77× faster |
| var | 3 elements | 10,068.0 | 167.3 | 60.20× faster |
| unique: axis=0, return counts | 8 × 2 | 40,205.0 | 620.0 | 64.85× faster |
| allclose | 3 elements | 17,443.5 | 251.0 | 69.50× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 35,991.5 | 268.8 | 133.92× faster |
| cross | 3 elements | 17,626.0 | 128.7 | 136.92× faster |
| 3D vector cross product | pre-existing rows | 17,791.0 | 125.2 | 142.09× faster |
| Array protocol: repr | 3 int64 elements | 22,471.0 | 104.8 | 214.34× faster |
| coplanar | 4 points | 24,437.3 | 72.7 | 335.91× faster |
| coplanar | 1,024 points | 1,523,023.3 | 2,226.8 | 683.97× faster |
| get vector math | Python setting | — | 65.1 | — |
| set vector math | Python setting | — | 57.8 | — |
| vector math | Python setting | — | 1,252.7 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental and public output-reuse timings use six alternating 200-call batches per backend.
Shape cases reorder or remove axes; sorts use non-monotonic input.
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
