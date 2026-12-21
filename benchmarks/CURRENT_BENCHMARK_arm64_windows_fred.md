# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-21 14:05 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**5641 benchmark measurements** · **2819 NumPy comparisons**

nvarray faster than NumPy: **2768/2819**
Output reuse at or above 2.0× NumPy: **584/810**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.53× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 273,069.7 | 663,490.8 | 2.43× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 201,157.0 | 398,284.0 | 1.98× slower |
| 2D clip with broadcast row **NumPy wins** | 512 × 3, float64, row bounds | 5,456.0 | 9,723.8 | 1.78× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 45,973.0 | 81,233.0 | 1.77× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 3,504.8 | 6,047.2 | 1.73× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,801.0 | 14,393.5 | 1.64× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,313.5 | 11,308.5 | 1.55× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,643.0 | 3,804.5 | 1.44× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 238,036.7 | 326,536.3 | 1.37× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 658.2 | 848.0 | 1.29× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 659.4 | 828.5 | 1.26× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 4,057.0 | 5,076.2 | 1.25× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 35,937 × 9 by 35,937 × 1, float64/float64 | 222,564.0 | 268,506.8 | 1.21× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 512 × 9 by 512 × 1, float64/float64 | 3,469.0 | 4,168.8 | 1.20× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 35,937 × 1 by 35,937 × 9, float64/float64 | 226,224.2 | 269,489.5 | 1.19× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 226,136.0 | 268,397.2 | 1.19× slower |
| sum **NumPy wins** | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,467.0 | 17,126.0 | 1.18× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,377.0 | 3,988.3 | 1.18× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,786.4 | 4,457.5 | 1.18× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 727.3 | 841.8 | 1.16× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,839.5 | 10,135.2 | 1.15× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 736.7 | 844.1 | 1.15× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,808.5 | 268,116.5 | 1.13× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 737.5 | 833.6 | 1.13× slower |
| 2D maximum with matrix and column broadcast **NumPy wins** | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,081.3 | 117,115.5 | 1.13× slower |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,425.5 | 117,138.5 | 1.12× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,576.5 | 3,969.0 | 1.11× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 736.7 | 816.8 | 1.11× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 733.6 | 810.9 | 1.11× slower |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,925.7 | 116,872.3 | 1.09× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 771.5 | 837.1 | 1.09× slower |
| 2D minimum with matrix and column broadcast **NumPy wins** | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,592.5 | 117,139.0 | 1.08× slower |
| asarray **NumPy wins** | 3 elements | 76.8 | 82.0 | 1.07× slower |
| 2D logical xor with matrix and column broadcast **NumPy wins** | 35,937 × 9 by 35,937 × 1, float64/float64 | 319,195.0 | 340,553.7 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 320,209.7 | 340,964.2 | 1.06× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,763.7 | 3,959.4 | 1.05× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,806.0 | 7,074.5 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,038.3 | 9,364.1 | 1.04× slower |
| log10 **NumPy wins** | 1,024 elements | 4,719.2 | 4,885.7 | 1.04× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,785.5 | 10,039.5 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,729.0 | 6,845.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 78.8 | 80.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 78.5 | 79.5 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,877.4 | 6,947.9 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,882.2 | 6,951.0 | 1.01× slower |
| 2D maximum with matrix and column broadcast **NumPy wins** | 512 × 3 by 512 × 1, float64/float64 | 1,960.3 | 1,969.7 | 1.00× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,134.3 | 7,152.7 | 1.00× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 13,659.4 | 13,689.8 | 1.00× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 13,650.8 | 13,678.9 | 1.00× slower |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 899.9 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.3 | 51.2 | 1.00× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,523.7 | 14,505.2 | 1.00× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,974.0 | 1,970.8 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.3 | 51.2 | 1.00× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,170.3 | 5,155.0 | 1.00× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,118.0 | 10,039.0 | 1.01× faster |
| sinh | 1,024 elements | 4,939.0 | 4,890.5 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,137.5 | 6,070.7 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,041.0 | 6,961.5 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,448.8 | 4,398.2 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,492.3 | 4,434.0 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,323.8 | 4,267.5 | 1.01× faster |
| Array method: transpose | 3 elements | 174.5 | 172.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,499.9 | 6,400.0 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,189.2 | 3,130.2 | 1.02× faster |
| log1p | 1,024 elements | 4,866.0 | 4,764.8 | 1.02× faster |
| arctan2 | 1,024 elements | 8,689.2 | 8,500.0 | 1.02× faster |
| arctan | 1,024 elements | 3,610.3 | 3,522.5 | 1.02× faster |
| arcsin | 1,024 elements | 4,257.0 | 4,149.7 | 1.03× faster |
| log2 | 1,024 elements | 3,141.5 | 3,058.3 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,000.0 | 1.03× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,915.3 | 10,604.3 | 1.03× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,191.7 | 5,039.8 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,270.0 | 8,991.5 | 1.03× faster |
| log | 1,024 elements | 3,175.0 | 3,075.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 199.4 | 193.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.1 | 8,900.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,372.3 | 10,996.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,469.3 | 5,282.7 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,530.0 | 4,366.3 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.9 | 7,900.1 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,134.8 | 3,983.3 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,499.7 | 4,316.7 | 1.04× faster |
| exp | 1,024 elements | 2,319.0 | 2,222.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,000.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,700.1 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.1 | 6,500.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,016.2 | 2,877.5 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| arccos | 1,024 elements | 4,238.7 | 4,025.5 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,077.5 | 8,601.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,000.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 8,800.1 | 1.06× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,254.3 | 2,123.8 | 1.06× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 49,087.0 | 46,201.0 | 1.06× faster |
| sin | 1,024 elements | 4,143.2 | 3,899.1 | 1.06× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,634.0 | 12,803.1 | 1.06× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,661.3 | 12,808.6 | 1.07× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,293.2 | 3,087.5 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,101.5 | 5,710.0 | 1.07× faster |
| tan | 1,024 elements | 3,752.9 | 3,503.2 | 1.07× faster |
| Array method: tolist | 3 elements | 104.6 | 97.6 | 1.07× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,642.0 | 7,123.5 | 1.07× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,486.0 | 5,102.5 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 7,900.1 | 1.08× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,920.3 | 1,783.5 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 2,760.0 | 2,560.0 | 1.08× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,379.0 | 5,907.5 | 1.08× faster |
| cos | 1,024 elements | 2,860.5 | 2,647.0 | 1.08× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 278,734.0 | 256,734.5 | 1.09× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 279,348.0 | 257,115.7 | 1.09× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,936.8 | 1,779.2 | 1.09× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 288,234.8 | 263,640.5 | 1.09× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,206.3 | 3,826.3 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 84.5 | 76.7 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 93.3 | 83.5 | 1.12× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 739.2 | 661.5 | 1.12× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 293,595.5 | 262,537.5 | 1.12× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,590.2 | 7,660.7 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,672.7 | 45,023.2 | 1.13× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,458.0 | 3,935.2 | 1.13× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 13,585.2 | 11,973.8 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,333.7 | 48,719.5 | 1.14× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,614.5 | 3,180.3 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 95.0 | 83.5 | 1.14× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 461.3 | 403.5 | 1.14× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 231,430.5 | 200,434.5 | 1.15× faster |
| Array method: reshape | 1,024 elements | 151.4 | 130.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,627.5 | 9,968.3 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 7,099.9 | 1.17× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,263.5 | 2,780.5 | 1.17× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,708.7 | 4,001.3 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.0 | 136.5 | 1.18× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,399.9 | 7,100.1 | 1.18× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 234,946.5 | 198,494.5 | 1.18× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,931.5 | 2,457.5 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 215.5 | 180.5 | 1.19× faster |
| Array method: transpose | 1,024 elements | 175.2 | 146.7 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.8 | 99.0 | 1.21× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,018.0 | 1,664.5 | 1.21× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,526.3 | 2,907.5 | 1.21× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,386.2 | 2,779.8 | 1.22× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,969.3 | 2,431.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,436.2 | 85,365.2 | 1.22× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 233,857.8 | 191,009.2 | 1.22× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,302.5 | 2,693.5 | 1.23× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,925.0 | 11,336.7 | 1.23× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,139.0 | 2,550.2 | 1.23× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,789.7 | 85,719.7 | 1.23× faster |
| Array method: ravel | 1,024 elements | 100.3 | 80.7 | 1.24× faster |
| Array method: ravel | 3 elements | 100.3 | 80.6 | 1.24× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,163.9 | 6,555.3 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 248,869.5 | 198,849.2 | 1.25× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,474.0 | 2,766.8 | 1.26× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,001,633.0 | 796,613.5 | 1.26× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,628.2 | 2,885.5 | 1.26× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 222,604.8 | 175,476.2 | 1.27× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,904.2 | 11,737.8 | 1.27× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,486.3 | 2,742.8 | 1.27× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 363.0 | 285.0 | 1.27× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,415.3 | 39,476.2 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,312.4 | 1,016.5 | 1.29× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 328,447.0 | 254,175.0 | 1.29× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,284.5 | 1,760.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 104.5 | 80.5 | 1.30× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 866.5 | 667.0 | 1.30× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 330,933.0 | 254,656.5 | 1.30× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,803.2 | 39,805.5 | 1.30× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 871.0 | 666.7 | 1.31× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 6,700.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,989.8 | 4,553.0 | 1.32× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 327.7 | 249.0 | 1.32× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,238.2 | 19,169.1 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,415.5 | 39,023.2 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,981.8 | 4,536.0 | 1.32× faster |
| Array method: reshape | 3 elements | 151.0 | 114.2 | 1.32× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,410.0 | 2,572.5 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.1 | 6,700.1 | 1.33× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,881.5 | 173,025.5 | 1.33× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 222,441.5 | 167,396.0 | 1.33× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 315.0 | 237.0 | 1.33× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,472.0 | 2,611.0 | 1.33× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,934.0 | 35,272.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 450.0 | 1.33× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 321.0 | 240.0 | 1.34× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,211.8 | 9,110.1 | 1.34× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,537.5 | 19,743.0 | 1.34× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 234,453.7 | 174,348.0 | 1.34× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,783.9 | 2,067.3 | 1.35× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,267.5 | 6,126.3 | 1.35× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 243,006.2 | 179,970.0 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,431.2 | 1,059.2 | 1.35× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,673.3 | 2,712.5 | 1.35× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.5 | 242.3 | 1.36× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,117.8 | 1,561.3 | 1.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.1 | 6,700.1 | 1.36× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 245,256.5 | 180,180.0 | 1.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 6,700.1 | 1.37× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 735.0 | 535.3 | 1.37× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,384.9 | 6,103.4 | 1.37× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,270.0 | 149,357.2 | 1.37× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,587.2 | 6,245.6 | 1.37× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 311.3 | 225.7 | 1.38× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 5,429.3 | 3,935.5 | 1.38× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,619.3 | 2,623.2 | 1.38× faster |
| float64 | scalar 3 | 109.2 | 79.0 | 1.38× faster |
| float64 | scalar 1,024 | 109.5 | 79.0 | 1.39× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 290.5 | 209.5 | 1.39× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,425.7 | 3,900.0 | 1.39× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,087.8 | 163,881.0 | 1.39× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,044.7 | 7,934.2 | 1.39× faster |
| negative | 1,024 elements | 428.6 | 307.1 | 1.40× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 228,365.0 | 163,329.3 | 1.40× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,315.7 | 5,946.2 | 1.40× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,654.0 | 2,608.5 | 1.40× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 321.0 | 229.0 | 1.40× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,734.7 | 73,588.3 | 1.41× faster |
| minimum | 512 × 1, float64 | 504.8 | 358.0 | 1.41× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,461.5 | 73,988.7 | 1.41× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 235,909.5 | 166,303.5 | 1.42× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 230,259.0 | 162,255.2 | 1.42× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 267.8 | 188.2 | 1.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| zeros | 1,024 elements | 244.3 | 170.4 | 1.43× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 299.2 | 207.5 | 1.44× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 251,064.0 | 172,918.5 | 1.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 7,699.9 | 1.45× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,518.1 | 1,040.7 | 1.46× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 285.3 | 194.8 | 1.46× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.5 | 220.2 | 1.47× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 270.5 | 184.0 | 1.47× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,299.6 | 5,637.8 | 1.47× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 240,533.5 | 162,358.0 | 1.48× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,918.0 | 82,175.7 | 1.48× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 121,185.8 | 81,678.0 | 1.48× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,450.0 | 7,700.1 | 1.49× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,163.5 | 1,454.8 | 1.49× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,944.8 | 7,358.1 | 1.49× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,408.3 | 5,634.2 | 1.49× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,785.0 | 2,534.3 | 1.49× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,453.0 | 265,235.0 | 1.49× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 599.9 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 253.2 | 168.8 | 1.50× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 398,651.5 | 265,143.0 | 1.50× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,065.3 | 1,368.5 | 1.51× faster |
| nvarray | 1,024 elements | 243.9 | 160.7 | 1.52× faster |
| Output reuse: 2D logical or with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 329,763.2 | 215,682.5 | 1.53× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,899.9 | 1.53× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,102.8 | 1,372.5 | 1.53× faster |
| iterable | 3 elements | 115.5 | 75.2 | 1.53× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 323.3 | 210.5 | 1.54× faster |
| iterable | 1,024 elements | 115.3 | 75.0 | 1.54× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 332,012.5 | 215,793.5 | 1.54× faster |
| integer add | 1,024 elements, int64 | 490.7 | 318.5 | 1.54× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,265.0 | 1,467.2 | 1.54× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 66,834.0 | 43,256.0 | 1.55× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,570.6 | 5,508.1 | 1.56× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 6,346.0 | 4,075.0 | 1.56× faster |
| nvarray | 3 elements | 134.7 | 86.5 | 1.56× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,004.5 | 1,285.0 | 1.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,350.0 | 7,899.9 | 1.56× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,051.2 | 10,872.1 | 1.57× faster |
| absolute | 1,024 elements | 422.0 | 268.1 | 1.57× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,383.8 | 4,054.0 | 1.57× faster |
| empty | 3 elements | 134.8 | 85.0 | 1.59× faster |
| interp.periodic | 1,024 elements | 25,860.2 | 16,236.5 | 1.59× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,156.0 | 10,106.5 | 1.60× faster |
| Output reuse: 2D logical or with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 5,409.5 | 3,382.7 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| zeros | 3 elements | 134.8 | 84.2 | 1.60× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,400.0 | 3,359.7 | 1.61× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,884.0 | 3,659.3 | 1.61× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,479.3 | 3,391.9 | 1.62× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 302.5 | 186.7 | 1.62× faster |
| sqrt | 1,024 elements | 632.9 | 390.6 | 1.62× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 389,392.0 | 240,163.8 | 1.62× faster |
| Output reuse: 2D logical or with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 388,836.8 | 239,793.5 | 1.62× faster |
| integer operator.add | 1,024 elements, int64 | 495.6 | 304.9 | 1.63× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 359,997.0 | 221,359.5 | 1.63× faster |
| frombuffer.writable | 3 elements | 172.0 | 105.7 | 1.63× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 360,879.0 | 221,419.0 | 1.63× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,942.2 | 1,189.8 | 1.63× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,658.2 | 1,627.7 | 1.63× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,943.0 | 1,186.7 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 172.8 | 105.5 | 1.64× faster |
| abs | 1,024 elements | 439.4 | 268.1 | 1.64× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,946.5 | 1,187.5 | 1.64× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,953.1 | 1,187.5 | 1.64× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,960.9 | 1,192.2 | 1.64× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,294.7 | 1,384.5 | 1.66× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,996.3 | 1,195.8 | 1.67× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,987.1 | 1,186.7 | 1.67× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,291.0 | 2,561.5 | 1.68× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 281.5 | 167.3 | 1.68× faster |
| sinh | 3 elements | 289.0 | 171.5 | 1.69× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,476.5 | 3,247.1 | 1.69× faster |
| Output reuse: 2D logical or with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 6,270.0 | 3,716.5 | 1.69× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,249.8 | 3,701.0 | 1.69× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 308.3 | 182.5 | 1.69× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 398.8 | 235.8 | 1.69× faster |
| integer floor divide | 3 elements, int64 | 265.9 | 157.0 | 1.69× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,196.5 | 155,909.7 | 1.69× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 140,099.5 | 82,356.5 | 1.70× faster |
| frombuffer | 3 elements | 174.5 | 102.5 | 1.70× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 287.5 | 168.8 | 1.70× faster |
| sin out **Below 2.0×** | 8 elements | 290.0 | 170.0 | 1.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,599.9 | 1.71× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 141,269.3 | 82,574.8 | 1.71× faster |
| frombuffer | 1,024 elements | 173.3 | 101.0 | 1.72× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 268,237.2 | 156,179.8 | 1.72× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 267,845.5 | 155,903.7 | 1.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,950.0 | 8,100.1 | 1.72× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,408.9 | 4,878.1 | 1.72× faster |
| arcsinh | 3 elements | 296.0 | 171.5 | 1.73× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 13,597.5 | 7,866.0 | 1.73× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 269,811.8 | 156,082.5 | 1.73× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 425,528.3 | 245,767.2 | 1.73× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,812.3 | 3,355.5 | 1.73× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 5,844.5 | 3,374.0 | 1.73× faster |
| empty | 1,024 elements | 157.9 | 90.9 | 1.74× faster |
| integer minimum | 1,024 elements, int64 | 525.2 | 301.1 | 1.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 697.7 | 400.0 | 1.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,599.9 | 1.74× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,167.6 | 1,239.1 | 1.75× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 2,086.0 | 1,192.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 263,371.0 | 150,403.3 | 1.75× faster |
| minimum | 1,024 elements | 505.3 | 288.5 | 1.75× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,856.5 | 2,200.5 | 1.75× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,638.5 | 1,504.7 | 1.75× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,143.8 | 1,222.5 | 1.75× faster |
| arctan | 3 elements | 290.2 | 165.5 | 1.75× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,400.0 | 8,200.1 | 1.76× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 263,512.8 | 149,984.8 | 1.76× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 723.0 | 410.9 | 1.76× faster |
| arcsin | 3 elements | 287.7 | 163.5 | 1.76× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 402.0 | 228.0 | 1.76× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,260.5 | 5,243.0 | 1.77× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 526.7 | 298.0 | 1.77× faster |
| expm1 | 3 elements | 286.5 | 162.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 962.1 | 543.8 | 1.77× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,648.5 | 2,062.0 | 1.77× faster |
| exp | 3 elements | 280.8 | 158.5 | 1.77× faster |
| ones | 1,024 elements | 763.0 | 430.2 | 1.77× faster |
| sqrt out **Below 2.0×** | 512 elements | 470.0 | 265.0 | 1.77× faster |
| integer maximum | 1,024 elements, int64 | 529.7 | 298.6 | 1.77× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 431,761.7 | 243,192.5 | 1.78× faster |
| log1p | 3 elements | 292.2 | 164.3 | 1.78× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 721.1 | 404.7 | 1.78× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 319.5 | 179.2 | 1.78× faster |
| subtract | 1,024 elements | 497.2 | 278.9 | 1.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,675.0 | 2,620.3 | 1.78× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,568.3 | 4,802.0 | 1.78× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,656.3 | 2,605.3 | 1.79× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 260,500.5 | 145,713.0 | 1.79× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 133,635.3 | 74,647.5 | 1.79× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,560.0 | 870.0 | 1.79× faster |
| add | 1,024 elements | 505.2 | 281.2 | 1.80× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 296.0 | 164.5 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,499.9 | 1.80× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,869.0 | 7,703.5 | 1.80× faster |
| multiply | 1,024 elements | 504.9 | 280.1 | 1.80× faster |
| arctan2 | 3 elements | 287.8 | 159.6 | 1.80× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,677.5 | 145,688.0 | 1.80× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,663.7 | 167,840.5 | 1.80× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,758.0 | 4,852.8 | 1.80× faster |
| Output reuse: 2D multiply with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 263,282.3 | 145,780.5 | 1.81× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 263,393.3 | 145,792.7 | 1.81× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,099.3 | 1,714.7 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 5,199.9 | 1.81× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,328.3 | 734.5 | 1.81× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 264,288.7 | 145,985.2 | 1.81× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 263,305.0 | 145,389.2 | 1.81× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,704.2 | 145,972.3 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 5,400.0 | 1.81× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 380.0 | 1.82× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,921.8 | 1,057.8 | 1.82× faster |
| integer mod | 3 elements, int64 | 266.4 | 146.5 | 1.82× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 877.2 | 482.5 | 1.82× faster |
| integer remainder | 3 elements, int64 | 267.4 | 147.0 | 1.82× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 265,053.0 | 145,600.5 | 1.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 712.9 | 390.6 | 1.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.1 | 7,500.1 | 1.83× faster |
| Output reuse: 2D add with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 266,633.5 | 145,883.5 | 1.83× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,185.8 | 2,837.0 | 1.83× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 266,163.0 | 145,551.3 | 1.83× faster |
| Output reuse: 2D multiply with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 4,396.5 | 2,403.5 | 1.83× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 296.0 | 161.8 | 1.83× faster |
| integer operator.power | 3 elements, int64 | 281.3 | 153.6 | 1.83× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 259.8 | 141.7 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.1 | 5,399.9 | 1.83× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 546.1 | 297.7 | 1.83× faster |
| size | 3 elements | 186.3 | 101.5 | 1.83× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 4,524.8 | 2,465.2 | 1.84× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 6,873.5 | 3,743.5 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.5 | 162.0 | 1.84× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 643.0 | 350.0 | 1.84× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,766.0 | 2,591.7 | 1.84× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 550.4 | 299.2 | 1.84× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,222.5 | 2,832.5 | 1.84× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,222.8 | 2,832.0 | 1.84× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,211.0 | 2,822.5 | 1.85× faster |
| Column-major output: square | 16 × 8, float64, transposed | 343.7 | 186.0 | 1.85× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 4,639.3 | 2,510.3 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 404.0 | 218.5 | 1.85× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 4,885.0 | 2,638.8 | 1.85× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 321,131.0 | 173,394.2 | 1.85× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,594.2 | 1,400.3 | 1.85× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,800.5 | 2,587.5 | 1.86× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.3 | 174.8 | 1.86× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,790.0 | 2,581.3 | 1.86× faster |
| log10 | 3 elements | 293.7 | 158.3 | 1.86× faster |
| Output reuse: 2D add with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 4,470.0 | 2,408.0 | 1.86× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 300.7 | 162.0 | 1.86× faster |
| Array method: prod | 1,024 elements | 1,725.0 | 927.3 | 1.86× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,397.8 | 751.3 | 1.86× faster |
| log2 | 3 elements | 283.8 | 152.5 | 1.86× faster |
| size | 1,024 elements | 187.0 | 100.5 | 1.86× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 794.9 | 426.6 | 1.86× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,948.2 | 3,726.7 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 5,200.0 | 1.87× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,320.2 | 7,675.0 | 1.87× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 794.5 | 425.8 | 1.87× faster |
| square | 3 elements | 279.2 | 149.5 | 1.87× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 313,718.7 | 167,777.8 | 1.87× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 797.7 | 426.6 | 1.87× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 768.7 | 410.9 | 1.87× faster |
| 2D vector component-wise division | pre-existing rows | 279.1 | 148.9 | 1.87× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.2 | 173.0 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,853.5 | 2,054.2 | 1.88× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 4,510.2 | 2,403.5 | 1.88× faster |
| Column-major output: add | 16 × 8, float64, transposed | 384.8 | 205.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 686.3 | 365.6 | 1.88× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,270.5 | 4,938.5 | 1.88× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 4,510.0 | 2,400.0 | 1.88× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 4,503.5 | 2,395.8 | 1.88× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 801.6 | 425.8 | 1.88× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 5,092.3 | 2,703.5 | 1.88× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 4,731.5 | 2,510.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 743.8 | 394.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 960.9 | 509.4 | 1.89× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 327.0 | 173.3 | 1.89× faster |
| Output reuse: 2D add with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 5,017.2 | 2,656.5 | 1.89× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 326,666.8 | 172,949.3 | 1.89× faster |
| log | 3 elements | 286.0 | 151.2 | 1.89× faster |
| isscalar | 1,024 elements | 446.2 | 235.8 | 1.89× faster |
| copysign | 1,024 elements | 747.0 | 394.5 | 1.89× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,341.8 | 1,236.3 | 1.89× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 769.5 | 406.2 | 1.89× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 316,640.8 | 167,012.7 | 1.90× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,441.3 | 2,863.7 | 1.90× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 382.0 | 200.5 | 1.91× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 141,684.2 | 74,358.0 | 1.91× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 376.8 | 197.5 | 1.91× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,920,233.3 | 14,627,516.7 | 1.91× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 539.5 | 282.0 | 1.91× faster |
| isscalar | 3 elements | 446.7 | 233.3 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 694.9 | 362.5 | 1.92× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 388.0 | 202.0 | 1.92× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 333,053.7 | 173,295.0 | 1.92× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 332,501.2 | 172,948.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| isinf | 1,024 elements | 449.2 | 233.5 | 1.92× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 375.0 | 194.8 | 1.93× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 950.0 | 492.5 | 1.93× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.0 | 176.8 | 1.93× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 315,052.7 | 163,207.5 | 1.93× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,279.7 | 1,178.7 | 1.93× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,573.0 | 1,328.5 | 1.94× faster |
| Array method: astype | 3 elements | 217.1 | 112.0 | 1.94× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,246.5 | 2,707.5 | 1.94× faster |
| Array method: flatten | 3 elements | 175.3 | 90.3 | 1.94× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 880.5 | 453.5 | 1.94× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 5,134.5 | 2,644.5 | 1.94× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 401.5 | 206.7 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 729.3 | 375.4 | 1.94× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 318,515.3 | 163,905.2 | 1.94× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,540.0 | 2,850.8 | 1.94× faster |
| Output reuse: 2D multiply with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 5,141.5 | 2,645.5 | 1.94× faster |
| Array method: flatten | 1,024 elements | 349.4 | 179.8 | 1.94× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,604.2 | 4,421.0 | 1.95× faster |
| isnan | 1,024 elements | 455.5 | 233.5 | 1.95× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,806.5 | 2,463.7 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 751.2 | 384.4 | 1.95× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 5,378.2 | 2,751.7 | 1.95× faster |
| Arguments: empty like shape | 8 × 3, float64 | 279.5 | 143.0 | 1.95× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 739.7 | 378.2 | 1.96× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 740.7 | 378.7 | 1.96× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 418.7 | 214.0 | 1.96× faster |
| divmod | 1,024 elements | 7,889.4 | 4,029.2 | 1.96× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 320,490.0 | 163,454.3 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| squared length | 128 values, packed bool | 207.5 | 105.7 | 1.96× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,562.5 | 796.0 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,239.8 | 1,141.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,198.8 | 2,645.0 | 1.97× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 742.5 | 377.7 | 1.97× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,247.7 | 1,143.0 | 1.97× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,244.1 | 1,140.6 | 1.97× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 745.7 | 379.0 | 1.97× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 5,207.0 | 2,645.2 | 1.97× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,246.1 | 1,141.0 | 1.97× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 10,100.1 | 1.97× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 746.8 | 379.0 | 1.97× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 406.5 | 206.3 | 1.97× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 321,103.7 | 162,898.7 | 1.97× faster |
| Array method: copy | 3 elements | 171.8 | 87.0 | 1.97× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 840.6 | 425.8 | 1.97× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 5,434.7 | 2,751.0 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,259.4 | 1,142.2 | 1.98× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 802.0 | 405.1 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,952.3 | 985.9 | 1.98× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 752.5 | 380.0 | 1.98× faster |
| Output reuse: 2D add with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 322,636.5 | 162,919.5 | 1.98× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 10,200.0 | 1.98× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 323,534.5 | 162,759.8 | 1.99× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,322.5 | 4,178.4 | 1.99× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 410.0 | 205.7 | 1.99× faster |
| true divide | 1,024 elements | 506.3 | 254.1 | 1.99× faster |
| Output reuse: 2D multiply with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 323,679.5 | 162,386.3 | 1.99× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 847.3 | 425.0 | 1.99× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 845.3 | 423.8 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 846.1 | 424.2 | 1.99× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,013.3 | 1,009.4 | 1.99× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 213.5 | 107.0 | 2.00× faster |
| logical and | 3 elements | 270.2 | 135.3 | 2.00× faster |
| tan | 3 elements | 250.7 | 125.5 | 2.00× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 374.7 | 187.5 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 799.9 | 400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,398.8 | 1,197.7 | 2.00× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,826.8 | 2,409.3 | 2.00× faster |
| ndim | 1,024 elements | 157.0 | 78.3 | 2.01× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 802.0 | 399.2 | 2.01× faster |
| full | 1,024 elements | 729.8 | 363.3 | 2.01× faster |
| arccos | 3 elements | 250.6 | 124.8 | 2.01× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 326,958.7 | 162,718.3 | 2.01× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,958.8 | 974.8 | 2.01× faster |
| sin | 3 elements | 252.0 | 125.4 | 2.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.1 | 1,191.4 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.0 | 5,200.0 | 2.01× faster |
| divide | 1,024 elements | 510.2 | 253.8 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,391.0 | 1,188.3 | 2.01× faster |
| Array method: copy | 1,024 elements | 358.0 | 177.8 | 2.01× faster |
| square | 1,024 elements | 472.2 | 234.5 | 2.01× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 327,995.3 | 162,851.2 | 2.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,393.8 | 1,186.7 | 2.02× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,763.7 | 1,368.8 | 2.02× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,573.0 | 1,274.0 | 2.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,298.0 | 1,136.7 | 2.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,403.9 | 1,189.1 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,768.8 | 1,368.0 | 2.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,033.6 | 1,003.5 | 2.03× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 364,564.5 | 179,814.0 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,416.0 | 1,190.2 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,150.0 | 4,999.9 | 2.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 738.7 | 363.3 | 2.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 332,457.7 | 163,486.8 | 2.03× faster |
| maximum | 1,024 elements | 505.9 | 248.6 | 2.04× faster |
| ndim | 3 elements | 158.8 | 78.0 | 2.04× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,585.3 | 778.5 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,199.9 | 2.04× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 351.0 | 172.0 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 724.6 | 354.7 | 2.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 396.5 | 194.0 | 2.04× faster |
| empty like | 3 elements | 228.5 | 111.7 | 2.04× faster |
| Column-major output: add | 16 × 8, int64, transposed | 371.7 | 181.8 | 2.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 703.1 | 343.0 | 2.05× faster |
| Output reuse: isnan | 512 × 3, float64 | 399.3 | 194.5 | 2.05× faster |
| right shift | 1,024 elements | 541.1 | 263.3 | 2.06× faster |
| cos | 3 elements | 247.7 | 120.5 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,950.4 | 945.7 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,203.7 | 1,552.3 | 2.06× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,208.0 | 1,553.2 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 719.9 | 348.4 | 2.07× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 342.5 | 165.8 | 2.07× faster |
| Arguments: empty like shape | 512 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 4,900.0 | 2.07× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 344.8 | 166.0 | 2.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,887.8 | 907.7 | 2.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 728.9 | 350.0 | 2.08× faster |
| isfinite | 3 elements | 283.2 | 136.0 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| Output reuse: invert | 512 × 3, int64 | 416.5 | 199.8 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,299.9 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 384.8 | 184.0 | 2.09× faster |
| Output reuse: copysign | 512 × 3, float64 | 938.5 | 448.5 | 2.09× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 569.3 | 272.0 | 2.09× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,101.8 | 1,002.2 | 2.10× faster |
| squeeze | 1 × 16 × 64 | 259.0 | 123.5 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 693.7 | 330.5 | 2.10× faster |
| isnan | 3 elements | 284.0 | 135.3 | 2.10× faster |
| signbit | 3 elements | 281.0 | 133.5 | 2.10× faster |
| isinf | 3 elements | 285.2 | 135.3 | 2.11× faster |
| nanmax | 1,024 elements, finite/NaN | 1,914.5 | 907.5 | 2.11× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,718.5 | 7,448.7 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 841.0 | 398.4 | 2.11× faster |
| array | 3 elements | 233.8 | 110.7 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,180.5 | 1,032.8 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,010.5 | 952.0 | 2.11× faster |
| left shift | 1,024 elements | 519.9 | 246.1 | 2.11× faster |
| operator.floordiv | 3 elements | 283.0 | 133.8 | 2.11× faster |
| fmin | 1,024 elements | 552.8 | 261.2 | 2.12× faster |
| operator.divmod | 3 elements | 602.1 | 284.4 | 2.12× faster |
| hypot | 3 elements | 269.1 | 127.1 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,182.4 | 1,029.7 | 2.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,849.0 | 7,471.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,184.8 | 1,029.7 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,183.6 | 1,028.9 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,183.2 | 1,028.5 | 2.12× faster |
| Output reuse: degrees | 8 × 3, float64 | 228.7 | 107.7 | 2.12× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 348.7 | 164.3 | 2.12× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,733.5 | 7,398.7 | 2.13× faster |
| fmax | 1,024 elements | 555.8 | 261.3 | 2.13× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,235.0 | 1,050.0 | 2.13× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,048.7 | 962.3 | 2.13× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 349.8 | 164.3 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 843.8 | 396.1 | 2.13× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 351.5 | 165.0 | 2.13× faster |
| degrees | 3 elements | 241.9 | 113.5 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,769.0 | 5,987.8 | 2.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 760.2 | 356.2 | 2.13× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 352.8 | 165.3 | 2.13× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 440.0 | 2.14× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 352.0 | 164.7 | 2.14× faster |
| rad2deg | 3 elements | 242.5 | 113.5 | 2.14× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 365.7 | 171.0 | 2.14× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 354.0 | 165.5 | 2.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 835.0 | 390.0 | 2.14× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,043.3 | 7,022.2 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 363.3 | 169.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,344.5 | 1,093.8 | 2.14× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,901.0 | 7,412.0 | 2.15× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,942.5 | 904.5 | 2.15× faster |
| deg2rad | 3 elements | 241.9 | 112.6 | 2.15× faster |
| integer divmod | 3 elements, int64 | 581.3 | 270.5 | 2.15× faster |
| fromiter | 3 elements | 401.5 | 186.7 | 2.15× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,532.7 | 5,826.2 | 2.15× faster |
| radians | 3 elements | 241.8 | 112.4 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| where(condition): 1d | 8 elements | 280.0 | 130.0 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,552.0 | 1,184.4 | 2.15× faster |
| reshape | 1,024 elements | 469.8 | 217.7 | 2.16× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 307.5 | 142.5 | 2.16× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 275.7 | 127.5 | 2.16× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 370.5 | 171.3 | 2.16× faster |
| Output reuse: signbit | 512 × 3, float64 | 353.7 | 163.5 | 2.16× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 368.0 | 170.0 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 746.1 | 344.5 | 2.17× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,863.3 | 7,786.0 | 2.17× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,524.9 | 4,395.2 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 750.4 | 346.1 | 2.17× faster |
| Column-major output: less | 16 × 8, float64, transposed | 371.0 | 171.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,457.8 | 1,132.8 | 2.17× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 56,988.2 | 26,258.5 | 2.17× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 369.7 | 170.3 | 2.17× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 400.3 | 184.2 | 2.17× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 380.0 | 174.7 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 746.1 | 343.0 | 2.18× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,932.8 | 60,643.5 | 2.18× faster |
| Arguments: interp period | 512 elements | 10,980.0 | 5,045.0 | 2.18× faster |
| operator.right shift | 1,024 elements | 552.1 | 253.6 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 726.6 | 333.6 | 2.18× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,106.3 | 60,188.0 | 2.18× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 373.2 | 171.3 | 2.18× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 395.8 | 181.5 | 2.18× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 546.9 | 250.8 | 2.18× faster |
| Output reuse: floor divide | 8 × 3, float64 | 587.3 | 269.3 | 2.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,265.0 | 580.0 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 366.4 | 168.0 | 2.18× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,377.0 | 3,836.3 | 2.18× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 339.7 | 155.5 | 2.18× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 372.0 | 170.3 | 2.19× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 359.5 | 164.5 | 2.19× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 371.0 | 169.5 | 2.19× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 551.7 | 251.8 | 2.19× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 382.5 | 174.5 | 2.19× faster |
| rint | 3 elements | 276.3 | 126.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 4,600.0 | 2.20× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,580.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 707.8 | 322.3 | 2.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,088.2 | 85,133.5 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 710.9 | 323.4 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 367.6 | 167.2 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 715.2 | 325.0 | 2.20× faster |
| full like | 1,024 elements | 898.0 | 408.0 | 2.20× faster |
| Output reuse: fmax | 512 × 3, float64 | 782.7 | 355.5 | 2.20× faster |
| Output reuse: fmin | 512 × 3, float64 | 776.8 | 352.7 | 2.20× faster |
| fmin.different | 1,024 elements | 524.7 | 238.3 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,171.5 | 982.8 | 2.21× faster |
| Output reuse: sign | 512 × 3, float64 | 959.8 | 434.0 | 2.21× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,823.5 | 85,385.2 | 2.21× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,116.2 | 1,408.7 | 2.21× faster |
| integer negative | 1,024 elements, int64 | 427.3 | 193.1 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,633.3 | 85,130.7 | 2.22× faster |
| copysign | 3 elements | 301.5 | 136.0 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,534.0 | 1,143.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,537.5 | 1,143.8 | 2.22× faster |
| trunc | 3 elements | 279.0 | 125.8 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 735.2 | 331.2 | 2.22× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 342.0 | 154.0 | 2.22× faster |
| shape | 3 elements | 173.3 | 78.0 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,539.1 | 1,143.0 | 2.22× faster |
| pow | 3 elements | 282.8 | 127.3 | 2.22× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,507.7 | 1,126.7 | 2.23× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,318.8 | 3,736.9 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 530.5 | 237.5 | 2.23× faster |
| concatenate | 3 elements | 451.2 | 202.0 | 2.23× faster |
| shape | 1,024 elements | 174.2 | 78.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,554.3 | 1,142.2 | 2.24× faster |
| integer negative | 3 elements, int64 | 242.9 | 108.6 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,557.0 | 1,143.0 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 758.6 | 339.1 | 2.24× faster |
| power | 3 elements | 284.9 | 127.3 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,700.1 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,699.9 | 2.24× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 276.0 | 123.3 | 2.24× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 280.0 | 125.0 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 572.3 | 255.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.0 | 316.4 | 2.24× faster |
| bitwise invert | 3 elements | 243.9 | 108.7 | 2.24× faster |
| invert | 3 elements | 244.0 | 108.7 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,050.0 | 6,699.9 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 712.5 | 317.2 | 2.25× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,131.5 | 1,393.8 | 2.25× faster |
| result type | 1,024 elements | 151.7 | 67.5 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 732.4 | 325.8 | 2.25× faster |
| operator.left shift | 1,024 elements | 527.8 | 234.7 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 550.8 | 244.5 | 2.25× faster |
| Array method: max | 1,024 elements | 525.3 | 233.2 | 2.25× faster |
| result type | 3 elements | 151.9 | 67.4 | 2.25× faster |
| integer abs | 1,024 elements, int64 | 436.8 | 193.9 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 281.8 | 125.0 | 2.25× faster |
| bitwise not | 3 elements | 244.5 | 108.5 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,700.1 | 2.25× faster |
| Output reuse: radians | 8 × 3, float64 | 228.2 | 101.3 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 601.6 | 266.8 | 2.25× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,318.2 | 6,792.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,300.0 | 2.26× faster |
| rint | 1,024 elements | 469.2 | 208.0 | 2.26× faster |
| Arguments: fromiter count | 8 Python integers | 498.5 | 220.5 | 2.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,040.0 | 460.0 | 2.26× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,162.8 | 45,613.5 | 2.26× faster |
| bitwise xor | 1,024 elements | 487.4 | 215.4 | 2.26× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,577.0 | 45,780.2 | 2.26× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,554.1 | 3,779.8 | 2.26× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,182.0 | 45,593.2 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 723.4 | 319.5 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 6,400.0 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,500.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,243.0 | 989.1 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 771.1 | 339.8 | 2.27× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,573.6 | 2,456.2 | 2.27× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 576.5 | 254.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,120.3 | 1,373.4 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 708.6 | 311.7 | 2.27× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,529.8 | 2,432.6 | 2.27× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,678.3 | 45,608.0 | 2.27× faster |
| floor | 1,024 elements | 427.9 | 188.2 | 2.27× faster |
| bitwise and | 1,024 elements | 490.0 | 215.4 | 2.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 744.5 | 327.3 | 2.27× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,406.7 | 46,768.5 | 2.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,698.8 | 1,185.9 | 2.28× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,021.5 | 1,327.5 | 2.28× faster |
| bitwise or | 1,024 elements | 489.9 | 215.2 | 2.28× faster |
| Array method: min | 1,024 elements | 528.5 | 232.1 | 2.28× faster |
| integer subtract | 1,024 elements, int64 | 491.8 | 215.8 | 2.28× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,766.3 | 46,840.2 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,600.0 | 6,400.0 | 2.28× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,024.0 | 448.7 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 757.8 | 332.0 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,006.3 | 878.9 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,133.6 | 1,371.9 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 722.3 | 316.0 | 2.29× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 210.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,049.9 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,348.4 | 1,027.3 | 2.29× faster |
| minimum | 3 elements | 271.2 | 118.6 | 2.29× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 819.8 | 358.5 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 444.0 | 193.8 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,352.3 | 1,026.6 | 2.29× faster |
| ones like | 1,024 elements | 1,045.5 | 456.2 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,353.5 | 1,025.8 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,354.7 | 1,025.8 | 2.30× faster |
| sign | 3 elements | 249.1 | 108.5 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,700.0 | 6,400.0 | 2.30× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 339.5 | 147.7 | 2.30× faster |
| round.decimals | 3 elements | 1,566.7 | 681.7 | 2.30× faster |
| Arguments: transpose axes | 8 × 3, float64 | 348.3 | 151.5 | 2.30× faster |
| maximum | 3 elements | 271.4 | 118.0 | 2.30× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,361.3 | 1,026.2 | 2.30× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 275.8 | 119.8 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,750.0 | 6,400.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 711.7 | 308.6 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 410.0 | 177.5 | 2.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 290.0 | 2.31× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 372,005.0 | 160,941.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 724.2 | 313.3 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 802.0 | 346.9 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 240.2 | 2.31× faster |
| Arguments: astype dtype | 8 × 3, float64 | 242.5 | 104.7 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 615.2 | 265.6 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.8 | 1,176.6 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 241.4 | 2.32× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,175.7 | 1,370.5 | 2.32× faster |
| sqrt | 3 elements | 240.2 | 103.6 | 2.32× faster |
| invert | 1,024 elements | 433.5 | 187.0 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 557.8 | 240.6 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 559.8 | 241.4 | 2.32× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 470.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 969.5 | 418.0 | 2.32× faster |
| logical xor | 3 elements | 265.1 | 114.3 | 2.32× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 560.9 | 241.8 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.4 | 241.0 | 2.32× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 560.5 | 241.4 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 549.8 | 236.7 | 2.32× faster |
| isfinite | 1,024 elements | 444.2 | 191.3 | 2.32× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,070.0 | 460.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 727.0 | 312.5 | 2.33× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,965.5 | 844.8 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 435.4 | 187.1 | 2.33× faster |
| trunc | 1,024 elements | 480.8 | 206.5 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 725.8 | 311.7 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,730.1 | 1,171.9 | 2.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,453.5 | 1,052.0 | 2.33× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 608.2 | 260.7 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 605.1 | 259.4 | 2.33× faster |
| reshape | 3 elements | 467.3 | 200.3 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| transpose | 1 × 3 | 292.2 | 125.2 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 609.0 | 260.9 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.5 | 1,168.7 | 2.33× faster |
| signbit | 1,024 elements | 427.3 | 183.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,730.9 | 1,169.5 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 554.7 | 237.5 | 2.34× faster |
| empty like | 1,024 elements | 253.0 | 108.2 | 2.34× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,215.8 | 1,375.5 | 2.34× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,243.2 | 6,947.5 | 2.34× faster |
| transpose | 16 × 64 | 293.0 | 125.2 | 2.34× faster |
| bitwise not | 1,024 elements | 438.0 | 187.0 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,748.8 | 1,172.7 | 2.34× faster |
| integer maximum | 3 elements, int64 | 265.4 | 113.1 | 2.35× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 585.2 | 249.3 | 2.35× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 898.5 | 382.3 | 2.35× faster |
| integer abs | 3 elements, int64 | 244.8 | 104.1 | 2.35× faster |
| integer minimum | 3 elements, int64 | 264.9 | 112.6 | 2.35× faster |
| around.decimals | 3 elements | 1,577.7 | 670.8 | 2.35× faster |
| concatenate | 1,024 elements | 885.5 | 376.3 | 2.35× faster |
| integer absolute | 3 elements, int64 | 245.1 | 104.1 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,377.7 | 1,008.2 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.5 | 1,014.1 | 2.36× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 411,044.3 | 173,967.0 | 2.36× faster |
| bitwise invert | 1,024 elements | 442.0 | 187.0 | 2.36× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,874.0 | 2,485.3 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 502.3 | 212.5 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,997.7 | 844.5 | 2.37× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,338.2 | 1,411.0 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 517.3 | 218.5 | 2.37× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,614.3 | 1,103.9 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 232.8 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 550.0 | 232.0 | 2.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,691.0 | 713.3 | 2.37× faster |
| ceil | 1,024 elements | 438.6 | 184.9 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 555.9 | 234.4 | 2.37× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,746.3 | 7,058.5 | 2.37× faster |
| integer multiply | 1,024 elements, int64 | 789.2 | 332.5 | 2.37× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 425.0 | 2.38× faster |
| unravel index | 3 elements | 533.7 | 224.5 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.2 | 231.6 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 541.5 | 227.5 | 2.38× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 340.5 | 143.0 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 612.1 | 257.0 | 2.38× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 312.3 | 131.0 | 2.38× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 540.0 | 226.5 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 310.0 | 130.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 907.0 | 380.1 | 2.39× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.9 | 232.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 545.8 | 228.5 | 2.39× faster |
| integer less equal | 1,024 elements, int64 | 444.6 | 186.0 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 230.5 | 2.39× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 555.5 | 232.0 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 555.5 | 232.0 | 2.39× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,534.8 | 3,559.0 | 2.40× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,871.2 | 2,448.3 | 2.40× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,636.0 | 74,874.2 | 2.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| bincount | 3 elements | 289.3 | 120.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 524.7 | 218.5 | 2.40× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,509.2 | 5,208.0 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.5 | 226.6 | 2.40× faster |
| Array protocol: unpickle | 3 int64 elements | 1,981.1 | 824.1 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 550.4 | 228.9 | 2.40× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,549.0 | 74,612.0 | 2.41× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 579.0 | 240.5 | 2.41× faster |
| integer greater | 1,024 elements, int64 | 446.9 | 185.6 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 511.0 | 212.0 | 2.41× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,264.5 | 74,324.0 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 231.6 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.6 | 231.2 | 2.42× faster |
| round.decimals | 1,024 elements | 2,187.3 | 905.2 | 2.42× faster |
| integer less | 1,024 elements, int64 | 448.5 | 185.6 | 2.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,750.0 | 6,515.0 | 2.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,810.0 | 6,535.0 | 2.42× faster |
| prod | 1,024 elements | 2,174.2 | 898.3 | 2.42× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,635.5 | 74,196.2 | 2.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 221.2 | 91.3 | 2.42× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,513.3 | 10,522.3 | 2.42× faster |
| fmax | 3 elements | 311.0 | 128.3 | 2.42× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 685.0 | 282.0 | 2.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,020.0 | 6,595.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 565.6 | 232.8 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.0 | 223.4 | 2.43× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,740.0 | 42,665.5 | 2.43× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,771.3 | 42,672.7 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,006.3 | 1,643.2 | 2.44× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.1 | 204.6 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 747.3 | 306.2 | 2.44× faster |
| integer positive | 3 elements, int64 | 241.6 | 99.0 | 2.44× faster |
| fmin | 3 elements | 311.3 | 127.2 | 2.45× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,959.0 | 800.2 | 2.45× faster |
| operator.xor | 1,024 elements | 500.8 | 204.5 | 2.45× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,076.7 | 3,297.3 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 449.5 | 183.4 | 2.45× faster |
| linspace: retstep=True | 512 samples | 3,235.0 | 1,320.0 | 2.45× faster |
| integer operator.subtract | 1,024 elements, int64 | 499.8 | 203.8 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 554.3 | 226.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 536.0 | 218.5 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 223.8 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 721.1 | 293.8 | 2.45× faster |
| floor divide | 3 elements | 287.9 | 117.1 | 2.46× faster |
| count nonzero | 3 elements | 230.5 | 93.8 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.3 | 224.2 | 2.46× faster |
| absolute | 3 elements | 247.4 | 100.4 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.1 | 2,800.0 | 2.46× faster |
| Array protocol: pickle | 3 int64 elements | 3,155.9 | 1,279.3 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 539.3 | 218.5 | 2.47× faster |
| abs | 3 elements | 247.9 | 100.4 | 2.47× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,912.3 | 2,391.6 | 2.47× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,961.3 | 2,411.3 | 2.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.9 | 264.5 | 2.47× faster |
| around.decimals | 1,024 elements | 2,200.5 | 889.7 | 2.47× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.8 | 204.9 | 2.47× faster |
| integer equal | 1,024 elements, int64 | 460.5 | 186.1 | 2.47× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,230.4 | 3,325.2 | 2.48× faster |
| logical or | 3 elements | 272.7 | 110.2 | 2.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| negative | 3 elements | 247.8 | 99.9 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 381.5 | 153.8 | 2.48× faster |
| fabs | 3 elements | 283.5 | 114.3 | 2.48× faster |
| integer greater equal | 1,024 elements, int64 | 462.3 | 186.3 | 2.48× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.2 | 227.3 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 987.7 | 397.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,700.0 | 4,300.0 | 2.49× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,155.8 | 2,473.7 | 2.49× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.3 | 221.9 | 2.49× faster |
| 2D vector absolute value | pre-existing rows | 249.1 | 100.1 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 659.8 | 264.8 | 2.49× faster |
| mod | 1,024 elements | 7,518.7 | 3,014.4 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 250.6 | 100.5 | 2.49× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,852.0 | 1,143.0 | 2.50× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,493.5 | 999.3 | 2.50× faster |
| Output reuse: add | 512 × 3, float64 | 605.7 | 242.5 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,696.9 | 678.9 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,850.0 | 740.0 | 2.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 212,227.0 | 84,889.0 | 2.50× faster |
| frombuffer.offset | 3 elements | 352.0 | 140.8 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.3 | 268.0 | 2.50× faster |
| column stack | 1,024 elements | 2,316.5 | 926.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,855.9 | 1,141.4 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,864.1 | 1,143.7 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,974.2 | 1,187.5 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 456.4 | 182.1 | 2.51× faster |
| Output reuse: sqrt | 8 × 3, float64 | 210.0 | 83.7 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,861.7 | 1,141.0 | 2.51× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 729.3 | 290.8 | 2.51× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,969.3 | 784.5 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,861.7 | 1,139.8 | 2.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,310.0 | 920.0 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.5 | 216.8 | 2.51× faster |
| integer operator.multiply | 1,024 elements, int64 | 803.5 | 319.6 | 2.51× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,925.5 | 765.8 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 717.2 | 285.2 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 779.7 | 309.8 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,960.9 | 1,175.8 | 2.52× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,080.6 | 6,777.7 | 2.52× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,317.3 | 6,077.2 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.0 | 218.0 | 2.52× faster |
| remainder | 1,024 elements | 7,509.7 | 2,974.1 | 2.53× faster |
| operator.divmod | 1,024 elements | 1,961.0 | 776.4 | 2.53× faster |
| positive | 3 elements | 247.9 | 98.1 | 2.53× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,583.0 | 52,059.2 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 658.6 | 260.2 | 2.53× faster |
| logical not | 3 elements | 244.8 | 96.6 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 352.8 | 139.3 | 2.53× faster |
| Output reuse: concatenate | 8 × 3, float64 | 535.3 | 211.3 | 2.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.0 | 234.5 | 2.54× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 837.7 | 330.0 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 654.7 | 257.8 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 532.7 | 209.7 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 559.8 | 220.3 | 2.54× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,090.2 | 1,216.2 | 2.54× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,089.3 | 1,215.5 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 546.1 | 214.8 | 2.54× faster |
| integer operator.negative | 1,024 elements, int64 | 460.1 | 180.9 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 735.2 | 289.1 | 2.54× faster |
| integer not equal | 1,024 elements, int64 | 471.1 | 185.2 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,308.3 | 51,557.5 | 2.55× faster |
| divide | 3 elements | 260.8 | 102.4 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 534.5 | 209.8 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,974.6 | 1,167.2 | 2.55× faster |
| arange | 1,024 elements | 490.4 | 192.4 | 2.55× faster |
| Arguments: tobytes order | 8 × 3, float64 | 252.5 | 99.0 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 661.7 | 259.4 | 2.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 599.5 | 234.8 | 2.55× faster |
| true divide | 3 elements | 260.9 | 102.1 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.8 | 260.2 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,950.4 | 763.2 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,300.0 | 2.56× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 250.7 | 98.0 | 2.56× faster |
| linspace: dtype=bool | 512 samples | 3,940.0 | 1,540.0 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 661.7 | 258.6 | 2.56× faster |
| isclose | 1,024 elements | 11,006.7 | 4,300.3 | 2.56× faster |
| floor | 3 elements | 246.5 | 96.2 | 2.56× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,264.3 | 3,224.8 | 2.56× faster |
| Output reuse: sign | 8 × 3, float64 | 224.2 | 87.5 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,013.3 | 1,174.6 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,024.6 | 1,178.9 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,550.0 | 4,500.0 | 2.57× faster |
| where | 1,024 elements | 1,147.1 | 446.7 | 2.57× faster |
| Output reuse: vecdot | 8 × 3, float64 | 565.2 | 220.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,543.8 | 989.8 | 2.57× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,247.0 | 3,205.2 | 2.57× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,023.5 | 785.0 | 2.58× faster |
| bool | scalar 3 | 200.5 | 77.8 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.1 | 240.6 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.1 | 4,300.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 766.4 | 296.9 | 2.58× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,004.0 | 1,160.5 | 2.59× faster |
| integer operator.invert | 1,024 elements, int64 | 453.8 | 175.2 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,739.5 | 671.1 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,323.4 | 896.1 | 2.59× faster |
| normalize | 1,024 elements | 1,981.7 | 762.9 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 725.0 | 278.9 | 2.60× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,142.0 | 823.5 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 553.1 | 212.5 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 623.4 | 239.5 | 2.60× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,920.8 | 737.3 | 2.61× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,378.0 | 45,818.7 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.0 | 240.6 | 2.61× faster |
| bool | scalar 1,024 | 200.3 | 76.8 | 2.61× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,718.5 | 45,857.0 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 624.2 | 239.1 | 2.61× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.3 | 212.9 | 2.61× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.8 | 238.3 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 411.2 | 157.0 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 258.9 | 98.8 | 2.62× faster |
| atleast 1d | 1,024 elements | 232.5 | 88.8 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 239.5 | 2.62× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,694.3 | 45,682.5 | 2.62× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,469.5 | 45,476.0 | 2.63× faster |
| subtract | 3 elements | 265.4 | 101.0 | 2.63× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,917.7 | 729.7 | 2.63× faster |
| integer operator.power | 1,024 elements, int64 | 1,339.1 | 509.5 | 2.63× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.8 | 237.9 | 2.63× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.0 | 238.3 | 2.63× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,605.0 | 990.0 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.7 | 239.1 | 2.63× faster |
| ceil | 3 elements | 245.9 | 93.4 | 2.63× faster |
| diagonal | 1 × 3 | 470.5 | 178.5 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 5,799.9 | 2.64× faster |
| atleast 1d | 3 elements | 233.5 | 88.5 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,016.8 | 1,143.4 | 2.64× faster |
| fliplr | 1,024 elements | 282.5 | 107.0 | 2.64× faster |
| integer operator.invert | 3 elements, int64 | 258.2 | 97.8 | 2.64× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,250.0 | 1,230.0 | 2.64× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,570.7 | 972.5 | 2.64× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.0 | 239.1 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.9 | 212.1 | 2.64× faster |
| Output reuse: isfinite | 8 × 3, float64 | 219.5 | 83.0 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 727.3 | 275.0 | 2.64× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,324.2 | 878.7 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.5 | 237.5 | 2.65× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,740.2 | 45,238.7 | 2.65× faster |
| integer operator.equal | 1,024 elements, int64 | 461.8 | 174.5 | 2.65× faster |
| where(condition): 1d | 512 elements | 1,165.0 | 440.0 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.7 | 212.1 | 2.65× faster |
| add | 3 elements | 267.0 | 100.8 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,021.9 | 1,140.6 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,025.0 | 1,141.8 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,024.2 | 1,141.4 | 2.65× faster |
| Output reuse: invert | 8 × 3, int64 | 212.0 | 80.0 | 2.65× faster |
| multiply | 3 elements | 266.9 | 100.7 | 2.65× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,271.0 | 44,965.5 | 2.65× faster |
| Output reuse: isnan | 8 × 3, float64 | 218.2 | 82.3 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,900.1 | 2,600.0 | 2.65× faster |
| sign | 1,024 elements | 964.1 | 363.2 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 5,800.0 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.3 | 212.1 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.0 | 238.7 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 666.8 | 250.8 | 2.66× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,547.4 | 3,213.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,750.0 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 665.6 | 250.0 | 2.66× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,571.1 | 3,218.2 | 2.66× faster |
| Arguments: bincount weights | 8 elements | 366.2 | 137.5 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,407.0 | 1,278.1 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.2 | 208.6 | 2.67× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,480.0 | 930.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: negative | 8 × 3, float64 | 218.7 | 82.0 | 2.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 218.2 | 81.8 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,051.6 | 1,143.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 561.3 | 210.2 | 2.67× faster |
| fliplr | 3 elements | 286.0 | 107.0 | 2.67× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,714.2 | 39,169.7 | 2.67× faster |
| Output reuse: floor | 8 × 3, float64 | 215.2 | 80.5 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 562.1 | 210.2 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 5,750.0 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 923.0 | 344.5 | 2.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 563.3 | 210.2 | 2.68× faster |
| integer floor divide | 1,024 elements, int64 | 1,424.8 | 531.5 | 2.68× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,573.0 | 10,278.5 | 2.68× faster |
| integer less equal | 3 elements, int64 | 265.7 | 98.9 | 2.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,930.0 | 1,090.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 14,800.0 | 5,500.0 | 2.69× faster |
| integer equal | 3 elements, int64 | 264.8 | 98.4 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.6 | 207.4 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 555.5 | 206.2 | 2.69× faster |
| Output reuse: rint | 8 × 3, float64 | 208.7 | 77.5 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 467.8 | 173.5 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.2 | 206.3 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 468.0 | 173.4 | 2.70× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,824.9 | 1,416.4 | 2.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 466.9 | 172.7 | 2.70× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,546.3 | 11,294.8 | 2.70× faster |
| linspace: dtype=int64 | 512 samples | 4,280.0 | 1,580.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 5,500.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,500.0 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.4 | 227.3 | 2.71× faster |
| integer operator.greater | 1,024 elements, int64 | 469.8 | 173.2 | 2.71× faster |
| integer remainder | 1,024 elements, int64 | 1,410.3 | 519.8 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| integer less | 3 elements, int64 | 266.8 | 98.3 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 245.5 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,015.2 | 742.2 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.2 | 206.2 | 2.72× faster |
| fmin.different | 3 elements | 287.8 | 105.7 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| integer operator.less | 1,024 elements, int64 | 471.3 | 173.1 | 2.72× faster |
| Output reuse: signbit | 8 × 3, float64 | 212.5 | 78.0 | 2.72× faster |
| Output reuse: abs | 8 × 3, float64 | 219.5 | 80.5 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 5,500.0 | 2.73× faster |
| integer greater | 3 elements, int64 | 268.1 | 98.3 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,412.9 | 517.6 | 2.73× faster |
| integer greater equal | 3 elements, int64 | 268.6 | 98.3 | 2.73× faster |
| less equal | 3 elements | 274.5 | 100.4 | 2.73× faster |
| Array method: all | 1,024 elements | 1,178.9 | 430.8 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,750.0 | 2,100.0 | 2.74× faster |
| less | 3 elements | 271.9 | 99.2 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 661.7 | 241.0 | 2.75× faster |
| integer add | 3 elements, int64 | 264.5 | 96.2 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 487.5 | 177.3 | 2.75× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| not equal | 3 elements | 274.0 | 99.6 | 2.75× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 14,784.8 | 5,371.7 | 2.75× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,909.5 | 43,566.0 | 2.75× faster |
| integer not equal | 3 elements, int64 | 270.3 | 98.2 | 2.75× faster |
| left shift | 3 elements | 265.0 | 96.2 | 2.75× faster |
| equal | 3 elements | 275.2 | 99.7 | 2.76× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 418.2 | 151.5 | 2.76× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 644.9 | 233.6 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,198.8 | 795.7 | 2.76× faster |
| greater | 3 elements | 275.3 | 99.6 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 479.3 | 173.4 | 2.76× faster |
| greater equal | 3 elements | 278.3 | 100.7 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,599.9 | 1,300.0 | 2.77× faster |
| Output reuse: positive | 8 × 3, float64 | 220.5 | 79.5 | 2.77× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,606.0 | 43,104.0 | 2.77× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,991.5 | 38,554.3 | 2.78× faster |
| copy | 1,024 elements | 540.3 | 194.5 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| integer operator.absolute | 3 elements, int64 | 259.6 | 93.4 | 2.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,030.1 | 730.5 | 2.78× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 370.0 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 668.0 | 239.8 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 612.5 | 219.9 | 2.79× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 601.2 | 215.8 | 2.79× faster |
| operator.floordiv | 1,024 elements | 1,436.2 | 515.0 | 2.79× faster |
| integer multiply | 3 elements, int64 | 265.5 | 95.2 | 2.79× faster |
| integer subtract | 3 elements, int64 | 266.2 | 95.4 | 2.79× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,368.0 | 847.3 | 2.79× faster |
| bitwise or | 3 elements | 266.5 | 95.3 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.8 | 221.1 | 2.80× faster |
| Array method: max | 3 elements | 412.3 | 147.3 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.0 | 238.3 | 2.80× faster |
| bitwise and | 3 elements | 265.9 | 94.8 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,398.4 | 854.7 | 2.81× faster |
| integer operator.positive | 3 elements, int64 | 260.3 | 92.7 | 2.81× faster |
| 2D vector unary plus | pre-existing rows | 260.4 | 92.7 | 2.81× faster |
| Output reuse: trunc | 8 × 3, float64 | 215.0 | 76.5 | 2.81× faster |
| atleast 2d | 1,024 elements | 414.8 | 147.5 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| atleast 2d | 3 elements | 413.5 | 147.0 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 661.7 | 235.2 | 2.81× faster |
| 3D vector unary plus | pre-existing rows | 260.8 | 92.7 | 2.81× faster |
| integer power | 3 elements, int64 | 266.0 | 94.5 | 2.82× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 558.2 | 198.0 | 2.82× faster |
| integer pow | 3 elements, int64 | 265.5 | 94.1 | 2.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,525.0 | 895.3 | 2.82× faster |
| right shift | 3 elements | 265.1 | 93.9 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 849.9 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 666.4 | 235.9 | 2.82× faster |
| bitwise xor | 3 elements | 266.9 | 94.5 | 2.83× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,016.5 | 1,421.5 | 2.83× faster |
| Array method: min | 3 elements | 415.1 | 146.9 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.7 | 237.9 | 2.83× faster |
| arange | 3 elements | 296.6 | 104.9 | 2.83× faster |
| diagonal | 32 × 32 | 501.3 | 177.2 | 2.83× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 667.6 | 235.9 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.1 | 218.7 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 670.3 | 236.7 | 2.83× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,581.4 | 3,733.3 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.3 | 238.3 | 2.84× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,317.8 | 5,386.2 | 2.84× faster |
| unravel index | 1,024 elements | 2,008.3 | 705.8 | 2.85× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,428.1 | 501.4 | 2.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 493.4 | 173.2 | 2.85× faster |
| diag | 32 elements | 1,006.2 | 353.2 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 600.8 | 210.7 | 2.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 693.0 | 243.0 | 2.85× faster |
| matmul | 1,024 elements | 926.0 | 324.7 | 2.85× faster |
| nonzero | 3 elements | 409.7 | 143.5 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,253.3 | 3,936.0 | 2.86× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,091.3 | 1,080.0 | 2.86× faster |
| squeeze | 1 × 3 | 281.7 | 98.3 | 2.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 219.5 | 76.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D vector addition | indexed row, tuple as right operand | 562.2 | 195.5 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.9 | 233.6 | 2.88× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 557.8 | 193.9 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,130.9 | 740.6 | 2.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.8 | 243.4 | 2.88× faster |
| where(condition): 2d | 512 × 2 | 4,335.0 | 1,505.0 | 2.88× faster |
| flip | 1,024 elements | 364.5 | 126.5 | 2.88× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,177.0 | 69,471.2 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.4 | 233.6 | 2.88× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,701.7 | 1,283.8 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,505.5 | 868.7 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| flip | 3 elements | 364.7 | 126.3 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.5 | 234.4 | 2.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 615.6 | 212.5 | 2.90× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,378.2 | 1,856.3 | 2.90× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,547.3 | 69,525.0 | 2.90× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,000.5 | 689.8 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 264.0 | 91.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.1 | 4,200.0 | 2.90× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,712.0 | 69,388.5 | 2.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 561.8 | 193.1 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,296.0 | 1,132.8 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,212.5 | 759.0 | 2.92× faster |
| Output reuse: fmin | 8 × 3, float64 | 379.2 | 130.0 | 2.92× faster |
| integer power | 1,024 elements, int64 | 1,313.0 | 449.9 | 2.92× faster |
| integer pow | 1,024 elements, int64 | 1,319.7 | 452.2 | 2.92× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,768.0 | 69,118.5 | 2.92× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 572.4 | 196.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 649.9 | 2.92× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 648.0 | 221.5 | 2.93× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,235.7 | 59,896.0 | 2.93× faster |
| allclose | 1,024 elements | 12,375.0 | 4,226.7 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,953.5 | 667.2 | 2.93× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,299.9 | 2.93× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,120.5 | 59,723.3 | 2.93× faster |
| Output reuse: right shift | 512 × 3, int64 | 647.2 | 220.5 | 2.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 556.8 | 189.5 | 2.94× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,370.5 | 1,146.2 | 2.94× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 694.5 | 236.0 | 2.94× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 657.8 | 223.5 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 403.5 | 137.1 | 2.94× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,863.2 | 35,202.5 | 2.95× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,048.5 | 1,710.7 | 2.95× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,528.0 | 1,873.0 | 2.95× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,261.8 | 7,541.0 | 2.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 686.7 | 232.4 | 2.95× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,248.9 | 3,466.8 | 2.96× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,199.5 | 1,758.5 | 2.96× faster |
| linspace: endpoint=False | 512 samples | 3,020.0 | 1,020.0 | 2.96× faster |
| 3D vector negation | pre-existing rows | 266.3 | 89.9 | 2.96× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,852.7 | 3,663.7 | 2.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 652.5 | 220.2 | 2.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,250.0 | 2.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 561.3 | 189.3 | 2.97× faster |
| mod | 3 elements | 286.3 | 96.5 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.6 | 188.3 | 2.97× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,819.0 | 34,993.0 | 2.97× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,940.0 | 35,030.2 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,049.2 | 690.6 | 2.97× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,943.3 | 654.8 | 2.97× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,635.7 | 34,913.7 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 691.4 | 232.8 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 401.6 | 135.2 | 2.97× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.5 | 222.0 | 2.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 709.0 | 238.3 | 2.98× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,046.1 | 687.5 | 2.98× faster |
| Output reuse: fmax | 8 × 3, float64 | 376.5 | 126.5 | 2.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 584.3 | 195.8 | 2.98× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,128.9 | 1,383.3 | 2.98× faster |
| 3D vector addition | indexed row, tuple as right operand | 586.7 | 196.5 | 2.99× faster |
| intp | scalar 3 | 224.7 | 75.2 | 2.99× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 662.2 | 221.5 | 2.99× faster |
| intp | scalar 1,024 | 225.0 | 75.2 | 2.99× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,579.0 | 16,915.2 | 2.99× faster |
| remainder | 3 elements | 288.9 | 96.6 | 2.99× faster |
| Array method: prod | 3 elements | 484.0 | 161.8 | 2.99× faster |
| column stack | 3 elements | 1,311.3 | 438.0 | 2.99× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,444.7 | 815.8 | 3.00× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,027.0 | 1,342.7 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,099.9 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D vector negation | pre-existing rows | 267.5 | 89.1 | 3.00× faster |
| int64 | scalar 1,024 | 225.2 | 75.0 | 3.00× faster |
| eye | 32 × 32 | 1,050.0 | 349.5 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 403.9 | 134.4 | 3.01× faster |
| int64 | scalar 3 | 225.5 | 75.0 | 3.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 562.8 | 187.0 | 3.01× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,731.0 | 1,239.7 | 3.01× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,437.9 | 3,464.8 | 3.01× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,279.8 | 4,407.8 | 3.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,282.4 | 1,089.1 | 3.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,299.2 | 1,093.8 | 3.02× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,600.0 | 530.0 | 3.02× faster |
| Array method: astype | 1,024 elements | 647.8 | 214.3 | 3.02× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,139.0 | 9,308.5 | 3.02× faster |
| sort | 3 elements, non-monotonic | 620.7 | 205.2 | 3.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 553.3 | 182.8 | 3.03× faster |
| linalg.norm | 1,024 elements | 1,242.7 | 409.9 | 3.03× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,168.7 | 1,704.2 | 3.03× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,321.2 | 4,391.5 | 3.03× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 550.3 | 181.4 | 3.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 588.0 | 193.8 | 3.03× faster |
| diag | 3 elements | 775.5 | 255.5 | 3.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,057.4 | 677.3 | 3.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.4 | 707.0 | 3.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 582.9 | 191.6 | 3.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,455.0 | 478.3 | 3.04× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 558.6 | 183.6 | 3.04× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,559.8 | 7,411.0 | 3.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 581.4 | 191.0 | 3.04× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,108.2 | 1,349.0 | 3.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,457.3 | 478.5 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.1 | 2,200.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,399.9 | 2,100.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,000.0 | 3.05× faster |
| Array method: any | 3 elements | 777.0 | 254.5 | 3.05× faster |
| 3D vector addition | indexed row, tuple as left operand | 579.5 | 189.8 | 3.05× faster |
| Array method: sum | 1,024 elements | 611.2 | 200.0 | 3.06× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,958.0 | 640.0 | 3.06× faster |
| Output reuse: divide | 8 × 3, float64 | 364.0 | 118.8 | 3.07× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,044.5 | 8,485.0 | 3.07× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,344.8 | 6,301.8 | 3.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 241.0 | 78.5 | 3.07× faster |
| Output reuse: add | 8 × 3, float64 | 375.8 | 122.3 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,135.5 | 694.5 | 3.07× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 166,960,116.7 | 54,295,816.7 | 3.08× faster |
| clip | 1,024 elements | 1,989.8 | 646.9 | 3.08× faster |
| count nonzero | 128 values, packed bool | 208.5 | 67.7 | 3.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,118.0 | 685.9 | 3.09× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 569.6 | 184.4 | 3.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,030.7 | 1,304.5 | 3.09× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 811.3 | 262.5 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,799.9 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,745.8 | 564.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,099.9 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,126.2 | 685.5 | 3.10× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.2 | 180.5 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,899.9 | 3.11× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,735.0 | 5,387.0 | 3.11× faster |
| squared distance | 1,024 elements | 1,389.8 | 446.9 | 3.11× faster |
| eye | 2 × 2 | 768.5 | 246.7 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 573.3 | 183.9 | 3.12× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.8 | 224.7 | 3.12× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,058.0 | 659.7 | 3.12× faster |
| random.rand | 1,024 elements | 3,821.2 | 1,224.5 | 3.12× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,227.3 | 6,158.2 | 3.12× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,013.8 | 643.7 | 3.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,200.0 | 3,900.0 | 3.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,200.0 | 3,900.0 | 3.13× faster |
| logical and | 1,024 elements | 1,034.8 | 330.6 | 3.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,415.2 | 1,090.6 | 3.13× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,138.7 | 682.5 | 3.13× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,575.3 | 2,733.7 | 3.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 350.0 | 3.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,749.5 | 74,652.5 | 3.14× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,463.3 | 2,690.1 | 3.15× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,341.2 | 2,648.4 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,999.9 | 3.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,929.0 | 611.8 | 3.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.1 | 3,900.0 | 3.15× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,776.8 | 562.8 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,955.1 | 935.9 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,333.7 | 1,053.7 | 3.16× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,308.1 | 2,624.2 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,014.5 | 635.9 | 3.17× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 826.2 | 260.5 | 3.17× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,142.0 | 74,446.2 | 3.17× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,766.5 | 555.8 | 3.18× faster |
| diff | 3 elements | 1,318.0 | 414.5 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,734.3 | 3,059.3 | 3.18× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,539.8 | 2,682.7 | 3.18× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,496.0 | 783.8 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,850.0 | 3.19× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,556.2 | 2,681.0 | 3.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,044.9 | 639.8 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,027.3 | 633.2 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,900.0 | 3.21× faster |
| 3D vector subtraction | pre-existing rows | 282.9 | 88.3 | 3.21× faster |
| not equal | 1,024 elements | 599.8 | 187.0 | 3.21× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,166.9 | 1,610.5 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 173.0 | 3.21× faster |
| greater equal | 1,024 elements | 600.6 | 186.8 | 3.22× faster |
| Arguments: index tuple | 512 × 3, float64 | 965.0 | 300.0 | 3.22× faster |
| copy | 3 elements | 340.5 | 105.8 | 3.22× faster |
| less equal | 1,024 elements | 601.9 | 186.9 | 3.22× faster |
| floor divide | 1,024 elements | 7,553.0 | 2,340.6 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.1 | 2,200.0 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 725.0 | 3.23× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,585.3 | 6,376.2 | 3.23× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,135.0 | 2,210.0 | 3.23× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 459.8 | 142.2 | 3.23× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 3D vector component-wise division | pre-existing rows | 278.6 | 86.0 | 3.24× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 469.5 | 145.0 | 3.24× faster |
| equal | 1,024 elements | 602.9 | 186.1 | 3.24× faster |
| 2D vector subtraction | pre-existing rows | 281.9 | 86.9 | 3.24× faster |
| 3D vector component-wise multiplication | pre-existing rows | 286.1 | 88.1 | 3.25× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,076.3 | 34,209.8 | 3.25× faster |
| greater | 1,024 elements | 604.3 | 186.1 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 743.8 | 228.9 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 746.9 | 229.7 | 3.25× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 112,303.7 | 34,535.0 | 3.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,000.0 | 615.0 | 3.25× faster |
| matmul | 3 elements | 503.1 | 154.6 | 3.25× faster |
| 2D vector addition | existing row, tuple as right operand | 469.0 | 144.1 | 3.25× faster |
| 3D vector addition | pre-existing rows | 287.9 | 88.5 | 3.26× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 467.3 | 143.5 | 3.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 3,900.0 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 740.0 | 3.26× faster |
| less | 1,024 elements | 599.1 | 183.9 | 3.26× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 5,278.5 | 1,619.3 | 3.26× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,259.3 | 693.0 | 3.26× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,498.3 | 34,198.7 | 3.26× faster |
| Arguments: index tuple | 8 × 3, float64 | 948.7 | 290.5 | 3.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,394.2 | 67,444.0 | 3.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,520.3 | 1,077.3 | 3.27× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,773.3 | 1,154.2 | 3.27× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,927.5 | 589.2 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,450.0 | 1,360.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,199.9 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,199.9 | 2,200.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,567.0 | 4,144.2 | 3.27× faster |
| Output reuse: subtract | 8 × 3, float64 | 376.5 | 115.0 | 3.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 471.9 | 144.1 | 3.28× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,647.5 | 34,083.0 | 3.28× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.5 | 86.5 | 3.28× faster |
| determinant | 32 × 32 | 6,381.2 | 1,947.5 | 3.28× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,136.2 | 33,872.5 | 3.28× faster |
| 2D vector addition | pre-existing rows | 285.0 | 86.8 | 3.28× faster |
| outer | 1,024 elements | 7,476.3 | 2,276.5 | 3.28× faster |
| operator.matmul | 1,024 elements | 948.5 | 288.5 | 3.29× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,850.0 | 3,300.0 | 3.29× faster |
| diff | 1,024 elements | 1,612.3 | 490.2 | 3.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 471.1 | 143.2 | 3.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 376.8 | 114.5 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,913.8 | 67,348.0 | 3.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.4 | 169.1 | 3.30× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 112,426.8 | 34,102.5 | 3.30× faster |
| linalg.det | 32 × 32 | 6,468.7 | 1,961.4 | 3.30× faster |
| integer divide | 3 elements, int64 | 566.2 | 171.6 | 3.30× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 633.2 | 191.5 | 3.31× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 850.3 | 257.0 | 3.31× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 113,265.8 | 34,184.2 | 3.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 668.0 | 201.6 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.5 | 201.6 | 3.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 368.7 | 111.0 | 3.32× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,592.3 | 1,382.3 | 3.32× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,639.3 | 793.7 | 3.33× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,148.8 | 946.5 | 3.33× faster |
| 3D vector subtraction | existing row, tuple as right operand | 487.6 | 146.5 | 3.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 700.0 | 3.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 3,750.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,500.0 | 3.33× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,204.7 | 1,561.2 | 3.33× faster |
| random.rand | 3 elements | 444.3 | 133.3 | 3.33× faster |
| repeat | 1,024 elements | 1,747.5 | 523.2 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 3,800.0 | 3.34× faster |
| cumprod | 1,024 elements | 4,278.5 | 1,278.7 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.1 | 2,000.0 | 3.35× faster |
| operator.left shift | 3 elements | 282.1 | 84.2 | 3.35× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,130.3 | 1,530.8 | 3.35× faster |
| integer operator.not equal | 3 elements, int64 | 284.5 | 84.9 | 3.35× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,311.7 | 689.1 | 3.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,750.0 | 3,800.0 | 3.36× faster |
| 3D vector addition | existing row, tuple as right operand | 488.2 | 145.4 | 3.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 469.8 | 139.9 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,050.0 | 1,800.0 | 3.36× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,320.3 | 690.2 | 3.36× faster |
| integer operator.less equal | 3 elements, int64 | 284.7 | 84.7 | 3.36× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,300.0 | 3.36× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,300.0 | 3.36× faster |
| integer operator.equal | 3 elements, int64 | 285.3 | 84.8 | 3.36× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 463.0 | 137.5 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,800.0 | 3.37× faster |
| integer operator.less | 3 elements, int64 | 285.6 | 84.8 | 3.37× faster |
| logical or | 1,024 elements | 1,035.0 | 306.9 | 3.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,011.3 | 596.1 | 3.37× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,181.5 | 1,535.5 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,699.9 | 800.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 799.9 | 3.38× faster |
| array equiv | 3 elements | 1,131.2 | 335.0 | 3.38× faster |
| count nonzero | 16,384 values, packed bool | 789.0 | 233.5 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,006.6 | 593.7 | 3.38× faster |
| integer operator.bitwise and | 3 elements, int64 | 285.3 | 84.4 | 3.38× faster |
| count nonzero | 1,024 elements | 590.0 | 174.5 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 461.7 | 136.5 | 3.38× faster |
| operator.right shift | 3 elements | 283.0 | 83.7 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 692.6 | 204.7 | 3.38× faster |
| integer operator.greater equal | 3 elements, int64 | 287.0 | 84.8 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| operator.xor | 3 elements | 282.2 | 83.3 | 3.39× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,907.5 | 1,152.5 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 3,800.0 | 3.39× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,597.5 | 1,354.0 | 3.40× faster |
| 2D vector addition | existing row, tuple as left operand | 468.7 | 138.0 | 3.40× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.1 | 2,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 491.7 | 144.6 | 3.40× faster |
| integer true divide | 3 elements, int64 | 583.7 | 171.6 | 3.40× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,886.8 | 1,435.5 | 3.40× faster |
| integer operator.add | 3 elements, int64 | 282.0 | 82.8 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,850.0 | 3.41× faster |
| integer operator.bitwise or | 3 elements, int64 | 284.2 | 83.4 | 3.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 472.6 | 138.6 | 3.41× faster |
| random.uniform | 1,024 elements | 4,713.7 | 1,380.5 | 3.41× faster |
| integer operator.greater | 3 elements, int64 | 289.7 | 84.8 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,800.0 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,800.0 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 791.2 | 231.3 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,934.8 | 564.8 | 3.43× faster |
| 3D vector subtraction | existing row, tuple as left operand | 485.8 | 141.8 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.1 | 2,100.0 | 3.43× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,360.2 | 688.3 | 3.43× faster |
| vstack | 1,024 elements | 1,938.0 | 565.0 | 3.43× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,181.7 | 344.3 | 3.43× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,650.0 | 3,100.0 | 3.44× faster |
| integer operator.multiply | 3 elements, int64 | 284.4 | 82.7 | 3.44× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,559.0 | 1,034.5 | 3.44× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 17,105.0 | 4,966.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| integer operator.subtract | 3 elements, int64 | 282.8 | 82.1 | 3.44× faster |
| logical xor | 1,024 elements | 937.2 | 271.7 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 718.0 | 207.8 | 3.45× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,940.5 | 561.5 | 3.46× faster |
| squared length | 16,384 values, packed bool | 788.8 | 227.7 | 3.46× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,456.8 | 420.5 | 3.46× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,291.2 | 2,956.5 | 3.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 488.6 | 140.3 | 3.48× faster |
| rollaxis | 1 × 3 | 532.0 | 152.7 | 3.48× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,009.5 | 576.8 | 3.48× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,405.0 | 690.0 | 3.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,952.2 | 1,133.8 | 3.49× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,290.0 | 370.0 | 3.49× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 23,540.6 | 6,749.3 | 3.49× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,385.0 | 682.2 | 3.50× faster |
| dot | 1,024 elements | 840.6 | 240.4 | 3.50× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,700.0 | 1,343.2 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,999.9 | 2,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,999.9 | 2,000.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 725.0 | 207.0 | 3.50× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,997.3 | 570.2 | 3.50× faster |
| all | 1,024 elements | 1,595.9 | 455.3 | 3.51× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 462.6 | 131.9 | 3.51× faster |
| Arguments: unique equal nan | 512 elements | 7,925.0 | 2,260.0 | 3.51× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 469.2 | 133.8 | 3.51× faster |
| positive | 1,024 elements | 656.2 | 186.9 | 3.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 651.6 | 185.2 | 3.52× faster |
| trace | 32 × 32 | 784.8 | 223.0 | 3.52× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 104,134.5 | 29,589.5 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,195.3 | 906.3 | 3.53× faster |
| Arguments: searchsorted right | 8 elements | 658.0 | 186.5 | 3.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,210.0 | 3.53× faster |
| broadcast arrays | 3 elements | 862.3 | 244.3 | 3.53× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 629.7 | 178.1 | 3.54× faster |
| rollaxis | 16 × 64 | 540.3 | 152.7 | 3.54× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 540.0 | 3.54× faster |
| broadcast arrays | 1,024 elements | 862.8 | 243.8 | 3.54× faster |
| 3D vector addition | existing row, tuple as left operand | 493.3 | 139.3 | 3.54× faster |
| Output reuse: round | 512 × 3, float64 | 847.2 | 239.3 | 3.54× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,190.3 | 53,408.0 | 3.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 647.7 | 182.8 | 3.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,035.9 | 574.2 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 658.6 | 185.5 | 3.55× faster |
| inner | 1,024 elements | 980.7 | 276.0 | 3.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,126.2 | 598.0 | 3.56× faster |
| Output reuse: mean | 512 × 3, float64 | 5,324.3 | 1,497.5 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,199.9 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,778.5 | 1,343.3 | 3.56× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,552.8 | 53,482.0 | 3.56× faster |
| identity | 32 × 32 | 1,356.7 | 380.2 | 3.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 635.9 | 178.1 | 3.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,030.9 | 568.7 | 3.57× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 478.4 | 134.0 | 3.57× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,344.5 | 936.0 | 3.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 657.0 | 183.6 | 3.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,799.9 | 1,900.0 | 3.58× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 708.0 | 197.7 | 3.58× faster |
| array equal | 3 elements | 977.0 | 272.5 | 3.59× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,875.0 | 1,080.8 | 3.59× faster |
| variable-count repeat | 8 elements, int64, contiguous | 899.9 | 250.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,002.0 | 555.5 | 3.60× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,922.5 | 533.0 | 3.61× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 647.3 | 178.9 | 3.62× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,192.9 | 1,434.8 | 3.62× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,719.0 | 6,829.8 | 3.62× faster |
| logical not | 1,024 elements | 692.9 | 191.4 | 3.62× faster |
| ravel multi index | 3 elements | 680.5 | 187.7 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 668.4 | 184.4 | 3.62× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,169.2 | 873.5 | 3.63× faster |
| divmod | 3 elements | 605.8 | 166.7 | 3.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,437.1 | 670.3 | 3.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.4 | 183.6 | 3.64× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 494.9 | 135.9 | 3.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,035.9 | 2,480.9 | 3.64× faster |
| integer operator.matmul | 3 elements, int64 | 501.1 | 137.4 | 3.65× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,222.0 | 1,431.5 | 3.65× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 556.3 | 152.3 | 3.65× faster |
| Output reuse: prod | 512 × 3, float64 | 3,815.0 | 1,044.0 | 3.65× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,127.3 | 581.6 | 3.66× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,204.5 | 876.0 | 3.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,075.4 | 567.2 | 3.66× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.9 | 50.8 | 3.66× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,734.8 | 55,912.7 | 3.66× faster |
| Output reuse: maximum | 8 × 3, float64 | 376.2 | 102.8 | 3.66× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,509.8 | 685.2 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 635.5 | 173.4 | 3.66× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,519.5 | 687.5 | 3.66× faster |
| Output reuse: minimum | 8 × 3, float64 | 375.0 | 102.2 | 3.67× faster |
| trace | 1 × 3 | 757.5 | 206.5 | 3.67× faster |
| array equiv | 1,024 elements | 1,554.7 | 423.8 | 3.67× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,379.8 | 375.9 | 3.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 666.8 | 181.6 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,844.1 | 1,046.9 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,266.4 | 888.3 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,327.7 | 903.9 | 3.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 180.5 | 3.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,847.3 | 1,043.4 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,899.9 | 1,600.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,995.0 | 541.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 799.9 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,850.0 | 1,043.4 | 3.69× faster |
| Array protocol: iter | 3 int64 elements | 399.6 | 108.3 | 3.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 548.0 | 148.4 | 3.69× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,102.0 | 2,465.2 | 3.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.5 | 181.3 | 3.69× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,011.5 | 1,356.2 | 3.70× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,195.7 | 864.8 | 3.70× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 626.6 | 169.5 | 3.70× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 190.6 | 51.6 | 3.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.8 | 150.8 | 3.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,918.0 | 1,057.5 | 3.70× faster |
| Arguments: take clip | 8 × 3, float64 | 717.0 | 193.5 | 3.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,299.9 | 1,700.0 | 3.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 559.0 | 150.8 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 550.4 | 148.4 | 3.71× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,364.0 | 3,334.3 | 3.71× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 318,350.3 | 85,842.0 | 3.71× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,198.3 | 862.0 | 3.71× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 191.4 | 51.6 | 3.71× faster |
| ix | 1,024 elements | 1,542.8 | 415.4 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.8 | 150.0 | 3.72× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,829.3 | 1,029.0 | 3.72× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,974.5 | 3,482.0 | 3.73× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 192.2 | 51.6 | 3.73× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,206.2 | 860.0 | 3.73× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,849.0 | 2,638.8 | 3.73× faster |
| Output reuse: positive | 512 × 3, float64 | 760.0 | 203.5 | 3.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,120.7 | 567.2 | 3.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,069.9 | 552.7 | 3.74× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,175.5 | 1,649.0 | 3.74× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,098.0 | 560.2 | 3.75× faster |
| flatnonzero | 3 elements | 769.0 | 205.3 | 3.75× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 729.0 | 194.5 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 240.0 | 3.75× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,461.0 | 3,322.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 630.9 | 168.0 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,366.8 | 896.1 | 3.76× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,213.5 | 854.8 | 3.76× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,004.0 | 532.5 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 635.2 | 168.7 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 630.1 | 167.2 | 3.77× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 194.5 | 51.6 | 3.77× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 185.9 | 49.2 | 3.78× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,357.8 | 53,275.0 | 3.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,242.5 | 857.7 | 3.78× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,662.7 | 53,275.0 | 3.79× faster |
| distance | 1,024 elements | 1,852.5 | 489.0 | 3.79× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 263,470.0 | 69,549.5 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 634.0 | 167.2 | 3.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,116.0 | 557.8 | 3.79× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,525.5 | 27,017.7 | 3.79× faster |
| vstack | 3 elements | 1,403.7 | 369.5 | 3.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.0 | 500.0 | 3.80× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 265,447.5 | 69,771.8 | 3.80× faster |
| squared length | 1,024 elements | 878.5 | 230.7 | 3.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,634.8 | 690.6 | 3.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,145.0 | 4,490.0 | 3.82× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,209.7 | 840.5 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,615.0 | 1,470.0 | 3.82× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,411.7 | 69,122.0 | 3.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,420.7 | 893.8 | 3.83× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 317,624.2 | 82,946.8 | 3.83× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,960.0 | 1,033.2 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,254.2 | 326.7 | 3.84× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,758.5 | 978.2 | 3.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,272.7 | 850.8 | 3.85× faster |
| array equal | 1,024 elements | 1,382.7 | 359.0 | 3.85× faster |
| squared length | 128 values, stepped bool | 255.3 | 66.2 | 3.85× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 317,982.5 | 82,467.5 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,548.0 | 2,475.8 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 16,199.2 | 4,198.7 | 3.86× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,170.2 | 820.5 | 3.86× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,120.0 | 1,065.8 | 3.87× faster |
| cross | 1,024 × 3 | 16,627.5 | 4,300.5 | 3.87× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,320.8 | 858.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 800.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 799.9 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 799.9 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 19,361.0 | 4,995.0 | 3.88× faster |
| ix | 3 elements | 1,552.5 | 400.1 | 3.88× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 268,052.8 | 68,991.3 | 3.89× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,272.7 | 842.0 | 3.89× faster |
| identity | 2 × 2 | 1,075.8 | 276.8 | 3.89× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 696.5 | 178.9 | 3.89× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,848.5 | 988.5 | 3.89× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 876.3 | 225.0 | 3.89× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,727.3 | 1,469.5 | 3.90× faster |
| interp.unordered | 3 elements | 692.2 | 177.5 | 3.90× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,915.0 | 490.0 | 3.91× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 112,125.5 | 28,627.5 | 3.92× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,524.3 | 899.0 | 3.92× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,937.5 | 749.0 | 3.92× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 325,913.7 | 82,988.3 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 697.3 | 177.3 | 3.93× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,302.8 | 331.3 | 3.93× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,911.0 | 5,060.4 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 692.6 | 175.8 | 3.94× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,525.5 | 1,148.2 | 3.94× faster |
| full like | 3 elements | 692.3 | 175.5 | 3.94× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 2,800.0 | 3.95× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,857.5 | 976.0 | 3.95× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,151.0 | 1,050.2 | 3.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,468.0 | 1,129.5 | 3.96× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,441.3 | 1,120.7 | 3.96× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,700.1 | 2,700.0 | 3.96× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,263.7 | 571.1 | 3.96× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,431.5 | 1,369.5 | 3.97× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,781.2 | 953.2 | 3.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,556.2 | 1,147.0 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,737.5 | 2,448.8 | 3.98× faster |
| Output reuse: greater equal | 8 × 3, float64 | 381.0 | 95.8 | 3.98× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,297.3 | 577.0 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,767.6 | 694.5 | 3.98× faster |
| Output reuse: greater | 8 × 3, float64 | 382.0 | 95.8 | 3.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 799.9 | 200.0 | 4.00× faster |
| integer operator.true divide | 3 elements, int64 | 584.2 | 146.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,999.9 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 899.9 | 4.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,581.5 | 1,645.3 | 4.00× faster |
| argmax | 1,024 elements | 1,249.3 | 312.3 | 4.00× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,119.7 | 1,029.0 | 4.00× faster |
| vecdot | 3 elements | 504.5 | 126.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,786.3 | 694.1 | 4.01× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,727.0 | 1,177.3 | 4.02× faster |
| stack | 1,024 elements | 1,882.6 | 467.6 | 4.03× faster |
| Arguments: take wrap | 8 × 3, float64 | 735.0 | 182.5 | 4.03× faster |
| Output reuse: less equal | 8 × 3, float64 | 387.8 | 96.3 | 4.03× faster |
| Output reuse: less | 8 × 3, float64 | 382.5 | 94.8 | 4.04× faster |
| Output reuse: equal | 8 × 3, float64 | 386.8 | 95.7 | 4.04× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,254.0 | 804.0 | 4.05× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,489.0 | 1,108.0 | 4.05× faster |
| interp.unordered | 1,024 elements | 41,941.5 | 10,350.8 | 4.05× faster |
| Array protocol: repr | 1,024 int64 elements | 15,866.0 | 3,914.6 | 4.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,378.5 | 832.8 | 4.06× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,018.8 | 14,776.5 | 4.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,585.0 | 390.0 | 4.06× faster |
| interp | 3 elements | 683.0 | 168.0 | 4.07× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,504.7 | 25,187.5 | 4.07× faster |
| Output reuse: not equal | 8 × 3, float64 | 384.7 | 94.5 | 4.07× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 250,252.5 | 61,451.0 | 4.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,320.7 | 569.5 | 4.07× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,899.9 | 1,200.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,899.9 | 1,200.0 | 4.08× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 250,785.0 | 61,254.7 | 4.09× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,671.7 | 8,952.0 | 4.10× faster |
| searchsorted | 3 elements | 619.5 | 151.0 | 4.10× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,407.2 | 56,880.3 | 4.10× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 201,246.7 | 48,958.5 | 4.11× faster |
| where | 3 elements | 534.4 | 130.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 899.9 | 4.11× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,555.7 | 864.3 | 4.11× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,272.5 | 49,143.0 | 4.12× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,060.3 | 56,864.0 | 4.12× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 120,201.2 | 29,195.7 | 4.12× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,521.0 | 368.5 | 4.13× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,384.3 | 9,777.0 | 4.13× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.3 | 208.3 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 852.0 | 205.5 | 4.15× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,786.0 | 1,153.5 | 4.15× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,112.7 | 749.3 | 4.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,168.0 | 761.7 | 4.16× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 707.0 | 169.9 | 4.16× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,120.0 | 749.5 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,262.1 | 303.1 | 4.16× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,595.7 | 383.3 | 4.16× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,160.0 | 998.0 | 4.17× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,125.7 | 749.7 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,177.0 | 761.7 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,477.0 | 833.2 | 4.17× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,780.0 | 11,909.8 | 4.18× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,156.0 | 992.7 | 4.19× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,165.0 | 994.3 | 4.19× faster |
| degrees | 1,024 elements | 1,221.2 | 291.3 | 4.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,382.0 | 568.0 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 718.0 | 171.1 | 4.20× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,194.2 | 761.0 | 4.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,280.1 | 781.3 | 4.20× faster |
| repeat | 3 elements | 601.7 | 143.2 | 4.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,282.8 | 780.5 | 4.21× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,200.5 | 760.7 | 4.21× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 566.0 | 134.5 | 4.21× faster |
| rad2deg | 1,024 elements | 1,225.2 | 291.0 | 4.21× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,001.3 | 949.7 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,096.8 | 969.3 | 4.23× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,327.3 | 24,187.8 | 4.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,506.5 | 828.8 | 4.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,498.5 | 826.7 | 4.23× faster |
| cumsum | 1,024 elements | 4,297.5 | 1,015.5 | 4.23× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,925.3 | 454.2 | 4.24× faster |
| around | 1,024 elements | 919.0 | 216.2 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| full | 3 elements | 544.0 | 127.7 | 4.26× faster |
| hypot | 1,024 elements | 3,055.7 | 716.4 | 4.27× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,119.8 | 730.5 | 4.27× faster |
| Arguments: ones like shape | 8 × 3, float64 | 876.2 | 205.0 | 4.27× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,095.7 | 723.7 | 4.28× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,918.0 | 448.3 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,402.0 | 793.4 | 4.29× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 744.7 | 173.5 | 4.29× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,179.5 | 971.7 | 4.30× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 489.5 | 113.7 | 4.30× faster |
| Output reuse: argmax | 8 × 3, float64 | 619.8 | 142.5 | 4.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,080.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| vecdot | 1,024 elements | 938.8 | 215.3 | 4.36× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,801.2 | 870.7 | 4.37× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,797.3 | 869.5 | 4.37× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,097.0 | 45,927.8 | 4.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,591.0 | 591.4 | 4.38× faster |
| meshgrid | two 32-element vectors | 7,122.5 | 1,625.5 | 4.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,482.4 | 794.5 | 4.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,620.5 | 369.5 | 4.39× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,181.8 | 952.7 | 4.39× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,480.1 | 564.8 | 4.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 615.5 | 140.0 | 4.40× faster |
| Arguments: index range | 8 × 3, float64 | 1,267.7 | 287.5 | 4.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,402.7 | 770.3 | 4.42× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 203,254.3 | 45,982.3 | 4.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,370.0 | 50,759.3 | 4.42× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,733.5 | 45,837.3 | 4.42× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,239.7 | 45,263.0 | 4.42× faster |
| round | 1,024 elements | 838.1 | 189.4 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 225,477.7 | 50,908.5 | 4.43× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 370.0 | 4.43× faster |
| operator.matmul | 3 elements | 524.2 | 118.3 | 4.43× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,124.8 | 704.2 | 4.44× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,747.5 | 45,885.3 | 4.44× faster |
| integer true divide | 1,024 elements, int64 | 1,745.8 | 392.8 | 4.44× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,524.3 | 791.8 | 4.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,626.6 | 589.8 | 4.45× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,476.0 | 22,995.0 | 4.46× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,485.0 | 780.0 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,639.8 | 590.6 | 4.47× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 685.0 | 153.3 | 4.47× faster |
| integer divide | 1,024 elements, int64 | 1,758.7 | 393.0 | 4.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,608.8 | 1,029.7 | 4.48× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,578.0 | 22,900.0 | 4.48× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,380.0 | 1,200.0 | 4.48× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,008.0 | 9,781.2 | 4.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 477.0 | 106.0 | 4.50× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 477.2 | 106.0 | 4.50× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,874.5 | 45,003.5 | 4.51× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,179.2 | 22,860.8 | 4.51× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,304.8 | 9,585.7 | 4.52× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,526.6 | 558.6 | 4.52× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,786.2 | 394.3 | 4.53× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,715.3 | 2,364.3 | 4.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,423.4 | 534.4 | 4.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,666.3 | 1,028.5 | 4.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.4 | 557.0 | 4.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,175.8 | 698.5 | 4.55× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 17,874.2 | 3,928.8 | 4.55× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,764.8 | 22,561.7 | 4.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,174.5 | 696.8 | 4.56× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,581.3 | 566.4 | 4.56× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,799.3 | 394.7 | 4.56× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,781.5 | 390.8 | 4.56× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,780.0 | 390.0 | 4.56× faster |
| broadcast shapes | 1,024 elements | 866.2 | 189.7 | 4.57× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,187.8 | 698.2 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,455.0 | 1,190.0 | 4.58× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,800.8 | 392.5 | 4.59× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,731.3 | 376.5 | 4.60× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,177.0 | 690.7 | 4.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,343.8 | 292.0 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,403.1 | 304.7 | 4.61× faster |
| take | 3 elements | 650.5 | 141.2 | 4.61× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 719.9 | 156.3 | 4.61× faster |
| hstack | 1,024 elements | 1,490.1 | 323.0 | 4.61× faster |
| Output reuse: hypot | 8 × 3, float64 | 431.2 | 93.3 | 4.62× faster |
| broadcast shapes | 3 elements | 879.2 | 189.7 | 4.63× faster |
| Array protocol: contains | 1,024 int64 elements | 1,208.5 | 260.4 | 4.64× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 298.4 | 64.1 | 4.66× faster |
| Array method: mean | 1,024 elements | 1,653.3 | 354.7 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,373.0 | 720.3 | 4.68× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 296.9 | 63.3 | 4.69× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,514.0 | 322.5 | 4.69× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,105.2 | 661.3 | 4.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 349.9 | 4.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,623.0 | 553.9 | 4.74× faster |
| ptp | 1,024 elements | 1,752.0 | 369.5 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,222.3 | 467.2 | 4.76× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,912.3 | 46,324.0 | 4.77× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,555.2 | 46,427.5 | 4.77× faster |
| moveaxis | 1 × 3 | 1,753.0 | 367.0 | 4.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 899.9 | 4.78× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 445.7 | 93.0 | 4.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,757.2 | 365.9 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,249.6 | 260.2 | 4.80× faster |
| ravel multi index | 1,024 elements | 3,721.5 | 773.7 | 4.81× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,814.7 | 42,373.2 | 4.81× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,332.2 | 42,257.8 | 4.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 293.8 | 60.9 | 4.82× faster |
| moveaxis | 16 × 64 | 1,749.2 | 362.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,030.0 | 6,420.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,665.2 | 344.5 | 4.83× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,825.0 | 5,750.0 | 4.84× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,912.3 | 806.5 | 4.85× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 446.7 | 92.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 975.4 | 200.8 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 976.6 | 200.8 | 4.86× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,125.7 | 642.5 | 4.86× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 448.2 | 92.0 | 4.87× faster |
| around | 3 elements | 681.2 | 139.8 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,268.0 | 259.8 | 4.88× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 190,103.8 | 38,921.2 | 4.88× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,629.3 | 38,796.2 | 4.89× faster |
| Array method: sum | 3 elements | 408.1 | 83.5 | 4.89× faster |
| Array method: any | 1,024 elements | 1,264.7 | 257.2 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,551.0 | 518.3 | 4.92× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,996.0 | 20,904.3 | 4.93× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 460.0 | 4.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,520.0 | 6,385.0 | 4.94× faster |
| argsort | 3 elements, non-monotonic | 795.0 | 160.8 | 4.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,481.3 | 702.3 | 4.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,989.0 | 804.3 | 4.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,384.0 | 682.0 | 4.96× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,023.3 | 810.5 | 4.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,013.2 | 808.2 | 4.97× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 440.0 | 4.98× faster |
| argmin | 3 elements | 719.8 | 144.5 | 4.98× faster |
| Output reuse: left shift | 8 × 3, int64 | 445.2 | 89.3 | 4.99× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 846.1 | 169.5 | 4.99× faster |
| indices | 32 × 32 | 2,520.5 | 504.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,380.9 | 275.8 | 5.01× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,575.0 | 5,705.0 | 5.01× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,493.2 | 37,617.5 | 5.01× faster |
| Output reuse: right shift | 8 × 3, int64 | 446.0 | 89.0 | 5.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,555.0 | 310.0 | 5.02× faster |
| Arguments: fromiter count | 512 Python integers | 7,275.0 | 1,450.0 | 5.02× faster |
| 2D vector cross product | pre-existing rows | 354.0 | 70.5 | 5.02× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,076.5 | 37,603.2 | 5.03× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 853.1 | 169.5 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,205.0 | 5,000.0 | 5.04× faster |
| take | 1,024 elements | 2,461.7 | 487.8 | 5.05× faster |
| broadcast to | 1,024 elements | 1,523.7 | 301.5 | 5.05× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,874.3 | 567.7 | 5.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,254.7 | 247.7 | 5.07× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,310.0 | 4,990.0 | 5.07× faster |
| nonzero | 1,024 elements | 2,998.0 | 590.2 | 5.08× faster |
| broadcast to | 3 elements | 1,534.3 | 301.7 | 5.08× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 407.7 | 80.0 | 5.10× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,407.4 | 275.8 | 5.10× faster |
| inner | 3 elements | 548.0 | 106.7 | 5.13× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 166,684.8 | 32,461.0 | 5.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,869.9 | 558.6 | 5.14× faster |
| stack | 3 elements | 1,394.0 | 271.2 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,271.5 | 246.9 | 5.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,345.5 | 261.0 | 5.16× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 450.0 | 5.16× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,411.3 | 38,854.5 | 5.16× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 580.0 | 5.17× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 201,627.3 | 38,947.0 | 5.18× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,665.2 | 514.8 | 5.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 420.0 | 5.19× faster |
| zeros like: dtype=bool | 8 elements | 780.0 | 150.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 249.9 | 5.20× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,534.5 | 38,735.3 | 5.20× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,295.2 | 38,673.7 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,850.0 | 4,960.0 | 5.21× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,444.0 | 38,328.8 | 5.23× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,905.0 | 4,950.0 | 5.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,756.0 | 38,307.3 | 5.24× faster |
| argmax | 3 elements | 748.3 | 142.8 | 5.24× faster |
| array | 1,024 elements | 20,993.5 | 4,004.3 | 5.24× faster |
| sum | 1,024 elements | 1,111.1 | 211.8 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 400.0 | 5.25× faster |
| amax | 1,024 elements | 1,000.8 | 190.6 | 5.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,570.0 | 1,060.0 | 5.25× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,340.6 | 1,015.6 | 5.26× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,496.5 | 284.5 | 5.26× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,499.3 | 285.0 | 5.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,905.0 | 38,377.3 | 5.26× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,924.8 | 38,300.0 | 5.27× faster |
| amin | 1,024 elements | 1,002.7 | 190.2 | 5.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 896.9 | 169.9 | 5.28× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 900.8 | 170.3 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,355.5 | 1,012.5 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,645.0 | 5,020.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,599.9 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,599.9 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| flatnonzero | 1,024 elements | 3,385.0 | 634.0 | 5.34× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,102.5 | 581.0 | 5.34× faster |
| zeros like | 1,024 elements | 910.2 | 170.2 | 5.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,085.2 | 575.8 | 5.36× faster |
| fromiter | 1,024 elements | 14,110.5 | 2,630.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,700.8 | 2,553.1 | 5.37× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,845.0 | 5,000.0 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,721.9 | 2,553.5 | 5.37× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,091.5 | 574.5 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,699.9 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,099.0 | 573.5 | 5.40× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,316.5 | 1,166.2 | 5.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,610.2 | 665.6 | 5.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,828.9 | 2,549.6 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,020.0 | 4,980.0 | 5.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,026.6 | 557.0 | 5.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,853.5 | 2,547.7 | 5.44× faster |
| argwhere | 1,024 elements | 4,021.7 | 738.9 | 5.44× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.7 | 343.5 | 5.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 410.0 | 5.46× faster |
| zeros like: dtype=int | 512 elements | 930.0 | 170.0 | 5.47× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 549.9 | 100.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,399.9 | 800.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,285.0 | 4,960.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,824.6 | 2,508.2 | 5.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,633.0 | 295.5 | 5.53× faster |
| zeros like: dtype=float | 512 elements | 940.0 | 170.0 | 5.53× faster |
| interp | 1,024 elements | 4,818.3 | 871.0 | 5.53× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 867.2 | 156.3 | 5.55× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,926.5 | 1,787.8 | 5.55× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,143.0 | 565.6 | 5.56× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,254.7 | 32,244.2 | 5.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,987.1 | 2,510.9 | 5.57× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,505.3 | 32,196.5 | 5.58× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,468.3 | 33,752.7 | 5.58× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,893.2 | 32,172.7 | 5.59× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,680.0 | 300.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,323.8 | 2,557.0 | 5.60× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,324.2 | 32,143.7 | 5.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,357.4 | 2,559.0 | 5.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,338.3 | 2,555.5 | 5.61× faster |
| Output reuse: var | 512 × 3, float64 | 13,421.5 | 2,392.0 | 5.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,343.0 | 2,553.9 | 5.62× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,130.8 | 33,662.7 | 5.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,177.3 | 564.1 | 5.63× faster |
| round | 3 elements | 625.5 | 110.7 | 5.65× faster |
| Output reuse: amax | 8 × 3, float64 | 1,248.5 | 220.7 | 5.66× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,547.3 | 35,593.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,699.9 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 202,309.5 | 35,629.3 | 5.68× faster |
| split | 1,024 elements | 4,383.5 | 771.2 | 5.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,280.1 | 2,510.9 | 5.69× faster |
| Output reuse: stack | 8 × 3, float64 | 1,601.7 | 281.5 | 5.69× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 889.5 | 156.3 | 5.69× faster |
| unique: return index | 512 elements | 13,265.0 | 2,330.0 | 5.69× faster |
| fabs | 1,024 elements | 1,579.2 | 277.0 | 5.70× faster |
| expand dims | 1,024 elements | 1,079.8 | 189.2 | 5.71× faster |
| expand dims | 3 elements | 1,077.3 | 188.7 | 5.71× faster |
| Output reuse: std | 512 × 3, float64 | 13,984.2 | 2,449.5 | 5.71× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,484.0 | 782.0 | 5.73× faster |
| 3D vector dot product | pre-existing rows | 412.0 | 71.9 | 5.73× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 497,263.0 | 86,707.0 | 5.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,359.0 | 585.2 | 5.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,900.0 | 330.0 | 5.76× faster |
| dot | 3 elements | 415.7 | 72.1 | 5.77× faster |
| array split | 1,024 elements | 4,023.5 | 695.5 | 5.79× faster |
| 2D vector dot product | pre-existing rows | 410.6 | 70.8 | 5.80× faster |
| Output reuse: amin | 8 × 3, float64 | 1,259.7 | 217.3 | 5.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,613.7 | 2,512.9 | 5.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,434.7 | 590.5 | 5.82× faster |
| meshgrid | two 3-element vectors | 6,482.5 | 1,114.0 | 5.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,425.5 | 587.8 | 5.83× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,861.0 | 2,720.3 | 5.83× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,515.0 | 430.0 | 5.85× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,364.7 | 16,810.2 | 5.85× faster |
| Output reuse: stack | 512 × 3, float64 | 4,448.5 | 760.0 | 5.85× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,460.0 | 590.0 | 5.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,948.0 | 1,012.9 | 5.87× faster |
| split | 3 elements | 3,818.3 | 649.5 | 5.88× faster |
| array split | 3 elements | 3,418.0 | 580.5 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,442.3 | 584.5 | 5.89× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 451.6 | 76.6 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 452.3 | 76.6 | 5.91× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,912.5 | 492.7 | 5.91× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 453.1 | 76.6 | 5.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,022.3 | 172.7 | 5.92× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 453.9 | 76.6 | 5.93× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,461.3 | 415.0 | 5.93× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 145.0 | 5.93× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,530.0 | 2,280.0 | 5.93× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 454.7 | 76.6 | 5.94× faster |
| Arguments: var correction | 512 × 3, float64 | 13,505.0 | 2,270.0 | 5.95× faster |
| Array method: mean | 3 elements | 1,433.5 | 239.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place floor divide | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,548.7 | 1,588.8 | 6.01× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,540.0 | 2,250.0 | 6.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,870.0 | 310.0 | 6.03× faster |
| argmin | 1,024 elements | 1,237.5 | 204.8 | 6.04× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,927.3 | 1,640.7 | 6.05× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,393.0 | 3,037.7 | 6.05× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,257.0 | 207.0 | 6.07× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 130.0 | 6.08× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 130.0 | 6.08× faster |
| bincount | 1,024 elements | 1,577.5 | 259.5 | 6.08× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 456.2 | 75.0 | 6.08× faster |
| nansum | 1,024 elements, finite/NaN | 4,562.5 | 749.3 | 6.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 305.0 | 6.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 300.0 | 6.10× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,220.0 | 2,330.0 | 6.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,145.0 | 2,310.0 | 6.12× faster |
| Arguments: std correction | 512 × 3, float64 | 14,175.0 | 2,310.0 | 6.14× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,084.3 | 176.5 | 6.14× faster |
| deg2rad | 1,024 elements | 1,224.2 | 199.1 | 6.15× faster |
| radians | 1,024 elements | 1,225.7 | 198.9 | 6.16× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 466.0 | 75.5 | 6.17× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,793.8 | 290.0 | 6.19× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,679.3 | 2,373.0 | 6.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 900.0 | 6.22× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,360.0 | 540.0 | 6.22× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,134.0 | 7,062.7 | 6.25× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,345.0 | 375.0 | 6.25× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 600.0 | 6.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 749.9 | 6.27× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 470.5 | 75.0 | 6.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,191.0 | 508.6 | 6.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,462.5 | 550.8 | 6.29× faster |
| random.randint | 1,024 elements | 8,067.2 | 1,283.3 | 6.29× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,211.0 | 29,858.2 | 6.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,886.2 | 29,904.3 | 6.32× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,347.0 | 29,766.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 300.0 | 6.33× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,790.7 | 282.8 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 370.0 | 6.35× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 170.0 | 6.35× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,183.8 | 29,603.2 | 6.36× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,873.5 | 29,660.8 | 6.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,716.0 | 29,613.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,317.7 | 983.7 | 6.42× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,966.7 | 29,412.0 | 6.42× faster |
| isneginf | 1,024 elements | 1,337.0 | 207.3 | 6.45× faster |
| cumsum | 3 elements | 922.0 | 142.5 | 6.47× faster |
| Arguments: interp period | 8 elements | 5,940.0 | 917.5 | 6.47× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 375.0 | 57.8 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,656.0 | 29,427.0 | 6.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 376.6 | 57.8 | 6.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,650.0 | 405.0 | 6.54× faster |
| Arguments: take clip | 512 × 3, float64 | 3,720.0 | 565.0 | 6.58× faster |
| diagflat | 32 elements | 2,741.0 | 413.0 | 6.64× faster |
| ones like | 3 elements | 838.5 | 126.0 | 6.65× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,806.2 | 24,189.7 | 6.69× faster |
| ones | 3 elements | 588.1 | 87.9 | 6.69× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,143.7 | 169.5 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 200.0 | 6.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,194.1 | 472.7 | 6.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,245.0 | 1,220.0 | 6.76× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,655.5 | 26,567.3 | 6.76× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,469.0 | 26,674.5 | 6.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,590.6 | 530.5 | 6.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 700.0 | 6.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,775.0 | 2,320.0 | 6.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 382.8 | 56.3 | 6.81× faster |
| random.uniform | 3 elements | 1,214.0 | 178.0 | 6.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,380.0 | 1,225.0 | 6.84× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,502.5 | 219.5 | 6.85× faster |
| outer | 3 elements | 1,226.5 | 177.8 | 6.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,615.5 | 233.3 | 6.93× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| tile | 1,024 elements | 2,236.0 | 317.0 | 7.05× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,321.5 | 187.2 | 7.06× faster |
| unique: return index | 8 elements | 2,830.0 | 400.0 | 7.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,117.7 | 1,988.3 | 7.10× faster |
| Output reuse: sum | 8 × 3, float64 | 1,154.8 | 162.5 | 7.11× faster |
| prod | 3 elements | 929.8 | 130.7 | 7.11× faster |
| Output reuse: prod | 8 × 3, float64 | 1,110.0 | 153.8 | 7.22× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,408.1 | 1,716.9 | 7.23× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,894.7 | 261.3 | 7.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 390.0 | 7.26× faster |
| Arguments: index memoryview | 8 × 3, float64 | 925.5 | 127.5 | 7.26× faster |
| cumprod | 3 elements | 826.7 | 113.8 | 7.26× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 578.0 | 79.5 | 7.27× faster |
| squared length | 3 elements | 451.7 | 62.1 | 7.27× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,668.0 | 4,074.8 | 7.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,577.3 | 490.6 | 7.29× faster |
| mean | 1,024 elements | 1,928.3 | 264.0 | 7.30× faster |
| 3D vector squared length | pre-existing rows | 455.3 | 62.2 | 7.32× faster |
| hstack | 3 elements | 1,025.5 | 139.8 | 7.33× faster |
| Output reuse: round | 8 × 3, float64 | 601.7 | 82.0 | 7.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 913.0 | 123.8 | 7.38× faster |
| isneginf | 3 elements | 946.8 | 128.3 | 7.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,594.1 | 350.8 | 7.40× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,276.8 | 6,604.5 | 7.46× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,246.3 | 166.7 | 7.47× faster |
| any | 3 elements | 1,250.0 | 167.3 | 7.47× faster |
| clip | 3 elements | 1,258.8 | 168.2 | 7.49× faster |
| interp.periodic | 3 elements | 6,018.7 | 802.8 | 7.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 500.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D vector squared length | pre-existing rows | 456.8 | 60.8 | 7.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,299.9 | 700.0 | 7.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,600.0 | 7.62× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 307,288.0 | 40,154.3 | 7.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 300.0 | 7.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,075.0 | 140.0 | 7.68× faster |
| ptp | 3 elements | 1,509.3 | 196.0 | 7.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,135.0 | 145.8 | 7.79× faster |
| zeros like | 3 elements | 729.3 | 93.5 | 7.80× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,352.0 | 173.3 | 7.80× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,665.0 | 340.0 | 7.84× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,324.0 | 168.5 | 7.86× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,170.0 | 22,738.2 | 7.88× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,104.0 | 140.0 | 7.89× faster |
| linspace: dtype=int64 | 8 samples | 3,400.0 | 430.0 | 7.91× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,242.0 | 156.8 | 7.92× faster |
| var | 1,024 elements | 5,836.3 | 736.0 | 7.93× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 931.7 | 117.5 | 7.93× faster |
| diagflat | 3 elements | 2,481.8 | 312.5 | 7.94× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,210.5 | 22,607.8 | 7.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,599.9 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,599.9 | 200.0 | 8.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 650.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| linspace: dtype=float64 | 8 samples | 2,980.0 | 370.0 | 8.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.0 | 330.0 | 8.09× faster |
| Output reuse: logical xor | 8 × 3, float64 | 898.2 | 111.0 | 8.09× faster |
| indices | 2 × 2 | 1,663.0 | 205.3 | 8.10× faster |
| std | 1,024 elements | 6,218.0 | 767.0 | 8.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 912.7 | 112.5 | 8.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,134.2 | 139.0 | 8.16× faster |
| isposinf | 1,024 elements | 1,719.7 | 210.2 | 8.18× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 370.0 | 8.22× faster |
| Arguments: unique options | 512 elements | 21,065.0 | 2,560.0 | 8.23× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,386.5 | 288.7 | 8.26× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,615.0 | 2,600.0 | 8.31× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,250.0 | 150.0 | 8.33× faster |
| amax | 3 elements | 876.7 | 103.4 | 8.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,828.2 | 21,192.7 | 8.49× faster |
| amin | 3 elements | 875.4 | 103.0 | 8.50× faster |
| Output reuse: any | 8 × 3, float64 | 1,185.5 | 139.5 | 8.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,799.9 | 799.9 | 8.50× faster |
| Array method: all | 3 elements | 685.9 | 80.6 | 8.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,305.3 | 269.2 | 8.56× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,644.5 | 20,934.7 | 8.58× faster |
| Output reuse: all | 8 × 3, float64 | 1,181.0 | 137.5 | 8.59× faster |
| sum | 128 values, packed bool | 1,274.7 | 148.0 | 8.61× faster |
| Output reuse: take | 8 × 3, float64 | 1,019.0 | 118.0 | 8.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 550.0 | 8.64× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,639.7 | 20,791.5 | 8.64× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,385.0 | 160.0 | 8.66× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,055.7 | 121.8 | 8.67× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,459.8 | 20,641.0 | 8.69× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,645.0 | 188.0 | 8.75× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,315.8 | 20,480.5 | 8.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,475.0 | 1,530.0 | 8.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,630.2 | 20,347.3 | 8.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,915.5 | 20,351.8 | 8.84× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,853.3 | 20,343.0 | 8.84× faster |
| linspace: dtype=bool | 8 samples | 3,185.0 | 360.0 | 8.85× faster |
| isposinf | 3 elements | 1,184.7 | 133.3 | 8.89× faster |
| squared length | 16,384 values, stepped bool | 5,092.8 | 570.2 | 8.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.1 | 750.0 | 8.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,699.9 | 300.0 | 9.00× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 13,500.0 | 1,500.0 | 9.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,709.0 | 188.3 | 9.08× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,657.7 | 1,169.0 | 9.12× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,629.7 | 178.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,718.4 | 187.5 | 9.16× faster |
| linspace: retstep=True | 8 samples | 2,760.0 | 300.0 | 9.20× faster |
| roll | 1,024 elements | 4,009.5 | 434.3 | 9.23× faster |
| Output reuse: take | 512 × 3, float64 | 3,461.5 | 373.3 | 9.27× faster |
| sum | 3 elements | 895.9 | 95.9 | 9.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 270.0 | 9.48× faster |
| squared distance | 3 elements | 712.6 | 75.0 | 9.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| linspace | 1,024 elements | 3,360.8 | 352.6 | 9.53× faster |
| 3D vector squared distance | pre-existing rows | 717.8 | 74.8 | 9.59× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,150.0 | 118.8 | 9.68× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.2 | 443.8 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,799.9 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,799.9 | 700.0 | 9.71× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,771.5 | 180.5 | 9.81× faster |
| Output reuse: clip | 8 × 3, float64 | 1,254.5 | 127.8 | 9.82× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 240.0 | 9.83× faster |
| 3D vector distance | pre-existing rows | 1,129.0 | 114.3 | 9.88× faster |
| any | 1,024 elements | 1,752.8 | 177.2 | 9.89× faster |
| 2D vector distance | pre-existing rows | 1,128.2 | 113.8 | 9.91× faster |
| distance | 3 elements | 1,133.9 | 114.2 | 9.93× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 235.0 | 9.96× faster |
| 2D vector squared distance | pre-existing rows | 715.1 | 71.7 | 9.97× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,065.8 | 204.0 | 10.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.1 | 700.0 | 10.14× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,367.5 | 134.8 | 10.15× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,390.0 | 330.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,199.9 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.1 | 700.0 | 10.29× faster |
| linalg.norm | 3 elements | 805.9 | 78.1 | 10.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,705.5 | 164.8 | 10.35× faster |
| all | 3 elements | 1,099.8 | 106.1 | 10.37× faster |
| 3D vector length (norm) | pre-existing rows | 809.4 | 77.9 | 10.39× faster |
| random.randint | 3 elements | 2,458.0 | 236.5 | 10.39× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,774.3 | 168.0 | 10.56× faster |
| Output reuse: all | 512 × 3, float64 | 4,639.5 | 438.7 | 10.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,350.0 | 600.0 | 10.58× faster |
| 2D vector length (norm) | pre-existing rows | 810.9 | 76.1 | 10.65× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,766.0 | 165.2 | 10.69× faster |
| determinant | 3 × 3 | 1,469.9 | 137.2 | 10.71× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,746.5 | 162.8 | 10.73× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,820.0 | 1,190.0 | 10.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 300.0 | 10.83× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,764.5 | 162.8 | 10.84× faster |
| linalg.det | 3 × 3 | 1,494.7 | 137.3 | 10.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 867.0 | 77.3 | 11.22× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,469.8 | 1,104.5 | 11.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,575.0 | 1,110.0 | 11.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,605.0 | 1,110.0 | 11.36× faster |
| mean | 3 elements | 1,689.7 | 148.5 | 11.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,322.3 | 200.8 | 11.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,334.4 | 201.6 | 11.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,429.5 | 122.5 | 11.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 140.0 | 11.71× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,116.0 | 436.5 | 11.72× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,590.2 | 135.5 | 11.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,155.0 | 690.0 | 11.82× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,290.3 | 954.7 | 11.83× faster |
| tile | 3 elements | 1,745.2 | 145.5 | 11.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,435.0 | 1,110.0 | 12.10× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,841.8 | 229.2 | 12.40× faster |
| argwhere | 3 elements | 1,397.7 | 111.6 | 12.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,939.1 | 154.7 | 12.54× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,126.5 | 169.2 | 12.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,173.8 | 172.7 | 12.59× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,665.0 | 2,090.0 | 12.76× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,877.5 | 147.0 | 12.77× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,720.0 | 2,090.0 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,499.9 | 500.0 | 13.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,500.0 | 500.0 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,015.6 | 154.3 | 13.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,100.0 | 2,055.0 | 13.19× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,120.0 | 2,055.0 | 13.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,025.0 | 910.0 | 13.21× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,343.0 | 175.3 | 13.36× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 150.0 | 13.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 500.0 | 13.50× faster |
| unique: return counts | 8 elements | 5,000.0 | 370.0 | 13.51× faster |
| Output reuse: mean | 8 × 3, float64 | 2,287.7 | 169.0 | 13.54× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 213,132.5 | 15,699.0 | 13.58× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 108,260.5 | 7,947.7 | 13.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 500.0 | 13.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,850.0 | 500.0 | 13.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| normalize | 3 elements | 1,285.7 | 91.8 | 14.01× faster |
| nanmax | 3 elements, finite/NaN | 1,743.7 | 123.8 | 14.09× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,650.0 | 400.0 | 14.12× faster |
| nanmin | 3 elements, finite/NaN | 1,742.5 | 123.0 | 14.17× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,091.0 | 77.0 | 14.17× faster |
| 3D vector normalization | pre-existing rows | 1,314.0 | 91.6 | 14.34× faster |
| roll | 3 elements | 3,772.2 | 260.5 | 14.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,750.0 | 600.0 | 14.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,850.0 | 400.0 | 14.62× faster |
| 2D vector normalization | pre-existing rows | 1,323.2 | 90.2 | 14.66× faster |
| Output reuse: var | 8 × 3, float64 | 5,460.5 | 369.2 | 14.79× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,200.2 | 3,715.2 | 14.86× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,950.0 | 400.0 | 14.87× faster |
| linspace | 3 elements | 2,618.4 | 175.1 | 14.95× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,441.4 | 163.3 | 14.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,999.9 | 400.0 | 15.00× faster |
| random.seed | seed value | 1,449.0 | 96.0 | 15.09× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,635.0 | 1,950.0 | 15.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,345.7 | 469.5 | 15.65× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,905.0 | 1,580.0 | 15.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,290.0 | 1,910.0 | 15.86× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,080.0 | 1,580.0 | 15.87× faster |
| Array protocol: contains | 3 int64 elements | 965.6 | 60.6 | 15.93× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,663.0 | 165.5 | 16.09× faster |
| Output reuse: std | 8 × 3, float64 | 5,814.3 | 359.7 | 16.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,500.0 | 400.0 | 16.25× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,535.0 | 1,540.0 | 16.58× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,750.0 | 1,550.0 | 16.61× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,505.0 | 450.0 | 16.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,582.4 | 153.9 | 16.78× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,255.0 | 1,950.0 | 17.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,640.0 | 1,920.0 | 17.52× faster |
| Arguments: unique equal nan | 8 elements | 4,796.5 | 267.8 | 17.91× faster |
| Arguments: unique options | 8 elements | 8,397.5 | 457.5 | 18.36× faster |
| nansum | 3 elements, finite/NaN | 2,334.8 | 123.8 | 18.87× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,999.0 | 211.0 | 18.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,555.7 | 285.7 | 19.44× faster |
| Arguments: var correction | 8 × 3, float64 | 5,513.2 | 281.5 | 19.59× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,895.7 | 197.8 | 19.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,497.7 | 121.0 | 20.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 300.0 | 20.67× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,470.8 | 252.5 | 21.67× faster |
| sum | 16,384 values, packed bool | 5,929.7 | 273.3 | 21.70× faster |
| Arguments: std correction | 8 × 3, float64 | 5,833.5 | 259.0 | 22.52× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,069.7 | 802.0 | 22.53× faster |
| unique: return counts | 512 elements | 7,455.0 | 330.0 | 22.59× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,891.5 | 259.0 | 22.75× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,794.8 | 247.8 | 23.39× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,370.0 | 448.2 | 25.37× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,314.0 | 956.8 | 25.41× faster |
| unique | 1,024 elements | 12,503.5 | 415.7 | 30.08× faster |
| isclose | 3 elements | 8,392.5 | 262.0 | 32.03× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,441.5 | 531.2 | 32.83× faster |
| std | 3 elements | 5,287.0 | 161.0 | 32.84× faster |
| unique: axis=0, return index | 8 × 2 | 14,410.0 | 435.0 | 33.13× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,310.0 | 5,360.0 | 34.95× faster |
| unique | 3 elements | 6,199.9 | 167.6 | 36.99× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,030.0 | 540.0 | 37.09× faster |
| unique: axis=0, return counts | 512 × 2 | 136,465.0 | 3,650.0 | 37.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,210.0 | 3,975.0 | 38.79× faster |
| var | 3 elements | 5,101.5 | 127.5 | 40.01× faster |
| unique: axis=0, return index | 512 × 2 | 146,140.0 | 3,625.0 | 40.31× faster |
| unique: axis=0, return counts | 8 × 2 | 16,390.0 | 390.0 | 42.03× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 67,477.5 | 1,515.2 | 44.53× faster |
| allclose | 3 elements | 9,497.0 | 189.7 | 50.05× faster |
| 3D vector cross product | pre-existing rows | 10,060.0 | 96.2 | 104.57× faster |
| cross | 3 elements | 10,089.0 | 96.1 | 105.04× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 23,708.0 | 196.5 | 120.65× faster |
| Array protocol: repr | 3 int64 elements | 11,326.0 | 86.2 | 131.41× faster |
| coplanar | 4 points | 12,695.8 | 67.5 | 188.09× faster |
| coplanar | 1,024 points | 802,089.8 | 994.8 | 806.32× faster |
| get vector math | Python setting | — | 54.3 | — |
| set vector math | Python setting | — | 52.9 | — |
| vector math | Python setting | — | 848.0 | — |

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
