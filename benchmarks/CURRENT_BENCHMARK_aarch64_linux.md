# nvarray full benchmark (aarch64, linux)

**2026-12-16 00:19 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.28× faster** · Average nvarray vs NumPy: **3.92× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 70.0 | 73.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.5 | 73.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 71.0 | 73.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 71.0 | 73.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.3 | 56.5 | 1.00× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 3 int64 elements | 56.7 | 56.6 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,985.0 | 87,315.5 | 1.02× faster |
| Arguments: asarray copy | 512 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 221.6 | 210.3 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,352.0 | 15,477.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolist | 3 elements | 135.1 | 125.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 81,641.5 | 74,893.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 101.6 | 92.2 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,284.8 | 1,156.3 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 282.5 | 251.8 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 76,158.5 | 67,701.5 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 205.0 | 1.13× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,394.8 | 1,219.3 | 1.14× faster |
| Output reuse: sign | 512 × 3, float64 | 955.0 | 830.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.5 | 121.0 | 1.19× faster |
| Array method: transpose | 3 elements | 200.0 | 168.5 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,614.5 | 51,060.5 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 500.0 | 1.20× faster |
| interp | 1,024 elements | 3,331.0 | 2,771.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| fromiter | 1,024 elements | 13,491.5 | 11,122.0 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 825.0 | 680.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 203.5 | 166.5 | 1.22× faster |
| Array method: ravel | 1,024 elements | 111.3 | 90.3 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 365.0 | 1.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 2,600.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 600.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,700.0 | 1,348.0 | 1.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,320.0 | 10,535.0 | 1.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,045.0 | 10,300.0 | 1.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,100.0 | 10,300.0 | 1.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 770.0 | 1.29× faster |
| zeros | 1,024 elements | 202.5 | 157.1 | 1.29× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 990.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| maximum | 1,024 elements | 444.2 | 342.8 | 1.30× faster |
| Array method: reshape | 1,024 elements | 174.0 | 133.8 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,300.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| squeeze | 1 × 3 | 228.5 | 174.5 | 1.31× faster |
| Array method: ravel | 3 elements | 111.5 | 84.8 | 1.31× faster |
| hypot | 1,024 elements | 4,291.9 | 3,262.2 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,650.0 | 2,000.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 450.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 450.0 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| unique | 1,024 elements | 8,164.8 | 6,029.9 | 1.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 730.0 | 1.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 949.5 | 700.0 | 1.36× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| nvarray | 1,024 elements | 209.5 | 153.9 | 1.36× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.0 | 5,070.0 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| add | 1,024 elements | 428.1 | 311.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| atleast 1d | 1,024 elements | 208.5 | 150.5 | 1.39× faster |
| atleast 1d | 3 elements | 208.0 | 150.0 | 1.39× faster |
| flip | 1,024 elements | 349.5 | 252.0 | 1.39× faster |
| concatenate | 3 elements | 409.5 | 295.0 | 1.39× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,860.0 | 2,780.0 | 1.39× faster |
| sqrt | 1,024 elements | 609.0 | 438.4 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 6,800.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,300.0 | 1.39× faster |
| arange | 1,024 elements | 623.6 | 447.6 | 1.39× faster |
| count nonzero | 1,024 elements | 535.0 | 383.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,449.0 | 1,034.1 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,700.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,950.0 | 2,100.0 | 1.40× faster |
| flip | 3 elements | 350.5 | 249.5 | 1.40× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| divide | 1,024 elements | 459.3 | 324.2 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,510.0 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 860.0 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,870.0 | 5,490.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,755.2 | 1,914.2 | 1.44× faster |
| concatenate | 1,024 elements | 710.5 | 493.5 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,400.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,440.0 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,750.0 | 2,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| random.seed | seed value | 1,377.5 | 951.5 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,135.0 | 4,910.0 | 1.45× faster |
| sqrt out | 512 elements | 480.0 | 330.0 | 1.45× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,245.3 | 852.7 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| arctan | 1,024 elements | 3,399.5 | 2,318.0 | 1.47× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 470.0 | 1.47× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 3,400.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| empty | 3 elements | 125.0 | 84.8 | 1.47× faster |
| minimum | 1,024 elements | 488.0 | 330.7 | 1.48× faster |
| var | 3 elements | 4,773.5 | 3,234.0 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,500.0 | 1.48× faster |
| nvarray | 3 elements | 129.5 | 87.3 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| isinf | 1,024 elements | 365.5 | 245.5 | 1.49× faster |
| divmod | 1,024 elements | 5,196.7 | 3,490.0 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.0 | 550.0 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 820.0 | 550.0 | 1.49× faster |
| Array method: reshape | 3 elements | 174.1 | 116.6 | 1.49× faster |
| var | 1,024 elements | 5,632.5 | 3,771.0 | 1.49× faster |
| float64 | scalar 3 | 128.5 | 86.0 | 1.49× faster |
| subtract | 1,024 elements | 458.3 | 306.6 | 1.49× faster |
| isnan | 1,024 elements | 366.5 | 245.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,215.8 | 810.2 | 1.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 4,700.0 | 1.51× faster |
| operator.divmod | 1,024 elements | 1,997.9 | 1,325.8 | 1.51× faster |
| empty | 1,024 elements | 156.5 | 103.7 | 1.51× faster |
| Output reuse: add | 512 × 3, float64 | 665.0 | 440.0 | 1.51× faster |
| true divide | 1,024 elements | 480.5 | 317.7 | 1.51× faster |
| Arguments: fromiter count | 8 Python integers | 575.0 | 380.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,100.0 | 1.52× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| logical xor | 1,024 elements | 888.7 | 585.9 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 820.0 | 540.0 | 1.52× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 790.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 480.0 | 1.52× faster |
| zeros | 3 elements | 130.7 | 85.9 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| float64 | scalar 1,024 | 128.0 | 84.0 | 1.52× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 610.0 | 1.52× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| integer remainder | 1,024 elements, int64 | 1,618.8 | 1,059.6 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,702.2 | 1,113.8 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,170.0 | 4,030.0 | 1.53× faster |
| bincount | 3 elements | 240.0 | 156.5 | 1.53× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,924.9 | 3,860.0 | 1.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,070.0 | 2,000.0 | 1.54× faster |
| multiply | 1,024 elements | 466.9 | 303.9 | 1.54× faster |
| iterable | 3 elements | 113.0 | 73.5 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| iterable | 1,024 elements | 114.5 | 74.0 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 1,984.6 | 1,281.8 | 1.55× faster |
| less | 1,024 elements | 404.2 | 260.5 | 1.55× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 450.0 | 1.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 385.0 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 250.0 | 1.56× faster |
| fmax | 1,024 elements | 451.0 | 289.0 | 1.56× faster |
| pow | 1,024 elements | 6,807.2 | 4,360.9 | 1.56× faster |
| mod | 1,024 elements | 4,907.5 | 3,143.2 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 375.0 | 240.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| integer operator.equal | 1,024 elements, int64 | 424.0 | 270.8 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 2,200.0 | 1.57× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 455.0 | 290.0 | 1.57× faster |
| frombuffer.writable | 3 elements | 194.0 | 123.5 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,830.0 | 1,800.0 | 1.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 540.0 | 1.57× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 540.0 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,736.6 | 1,103.0 | 1.57× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 950.0 | 1.58× faster |
| frombuffer.writable | 1,024 elements | 195.0 | 123.5 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 409.9 | 259.5 | 1.58× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 810.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| Output reuse: floor | 512 × 3, float64 | 475.0 | 300.0 | 1.58× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 530.0 | 1.58× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Arguments: take clip | 512 × 3, float64 | 2,000.0 | 1,260.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 590.0 | 1.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,900.0 | 4,330.0 | 1.59× faster |
| fromiter | 3 elements | 425.5 | 267.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,600.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,550.0 | 1,600.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 960.0 | 600.0 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 417.0 | 260.2 | 1.60× faster |
| integer less | 1,024 elements, int64 | 398.3 | 248.3 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,850.0 | 2,400.0 | 1.60× faster |
| deg2rad | 3 elements | 215.7 | 134.4 | 1.60× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Array method: copy | 1,024 elements | 316.5 | 196.7 | 1.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 650.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,350.0 | 1.62× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,550.0 | 5,900.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| vecdot | 1,024 elements | 842.0 | 519.5 | 1.62× faster |
| floor divide | 1,024 elements | 4,852.5 | 2,993.4 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,700.0 | 1.62× faster |
| greater equal | 1,024 elements | 404.6 | 249.1 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| trunc | 1,024 elements | 384.0 | 236.0 | 1.63× faster |
| remainder | 1,024 elements | 4,910.8 | 3,016.1 | 1.63× faster |
| equal | 1,024 elements | 404.2 | 248.1 | 1.63× faster |
| round.decimals | 1,024 elements | 2,253.5 | 1,381.5 | 1.63× faster |
| greater | 1,024 elements | 425.6 | 260.9 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,700.0 | 1.63× faster |
| where(condition): 1d | 8 elements | 310.0 | 190.0 | 1.63× faster |
| Array method: astype | 1,024 elements | 458.5 | 280.8 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| around.decimals | 1,024 elements | 2,174.5 | 1,328.5 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| fmin | 1,024 elements | 458.0 | 279.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 760.0 | 1.64× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,100.0 | 1.65× faster |
| integer less equal | 1,024 elements, int64 | 409.4 | 248.4 | 1.65× faster |
| indices | 32 × 32 | 2,415.0 | 1,465.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,399.5 | 5,700.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,300.0 | 1.65× faster |
| take | 1,024 elements | 1,345.0 | 814.0 | 1.65× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 7,000.0 | 1.66× faster |
| Array method: all | 1,024 elements | 833.9 | 503.2 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 2,200.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,650.0 | 2,200.0 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,610.0 | 970.0 | 1.66× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 265.0 | 1.66× faster |
| log1p | 1,024 elements | 5,588.5 | 3,361.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,494.9 | 17,094.9 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 385.0 | 230.0 | 1.67× faster |
| Output reuse: round | 512 × 3, float64 | 1,030.0 | 615.0 | 1.67× faster |
| prod | 1,024 elements | 2,179.0 | 1,300.5 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,050.0 | 5,400.0 | 1.68× faster |
| integer greater | 1,024 elements, int64 | 417.4 | 249.0 | 1.68× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,700.0 | 1.68× faster |
| sqrt out | 8 elements | 285.0 | 170.0 | 1.68× faster |
| rad2deg | 3 elements | 218.1 | 129.9 | 1.68× faster |
| Output reuse: tan | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| radians | 3 elements | 216.4 | 128.5 | 1.68× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| isfinite | 1,024 elements | 354.5 | 209.5 | 1.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 321.1 | 189.4 | 1.70× faster |
| power | 3 elements | 260.1 | 153.4 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.1 | 264.6 | 1.70× faster |
| power | 1,024 elements | 7,224.1 | 4,255.8 | 1.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,330.0 | 9,020.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| sin out | 8 elements | 340.0 | 200.0 | 1.70× faster |
| degrees | 3 elements | 231.3 | 135.8 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,199.5 | 5,400.0 | 1.70× faster |
| Array method: copy | 3 elements | 169.1 | 99.2 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,450.0 | 1.71× faster |
| signbit | 1,024 elements | 335.5 | 196.5 | 1.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,400.0 | 1.71× faster |
| fabs | 3 elements | 242.0 | 141.5 | 1.71× faster |
| less equal | 1,024 elements | 423.7 | 247.2 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| trunc | 3 elements | 246.0 | 143.5 | 1.71× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,699.5 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| subtract | 3 elements | 257.6 | 149.7 | 1.72× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Output reuse: equal | 512 × 3, float64 | 620.0 | 360.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 2,000.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 2,000.0 | 1.72× faster |
| multiply | 3 elements | 256.4 | 148.5 | 1.73× faster |
| fmin.different | 1,024 elements | 418.5 | 242.0 | 1.73× faster |
| log | 1,024 elements | 3,639.5 | 2,102.5 | 1.73× faster |
| Array method: flatten | 3 elements | 171.9 | 99.2 | 1.73× faster |
| log2 | 1,024 elements | 3,644.5 | 2,103.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 225.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,310.3 | 2,485.1 | 1.73× faster |
| square | 3 elements | 243.0 | 140.0 | 1.74× faster |
| integer operator.less | 1,024 elements, int64 | 432.6 | 248.8 | 1.74× faster |
| not equal | 1,024 elements | 453.9 | 260.8 | 1.74× faster |
| copysign | 3 elements | 267.5 | 153.5 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,950.0 | 1.74× faster |
| Output reuse: cos | 8 × 3, float64 | 375.0 | 215.0 | 1.74× faster |
| square | 1,024 elements | 391.5 | 224.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 455.2 | 260.1 | 1.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 4,410.0 | 1.75× faster |
| array | 3 elements | 229.2 | 130.9 | 1.75× faster |
| atleast 2d | 3 elements | 394.0 | 225.0 | 1.75× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 450.0 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 436.1 | 248.2 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,525.0 | 5,990.0 | 1.76× faster |
| diagonal | 32 × 32 | 507.0 | 288.5 | 1.76× faster |
| logical or | 1,024 elements | 748.0 | 425.6 | 1.76× faster |
| fmin | 3 elements | 272.5 | 155.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| diagonal | 1 × 3 | 506.5 | 288.0 | 1.76× faster |
| pow | 3 elements | 274.4 | 155.9 | 1.76× faster |
| bitwise and | 1,024 elements | 505.9 | 287.4 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,825.0 | 4,430.0 | 1.77× faster |
| integer operator.subtract | 1,024 elements, int64 | 480.3 | 271.9 | 1.77× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,000.0 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 345.0 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 479.2 | 271.0 | 1.77× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 475.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| remainder | 3 elements | 251.0 | 141.8 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| add | 3 elements | 256.0 | 144.3 | 1.77× faster |
| atleast 2d | 1,024 elements | 391.5 | 220.5 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 264.0 | 148.6 | 1.78× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.8 | 249.6 | 1.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| right shift | 1,024 elements | 571.2 | 319.8 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.6 | 122.1 | 1.79× faster |
| Output reuse: log | 512 × 3, float64 | 5,590.0 | 3,120.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,300.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 518.4 | 288.8 | 1.80× faster |
| random.uniform | 1,024 elements | 4,841.5 | 2,696.0 | 1.80× faster |
| integer multiply | 1,024 elements, int64 | 646.1 | 359.5 | 1.80× faster |
| operator.xor | 1,024 elements | 511.4 | 284.3 | 1.80× faster |
| 2D vector addition | pre-existing rows | 265.2 | 147.4 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| mod | 3 elements | 268.9 | 149.3 | 1.80× faster |
| integer minimum | 1,024 elements, int64 | 428.3 | 237.5 | 1.80× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,630.0 | 3,120.0 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 2,610.5 | 1,445.1 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 260.0 | 1.81× faster |
| empty like | 3 elements | 208.0 | 115.0 | 1.81× faster |
| logical and | 1,024 elements | 768.3 | 424.7 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| arcsinh | 1,024 elements | 7,298.5 | 4,032.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 6,500.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,900.0 | 1.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 507.2 | 279.2 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| bitwise or | 1,024 elements | 508.5 | 279.6 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 6,100.0 | 1.82× faster |
| sinh | 3 elements | 253.0 | 139.0 | 1.82× faster |
| arcsin | 1,024 elements | 4,305.0 | 2,362.5 | 1.82× faster |
| left shift | 1,024 elements | 529.9 | 290.6 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| ndim | 3 elements | 166.0 | 91.0 | 1.82× faster |
| fmax | 3 elements | 281.0 | 154.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| arcsinh | 3 elements | 273.0 | 149.5 | 1.83× faster |
| rint | 1,024 elements | 387.5 | 212.0 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 431.3 | 235.8 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,830.0 | 1,000.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,900.0 | 1.83× faster |
| ndim | 1,024 elements | 167.5 | 91.5 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,980.0 | 1,080.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| integer operator.multiply | 1,024 elements, int64 | 627.8 | 342.3 | 1.83× faster |
| operator.right shift | 1,024 elements | 591.6 | 322.5 | 1.83× faster |
| 3D vector addition | pre-existing rows | 271.6 | 147.9 | 1.84× faster |
| operator.left shift | 1,024 elements | 553.2 | 301.1 | 1.84× faster |
| log1p | 3 elements | 252.0 | 137.0 | 1.84× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 470.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 6,100.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 965.0 | 520.0 | 1.86× faster |
| log10 | 3 elements | 246.0 | 132.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,180.0 | 3,865.0 | 1.86× faster |
| random.rand | 1,024 elements | 4,633.0 | 2,492.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,700.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| ceil | 1,024 elements | 370.6 | 198.7 | 1.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 970.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| copy | 1,024 elements | 456.5 | 244.5 | 1.87× faster |
| Output reuse: less equal | 512 × 3, float64 | 635.0 | 340.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 266.3 | 142.1 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 8,100.0 | 1.88× faster |
| rint | 3 elements | 239.5 | 127.0 | 1.89× faster |
| arcsin | 3 elements | 258.0 | 136.5 | 1.89× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 280.0 | 1.89× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 280.0 | 1.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 280.0 | 1.89× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,345.0 | 1.89× faster |
| integer divide | 1,024 elements, int64 | 1,236.2 | 652.6 | 1.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.3 | 141.0 | 1.90× faster |
| abs | 1,024 elements | 379.9 | 200.2 | 1.90× faster |
| true divide | 3 elements | 237.5 | 125.0 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,050.0 | 5,800.0 | 1.91× faster |
| floor | 1,024 elements | 373.8 | 196.2 | 1.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,049.5 | 1,600.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,600.0 | 1.91× faster |
| exp | 1,024 elements | 3,421.5 | 1,793.0 | 1.91× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D vector component-wise multiplication | pre-existing rows | 267.7 | 140.2 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,999.9 | 15,160.0 | 1.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| Arguments: take wrap | 8 × 3, float64 | 805.0 | 420.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,200.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| frombuffer | 3 elements | 233.0 | 121.0 | 1.93× faster |
| bincount | 1,024 elements | 1,262.5 | 655.5 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| arctan | 3 elements | 243.0 | 126.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 5,800.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| frombuffer | 1,024 elements | 236.0 | 122.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 310.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 160.0 | 1.94× faster |
| exp | 3 elements | 257.0 | 132.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,200.0 | 1.94× faster |
| Output reuse: exp | 512 × 3, float64 | 4,850.0 | 2,495.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 5,600.0 | 1.95× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,700.0 | 1.95× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,265.4 | 649.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 6,100.0 | 1.95× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,244.9 | 16,010.0 | 1.95× faster |
| log | 3 elements | 242.0 | 124.0 | 1.95× faster |
| Array method: astype | 3 elements | 220.3 | 112.8 | 1.95× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,130.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,550.0 | 1,300.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 5,400.0 | 1.96× faster |
| integer operator.not equal | 1,024 elements, int64 | 491.5 | 250.3 | 1.96× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 3,330.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 5,600.0 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,700.0 | 2,900.0 | 1.97× faster |
| log2 | 3 elements | 243.0 | 123.5 | 1.97× faster |
| signbit | 3 elements | 237.5 | 120.5 | 1.97× faster |
| integer true divide | 1,024 elements, int64 | 1,229.7 | 621.2 | 1.98× faster |
| copy | 3 elements | 304.0 | 153.5 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,400.0 | 1.98× faster |
| Output reuse: take | 8 × 3, float64 | 1,150.0 | 580.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 234.0 | 118.0 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 539.4 | 271.9 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 6,350.0 | 1.98× faster |
| column stack | 1,024 elements | 1,708.5 | 860.0 | 1.99× faster |
| integer negative | 1,024 elements, int64 | 358.7 | 180.5 | 1.99× faster |
| floor divide | 3 elements | 252.6 | 127.0 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 396.0 | 199.0 | 1.99× faster |
| operator.divmod | 3 elements | 599.7 | 300.2 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,920.0 | 15,470.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,200.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| arctan2 | 3 elements | 259.8 | 129.6 | 2.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,522.5 | 757.7 | 2.01× faster |
| isfinite | 3 elements | 247.0 | 122.5 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,100.0 | 6,000.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 5,700.0 | 2.02× faster |
| expm1 | 3 elements | 272.5 | 135.0 | 2.02× faster |
| integer add | 1,024 elements, int64 | 460.5 | 227.6 | 2.02× faster |
| logical not | 1,024 elements | 682.5 | 336.9 | 2.03× faster |
| isnan | 3 elements | 246.5 | 121.5 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| empty like | 1,024 elements | 231.5 | 114.0 | 2.03× faster |
| integer divmod | 3 elements, int64 | 571.9 | 281.5 | 2.03× faster |
| normalize | 1,024 elements | 1,860.3 | 915.5 | 2.03× faster |
| logical xor | 3 elements | 257.1 | 126.5 | 2.03× faster |
| Array method: max | 1,024 elements | 452.0 | 222.3 | 2.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,410.0 | 1,180.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 820.0 | 400.0 | 2.05× faster |
| linalg.norm | 1,024 elements | 1,235.6 | 602.3 | 2.05× faster |
| fmin.different | 3 elements | 238.0 | 116.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 555.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| negative | 1,024 elements | 372.1 | 180.7 | 2.06× faster |
| integer pow | 1,024 elements, int64 | 1,652.2 | 802.0 | 2.06× faster |
| integer power | 1,024 elements, int64 | 1,561.6 | 757.7 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| divide | 3 elements | 249.7 | 120.9 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 710.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 5,650.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| arange | 3 elements | 273.1 | 131.8 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| isinf | 3 elements | 250.0 | 120.5 | 2.07× faster |
| expm1 | 1,024 elements | 4,021.0 | 1,937.5 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| isscalar | 1,024 elements | 538.5 | 258.5 | 2.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| size | 1,024 elements | 198.0 | 95.0 | 2.08× faster |
| right shift | 3 elements | 245.9 | 117.9 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| tan | 1,024 elements | 4,597.2 | 2,195.9 | 2.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| integer subtract | 3 elements, int64 | 241.0 | 114.9 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 3,951.2 | 1,883.3 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,490.0 | 710.0 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| ceil | 3 elements | 223.1 | 106.2 | 2.10× faster |
| bitwise xor | 3 elements | 242.4 | 115.1 | 2.11× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| absolute | 1,024 elements | 396.7 | 188.1 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 5,500.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| logical or | 3 elements | 249.7 | 118.2 | 2.11× faster |
| integer pow | 3 elements, int64 | 245.6 | 116.2 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,050.0 | 2.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 250.0 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 246.0 | 115.9 | 2.12× faster |
| left shift | 3 elements | 245.4 | 115.6 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 200.0 | 2.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 425.0 | 200.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,234.9 | 580.0 | 2.13× faster |
| cos | 3 elements | 221.8 | 104.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| sign | 1,024 elements | 1,103.7 | 516.6 | 2.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,700.0 | 2.14× faster |
| not equal | 3 elements | 251.5 | 117.5 | 2.14× faster |
| integer power | 3 elements, int64 | 242.3 | 113.1 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,600.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| size | 3 elements | 201.5 | 94.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,350.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,350.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| less equal | 3 elements | 249.4 | 116.1 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| maximum | 3 elements | 245.4 | 113.8 | 2.16× faster |
| integer positive | 3 elements, int64 | 213.3 | 98.9 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 484.0 | 224.3 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,250.0 | 2.16× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 250.0 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 242.4 | 112.2 | 2.16× faster |
| isscalar | 3 elements | 539.5 | 249.5 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,850.0 | 2.18× faster |
| hypot | 3 elements | 244.1 | 112.1 | 2.18× faster |
| equal | 3 elements | 253.4 | 116.2 | 2.18× faster |
| floor | 3 elements | 219.8 | 100.7 | 2.18× faster |
| integer equal | 3 elements, int64 | 252.2 | 115.4 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,150.0 | 2.19× faster |
| bitwise or | 3 elements | 244.3 | 111.5 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| integer not equal | 3 elements, int64 | 243.5 | 110.7 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 195.0 | 2.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 5,000.0 | 2.21× faster |
| integer multiply | 3 elements, int64 | 242.2 | 109.7 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 480.0 | 2.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 190.0 | 2.21× faster |
| integer greater | 3 elements, int64 | 244.3 | 110.4 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| integer less | 3 elements, int64 | 247.6 | 111.7 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 5,500.0 | 2.22× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,700.0 | 2.22× faster |
| sin | 3 elements | 229.5 | 103.4 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| copysign | 1,024 elements | 710.5 | 319.5 | 2.22× faster |
| tan | 3 elements | 232.1 | 104.3 | 2.23× faster |
| interp.periodic | 1,024 elements | 29,245.0 | 13,135.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| positive | 3 elements | 218.8 | 98.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 5,950.0 | 2.24× faster |
| bitwise and | 3 elements | 246.7 | 110.3 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,599.5 | 2.24× faster |
| arccos | 3 elements | 230.7 | 103.0 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 5,400.0 | 2.24× faster |
| Output reuse: stack | 512 × 3, float64 | 4,975.0 | 2,220.0 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 262.7 | 117.0 | 2.25× faster |
| logical and | 3 elements | 253.9 | 113.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,350.0 | 600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,300.0 | 2.26× faster |
| integer less equal | 3 elements, int64 | 248.6 | 110.2 | 2.26× faster |
| less | 3 elements | 250.2 | 110.9 | 2.26× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 195.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,350.0 | 2.26× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,720.0 | 2.26× faster |
| Output reuse: take | 512 × 3, float64 | 2,250.0 | 995.0 | 2.26× faster |
| bitwise not | 3 elements | 212.2 | 93.8 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| greater | 3 elements | 251.6 | 110.8 | 2.27× faster |
| Arguments: tobytes order | 512 × 3, float64 | 795.0 | 350.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,150.0 | 2.27× faster |
| invert | 3 elements | 213.6 | 93.7 | 2.28× faster |
| Array method: min | 1,024 elements | 505.2 | 221.4 | 2.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 5,600.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| bitwise invert | 3 elements | 214.7 | 93.9 | 2.29× faster |
| sign | 3 elements | 231.1 | 101.0 | 2.29× faster |
| integer operator.negative | 1,024 elements, int64 | 405.0 | 176.9 | 2.29× faster |
| minimum | 3 elements | 277.7 | 121.2 | 2.29× faster |
| integer mod | 3 elements, int64 | 254.1 | 110.8 | 2.29× faster |
| Array method: prod | 3 elements | 429.0 | 187.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| vstack | 1,024 elements | 1,650.0 | 713.0 | 2.31× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer negative | 3 elements, int64 | 217.6 | 93.9 | 2.32× faster |
| integer add | 3 elements, int64 | 246.7 | 106.4 | 2.32× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,740.0 | 1,610.0 | 2.32× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,050.0 | 450.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer operator.less | 3 elements, int64 | 264.6 | 113.3 | 2.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| column stack | 3 elements | 1,143.0 | 486.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.equal | 3 elements, int64 | 277.5 | 117.4 | 2.36× faster |
| integer abs | 3 elements, int64 | 214.4 | 90.5 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| greater equal | 3 elements | 262.9 | 110.9 | 2.37× faster |
| 3D vector component-wise division | pre-existing rows | 273.0 | 115.1 | 2.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| integer operator.greater | 3 elements, int64 | 263.5 | 110.9 | 2.38× faster |
| integer operator.greater equal | 3 elements, int64 | 279.0 | 117.4 | 2.38× faster |
| integer positive | 1,024 elements, int64 | 456.1 | 191.2 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 273.2 | 114.5 | 2.39× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,485.0 | 1,040.0 | 2.39× faster |
| integer remainder | 3 elements, int64 | 253.2 | 105.9 | 2.39× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,930.0 | 1,225.0 | 2.39× faster |
| log10 | 1,024 elements | 5,255.5 | 2,194.0 | 2.40× faster |
| sqrt | 3 elements | 222.6 | 92.8 | 2.40× faster |
| searchsorted | 1,024 elements | 9,165.5 | 3,819.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 279.4 | 116.3 | 2.40× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.9 | 111.4 | 2.40× faster |
| integer absolute | 3 elements, int64 | 218.0 | 90.6 | 2.41× faster |
| result type | 3 elements | 172.5 | 71.6 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| arccos | 1,024 elements | 4,341.7 | 1,799.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,100.0 | 2.41× faster |
| Output reuse: cos | 512 × 3, float64 | 5,800.0 | 2,400.0 | 2.42× faster |
| invert | 1,024 elements | 460.3 | 190.4 | 2.42× faster |
| integer operator.power | 3 elements, int64 | 273.1 | 112.8 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,010.0 | 830.0 | 2.42× faster |
| operator.floordiv | 3 elements | 263.6 | 108.7 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 265.8 | 109.4 | 2.43× faster |
| unravel index | 3 elements | 509.5 | 209.5 | 2.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 6,700.0 | 2.43× faster |
| operator.right shift | 3 elements | 269.4 | 110.6 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| logical not | 3 elements | 233.4 | 95.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,460.0 | 2.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,030.0 | 3,280.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| operator.left shift | 3 elements | 280.0 | 114.3 | 2.45× faster |
| nonzero | 3 elements | 415.5 | 169.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,050.0 | 2.46× faster |
| negative | 3 elements | 230.0 | 93.6 | 2.46× faster |
| vstack | 3 elements | 1,239.0 | 503.0 | 2.46× faster |
| Array method: max | 3 elements | 371.3 | 150.5 | 2.47× faster |
| operator.xor | 3 elements | 265.5 | 107.6 | 2.47× faster |
| bitwise not | 1,024 elements | 470.9 | 190.7 | 2.47× faster |
| 2D vector absolute value | pre-existing rows | 216.6 | 87.7 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| integer maximum | 3 elements, int64 | 251.8 | 101.7 | 2.48× faster |
| integer minimum | 3 elements, int64 | 254.6 | 102.7 | 2.48× faster |
| unravel index | 1,024 elements | 1,800.5 | 726.0 | 2.48× faster |
| absolute | 3 elements | 222.0 | 89.5 | 2.48× faster |
| 3D vector unary plus | pre-existing rows | 237.7 | 95.8 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,050.0 | 4,050.0 | 2.48× faster |
| array equiv | 1,024 elements | 1,276.0 | 513.5 | 2.48× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.9 | 110.2 | 2.49× faster |
| Array method: min | 3 elements | 370.6 | 148.8 | 2.49× faster |
| repeat | 1,024 elements | 1,891.0 | 759.0 | 2.49× faster |
| integer absolute | 1,024 elements, int64 | 453.3 | 181.8 | 2.49× faster |
| bitwise invert | 1,024 elements | 449.4 | 180.2 | 2.49× faster |
| integer operator.add | 3 elements, int64 | 267.8 | 107.3 | 2.50× faster |
| abs | 3 elements | 231.4 | 92.6 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,775.0 | 2,710.0 | 2.50× faster |
| bool | scalar 1,024 | 187.5 | 75.0 | 2.50× faster |
| result type | 1,024 elements | 171.7 | 68.4 | 2.51× faster |
| round.decimals | 3 elements | 1,666.5 | 662.5 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,550.0 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,350.0 | 2.52× faster |
| integer abs | 1,024 elements, int64 | 457.5 | 180.9 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| diag | 32 elements | 977.0 | 385.5 | 2.53× faster |
| Arguments: unique equal nan | 512 elements | 6,920.0 | 2,730.0 | 2.53× faster |
| around.decimals | 3 elements | 1,580.0 | 623.0 | 2.54× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,370.0 | 540.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.multiply | 3 elements, int64 | 263.7 | 103.8 | 2.54× faster |
| array equal | 1,024 elements | 1,091.0 | 429.0 | 2.54× faster |
| shape | 3 elements | 189.5 | 74.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 5,100.0 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,050.0 | 6,680.0 | 2.55× faster |
| integer operator.invert | 1,024 elements, int64 | 457.9 | 179.3 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| shape | 1,024 elements | 189.5 | 74.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,899.5 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,750.0 | 2.57× faster |
| full | 1,024 elements | 711.5 | 277.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| bool | scalar 3 | 193.0 | 75.0 | 2.57× faster |
| integer operator.subtract | 3 elements, int64 | 267.4 | 103.6 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,600.0 | 4,100.0 | 2.59× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,600.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,700.0 | 2.59× faster |
| 2D vector unary plus | pre-existing rows | 234.7 | 90.4 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,060.0 | 3,100.0 | 2.60× faster |
| 3D vector absolute value | pre-existing rows | 228.7 | 87.9 | 2.60× faster |
| integer operator.positive | 3 elements, int64 | 247.8 | 95.1 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,600.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 620.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,090.0 | 1,565.0 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 238.1 | 90.9 | 2.62× faster |
| Array method: any | 3 elements | 717.0 | 273.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 243.3 | 92.6 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 295.0 | 2.64× faster |
| integer operator.positive | 1,024 elements, int64 | 483.4 | 182.5 | 2.65× faster |
| cos | 1,024 elements | 4,418.1 | 1,661.3 | 2.66× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,610.0 | 605.0 | 2.66× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,945.0 | 730.0 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,250.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| diag | 3 elements | 787.5 | 294.5 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 810.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,350.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,750.0 | 2.69× faster |
| reshape | 1,024 elements | 520.5 | 193.5 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| eye | 32 × 32 | 1,022.0 | 376.5 | 2.71× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,560.0 | 2.74× faster |
| sin | 1,024 elements | 4,121.5 | 1,505.4 | 2.74× faster |
| integer operator.absolute | 1,024 elements, int64 | 482.4 | 176.0 | 2.74× faster |
| eye | 2 × 2 | 751.5 | 274.0 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 670.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| transpose | 16 × 64 | 309.5 | 112.5 | 2.75× faster |
| transpose | 1 × 3 | 311.0 | 113.0 | 2.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,160.0 | 1,510.0 | 2.75× faster |
| integer operator.absolute | 3 elements, int64 | 255.8 | 92.7 | 2.76× faster |
| sinh | 1,024 elements | 6,669.5 | 2,413.5 | 2.76× faster |
| count nonzero | 3 elements | 222.5 | 80.5 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 309.5 | 111.5 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,500.0 | 2,700.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| outer | 1,024 elements | 6,365.0 | 2,287.0 | 2.78× faster |
| Arguments: reshape copy | 8 × 3, float64 | 835.0 | 300.0 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 660.0 | 2.79× faster |
| int64 | scalar 3 | 223.5 | 80.0 | 2.79× faster |
| array equiv | 3 elements | 1,043.5 | 373.5 | 2.79× faster |
| arctan2 | 1,024 elements | 8,872.5 | 3,170.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 400.0 | 2.80× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 400.0 | 2.80× faster |
| Arguments: interp period | 512 elements | 9,515.0 | 3,390.0 | 2.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 810.0 | 2.83× faster |
| nanmin | 1,024 elements, finite/NaN | 1,837.0 | 649.5 | 2.83× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.0 | 780.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,400.0 | 2.84× faster |
| sin out | 512 elements | 2,360.0 | 830.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| ones | 1,024 elements | 792.1 | 277.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,050.0 | 4,200.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,200.0 | 4,600.0 | 2.87× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,140.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 3D vector negation | pre-existing rows | 249.8 | 86.3 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| Output reuse: sum | 512 × 3, float64 | 5,240.0 | 1,800.0 | 2.91× faster |
| diff | 1,024 elements | 1,640.5 | 563.5 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,050.0 | 5,500.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| intp | scalar 3 | 216.5 | 74.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D vector negation | pre-existing rows | 251.7 | 85.9 | 2.93× faster |
| sort | 3 elements, non-monotonic | 568.5 | 194.0 | 2.93× faster |
| full like | 1,024 elements | 877.5 | 299.0 | 2.93× faster |
| all | 1,024 elements | 1,308.6 | 445.5 | 2.94× faster |
| trace | 32 × 32 | 758.5 | 258.0 | 2.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 430.0 | 2.95× faster |
| stack | 1,024 elements | 1,803.3 | 609.1 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,399.5 | 5,200.0 | 2.96× faster |
| nanmax | 1,024 elements, finite/NaN | 1,825.5 | 613.5 | 2.98× faster |
| reshape | 3 elements | 527.5 | 176.5 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,999.5 | 5,000.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,825.0 | 4,940.0 | 3.00× faster |
| intp | scalar 1,024 | 221.0 | 73.5 | 3.01× faster |
| Output reuse: positive | 512 × 3, float64 | 875.0 | 290.0 | 3.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 745.0 | 3.02× faster |
| array equal | 3 elements | 859.5 | 284.0 | 3.03× faster |
| int64 | scalar 1,024 | 223.0 | 73.5 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,350.0 | 3.04× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 540.0 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 15,670.0 | 5,145.0 | 3.05× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,105.0 | 4,955.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,900.0 | 3.06× faster |
| isneginf | 1,024 elements | 1,089.0 | 355.0 | 3.07× faster |
| divmod | 3 elements | 552.1 | 179.8 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Array protocol: iter | 1,024 int64 elements | 22,148.5 | 7,180.9 | 3.08× faster |
| Output reuse: stack | 8 × 3, float64 | 1,790.0 | 580.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 5,000.0 | 3.10× faster |
| Array method: sum | 1,024 elements | 531.5 | 171.1 | 3.11× faster |
| Array protocol: reversed | 1,024 int64 elements | 23,184.0 | 7,461.4 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.1 | 121.1 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| Array method: any | 1,024 elements | 864.5 | 276.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| fliplr | 3 elements | 276.0 | 88.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| random.rand | 3 elements | 432.0 | 136.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| fliplr | 1,024 elements | 279.0 | 88.0 | 3.17× faster |
| trace | 1 × 3 | 787.5 | 248.0 | 3.18× faster |
| Arguments: std correction | 512 × 3, float64 | 14,920.0 | 4,685.0 | 3.18× faster |
| matmul | 3 elements | 453.2 | 142.0 | 3.19× faster |
| frombuffer.offset | 3 elements | 434.5 | 136.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,220.0 | 380.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,100.0 | 3.21× faster |
| broadcast arrays | 1,024 elements | 923.0 | 287.0 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,149.5 | 5,000.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 436.5 | 135.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 454.9 | 140.3 | 3.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,115.0 | 650.0 | 3.25× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,250.0 | 690.0 | 3.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 950.0 | 3.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 560.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 4,800.0 | 3.27× faster |
| flatnonzero | 3 elements | 766.5 | 233.5 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,250.0 | 2,200.0 | 3.30× faster |
| random.randint | 1,024 elements | 9,220.0 | 2,794.5 | 3.30× faster |
| squared distance | 1,024 elements | 1,329.4 | 402.9 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| broadcast arrays | 3 elements | 946.5 | 286.5 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,300.0 | 3.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 190.0 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,050.0 | 3.32× faster |
| Array method: sum | 3 elements | 354.2 | 106.7 | 3.32× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 580.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 19,100.0 | 5,718.6 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| Arguments: index range | 8 × 3, float64 | 1,510.0 | 450.0 | 3.36× faster |
| Output reuse: mean | 512 × 3, float64 | 6,045.0 | 1,800.0 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,250.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,049.5 | 1,800.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,750.0 | 2,300.0 | 3.37× faster |
| moveaxis | 1 × 3 | 1,991.0 | 590.5 | 3.37× faster |
| Output reuse: clip | 8 × 3, float64 | 1,520.0 | 450.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 230.0 | 3.39× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 960.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 610.0 | 3.40× faster |
| positive | 1,024 elements | 635.8 | 186.8 | 3.40× faster |
| cumprod | 1,024 elements | 4,449.3 | 1,303.2 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| moveaxis | 16 × 64 | 1,996.0 | 584.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| diff | 3 elements | 1,368.0 | 399.5 | 3.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 4,600.0 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,750.0 | 800.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| nonzero | 1,024 elements | 2,293.5 | 659.0 | 3.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 520.0 | 3.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 620.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,850.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,785.0 | 510.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,150.0 | 900.0 | 3.50× faster |
| argmax | 1,024 elements | 1,136.0 | 324.5 | 3.50× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 504.4 | 143.3 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.0 | 580.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 499.7 | 141.1 | 3.54× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 310.0 | 3.55× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,010.0 | 1,410.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,030.0 | 1,410.0 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 521.9 | 146.0 | 3.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 290.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 1,900.0 | 3.61× faster |
| ravel multi index | 3 elements | 615.0 | 170.5 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,095.0 | 580.0 | 3.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| ix  | 1,024 elements | 1,742.8 | 479.8 | 3.63× faster |
| ones like | 1,024 elements | 1,031.5 | 283.5 | 3.64× faster |
| linspace: dtype=int64 | 512 samples | 3,930.0 | 1,080.0 | 3.64× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,770.0 | 1,310.0 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,050.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| stack | 3 elements | 1,378.9 | 375.6 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.4 | 136.7 | 3.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,250.0 | 1,150.0 | 3.70× faster |
| flatnonzero | 1,024 elements | 2,673.0 | 722.5 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 240.0 | 3.71× faster |
| vecdot | 3 elements | 406.5 | 109.5 | 3.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 530.4 | 142.1 | 3.73× faster |
| where | 3 elements | 488.4 | 130.5 | 3.74× faster |
| Output reuse: radians | 512 × 3, float64 | 1,685.0 | 450.0 | 3.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,880.0 | 1,570.0 | 3.75× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 240.0 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.4 | 135.2 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.3 | 138.8 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,240.0 | 595.0 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 496.9 | 131.7 | 3.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| rollaxis | 16 × 64 | 532.0 | 140.5 | 3.79× faster |
| expand dims | 3 elements | 1,230.5 | 324.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D vector addition | indexed row, tuple as left operand | 528.6 | 139.0 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,580.0 | 940.0 | 3.81× faster |
| Arguments: ones like shape | 8 × 3, float64 | 915.0 | 240.0 | 3.81× faster |
| rollaxis | 1 × 3 | 505.5 | 132.5 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 522.3 | 136.7 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,150.0 | 1,600.0 | 3.84× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.9 | 138.5 | 3.85× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.5 | 140.2 | 3.85× faster |
| linspace: retstep=True | 512 samples | 3,040.0 | 790.0 | 3.85× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,080.0 | 800.0 | 3.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 550.0 | 3.85× faster |
| 2D vector addition | indexed row, tuple as right operand | 528.8 | 136.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.6 | 136.1 | 3.88× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,045.0 | 1,300.0 | 3.88× faster |
| isposinf | 1,024 elements | 1,382.0 | 356.0 | 3.88× faster |
| broadcast shapes | 3 elements | 928.0 | 238.5 | 3.89× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 380.0 | 3.89× faster |
| meshgrid | two 32-element vectors | 8,595.5 | 2,206.5 | 3.90× faster |
| identity | 2 × 2 | 1,150.0 | 295.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,809.9 | 7,384.9 | 3.90× faster |
| Array method: all | 3 elements | 609.9 | 155.7 | 3.92× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,495.0 | 2,420.0 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.7 | 135.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 3,000.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,950.0 | 1,000.0 | 3.95× faster |
| ptp | 1,024 elements | 1,582.0 | 400.5 | 3.95× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| where | 1,024 elements | 1,110.4 | 280.6 | 3.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,350.0 | 3,620.0 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.6 | 137.3 | 3.97× faster |
| take | 3 elements | 688.5 | 173.5 | 3.97× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,870.0 | 470.0 | 3.98× faster |
| ix  | 3 elements | 1,833.1 | 459.9 | 3.99× faster |
| integer operator.matmul | 3 elements, int64 | 506.1 | 126.9 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 3,000.0 | 4.00× faster |
| 2D vector addition | existing row, tuple as left operand | 447.5 | 111.6 | 4.01× faster |
| matmul | 1,024 elements | 879.3 | 219.0 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.2 | 105.5 | 4.03× faster |
| deg2rad | 1,024 elements | 1,244.3 | 308.7 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,000.0 | 4.03× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 419.8 | 103.9 | 4.04× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,425.0 | 3,570.0 | 4.04× faster |
| hstack | 1,024 elements | 1,477.8 | 364.9 | 4.05× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,865.0 | 460.0 | 4.05× faster |
| radians | 1,024 elements | 1,184.3 | 291.4 | 4.06× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,985.0 | 980.0 | 4.07× faster |
| identity | 32 × 32 | 1,701.0 | 418.0 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as left operand | 436.2 | 107.0 | 4.08× faster |
| broadcast to | 3 elements | 1,594.0 | 391.0 | 4.08× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,390.0 | 1,075.0 | 4.08× faster |
| broadcast shapes | 1,024 elements | 969.5 | 236.5 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 428.0 | 103.5 | 4.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,325.0 | 320.0 | 4.14× faster |
| distance | 1,024 elements | 1,811.1 | 437.1 | 4.14× faster |
| Arguments: var correction | 512 × 3, float64 | 14,295.0 | 3,450.0 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.4 | 104.3 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| expand dims | 1,024 elements | 1,202.5 | 288.0 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 453.1 | 108.4 | 4.18× faster |
| 2D vector subtraction | existing row, tuple as right operand | 431.2 | 103.1 | 4.18× faster |
| Output reuse: var | 512 × 3, float64 | 15,580.0 | 3,710.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 950.0 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,350.0 | 6,960.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| operator.matmul | 3 elements | 430.5 | 101.5 | 4.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,000.0 | 4.25× faster |
| broadcast to | 1,024 elements | 1,658.5 | 389.0 | 4.26× faster |
| 3D vector addition | existing row, tuple as left operand | 466.5 | 109.2 | 4.27× faster |
| full | 3 elements | 474.5 | 111.0 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,530.0 | 590.0 | 4.29× faster |
| integer true divide | 3 elements, int64 | 522.0 | 121.7 | 4.29× faster |
| integer divide | 3 elements, int64 | 518.6 | 120.9 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 464.3 | 107.4 | 4.32× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,980.0 | 920.0 | 4.33× faster |
| 2D vector addition | existing row, tuple as right operand | 448.4 | 103.6 | 4.33× faster |
| full like | 3 elements | 606.0 | 140.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,735.0 | 400.0 | 4.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 455.5 | 105.0 | 4.34× faster |
| Output reuse: prod | 512 × 3, float64 | 4,340.0 | 1,000.0 | 4.34× faster |
| cumsum | 1,024 elements | 4,431.5 | 1,017.5 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as right operand | 453.5 | 104.1 | 4.36× faster |
| around | 1,024 elements | 950.0 | 218.0 | 4.36× faster |
| array split | 1,024 elements | 4,432.5 | 1,012.0 | 4.38× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,469.9 | 6,220.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| unique: return index | 512 elements | 9,039.9 | 2,040.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,495.0 | 5,964.9 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| 3D vector addition | existing row, tuple as right operand | 464.8 | 104.3 | 4.46× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 446.6 | 100.1 | 4.46× faster |
| array split | 3 elements | 3,839.0 | 859.0 | 4.47× faster |
| repeat | 3 elements | 633.5 | 141.5 | 4.48× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 454.0 | 100.9 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 1,160.0 | 4.50× faster |
| split | 1,024 elements | 4,908.0 | 1,089.0 | 4.51× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,445.0 | 320.0 | 4.52× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 320.0 | 4.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 630.0 | 4.54× faster |
| integer operator.true divide | 3 elements, int64 | 562.5 | 123.8 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| dot | 3 elements | 346.0 | 76.0 | 4.55× faster |
| interp.unordered | 3 elements | 555.5 | 122.0 | 4.55× faster |
| 3D vector dot product | pre-existing rows | 344.8 | 75.6 | 4.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,835.0 | 1,710.0 | 4.58× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,430.0 | 530.0 | 4.58× faster |
| clip | 1,024 elements | 1,656.2 | 360.2 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D vector dot product | pre-existing rows | 345.0 | 74.9 | 4.61× faster |
| meshgrid | two 3-element vectors | 7,283.5 | 1,580.0 | 4.61× faster |
| round | 1,024 elements | 865.9 | 187.6 | 4.62× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 210.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,015.0 | 4.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,760.0 | 380.0 | 4.63× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,335.0 | 720.0 | 4.63× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 615.0 | 4.63× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| split | 3 elements | 4,383.5 | 941.0 | 4.66× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 180.0 | 4.67× faster |
| 2D vector cross product | pre-existing rows | 347.1 | 74.2 | 4.68× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,980.0 | 420.0 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| interp | 3 elements | 566.0 | 119.0 | 4.76× faster |
| argwhere | 1,024 elements | 3,670.3 | 770.8 | 4.76× faster |
| inner | 3 elements | 461.0 | 96.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 2,300.0 | 4.80× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 325.0 | 4.83× faster |
| array | 1,024 elements | 18,419.0 | 3,777.1 | 4.88× faster |
| degrees | 1,024 elements | 1,203.5 | 246.6 | 4.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 200.0 | 4.90× faster |
| inner | 1,024 elements | 898.0 | 182.0 | 4.93× faster |
| amin | 1,024 elements | 1,026.6 | 207.5 | 4.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 210.0 | 4.95× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,070.0 | 215.0 | 4.98× faster |
| dot | 1,024 elements | 786.0 | 157.9 | 4.98× faster |
| operator.matmul | 1,024 elements | 874.5 | 175.5 | 4.98× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,500.0 | 2,300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| rad2deg | 1,024 elements | 1,248.3 | 247.6 | 5.04× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 200.0 | 5.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,985.0 | 980.0 | 5.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 455.0 | 5.16× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,605.0 | 500.0 | 5.21× faster |
| squared length | 3 elements | 381.5 | 73.2 | 5.21× faster |
| linalg.det | 32 × 32 | 6,294.5 | 1,203.8 | 5.23× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 380.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,480.0 | 1,795.0 | 5.28× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,310.0 | 1,380.0 | 5.30× faster |
| Array method: mean | 1,024 elements | 1,720.0 | 324.5 | 5.30× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,010.0 | 1,320.0 | 5.31× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,445.0 | 460.0 | 5.32× faster |
| squared length | 1,024 elements | 861.5 | 161.7 | 5.33× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 170.0 | 5.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| std | 1,024 elements | 6,055.0 | 1,116.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 180.0 | 5.44× faster |
| 3D vector squared length | pre-existing rows | 379.3 | 69.6 | 5.45× faster |
| Array method: mean | 3 elements | 1,483.5 | 271.0 | 5.47× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 230.0 | 5.48× faster |
| amax | 1,024 elements | 1,023.5 | 186.3 | 5.49× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 590.0 | 5.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,970.0 | 1,080.0 | 5.53× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.0 | 240.0 | 5.54× faster |
| 2D vector squared length | pre-existing rows | 380.4 | 68.5 | 5.55× faster |
| diagflat | 32 elements | 2,542.0 | 456.5 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,840.0 | 330.0 | 5.58× faster |
| Arguments: unique options | 512 elements | 16,570.0 | 2,955.0 | 5.61× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,860.0 | 330.0 | 5.64× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,160.0 | 560.0 | 5.64× faster |
| argmin | 1,024 elements | 1,065.5 | 188.5 | 5.65× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 245.0 | 5.67× faster |
| determinant | 32 × 32 | 6,674.0 | 1,173.0 | 5.69× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,490.0 | 5.69× faster |
| Array protocol: contains | 1,024 int64 elements | 1,242.5 | 216.0 | 5.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,785.0 | 2,830.0 | 5.93× faster |
| zeros like | 1,024 elements | 914.7 | 154.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,860.0 | 480.0 | 5.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,335.0 | 1,720.0 | 6.01× faster |
| isclose | 1,024 elements | 10,786.0 | 1,789.0 | 6.03× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,150.0 | 1,680.0 | 6.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,094.9 | 1,670.0 | 6.04× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,030.0 | 170.0 | 6.06× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 420.0 | 6.10× faster |
| hstack | 3 elements | 911.4 | 148.4 | 6.14× faster |
| ones | 3 elements | 537.3 | 87.1 | 6.17× faster |
| around | 3 elements | 787.0 | 127.5 | 6.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,399.9 | 2,170.0 | 6.18× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 210.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: amin | 8 × 3, float64 | 1,430.0 | 230.0 | 6.22× faster |
| ravel multi index | 1,024 elements | 4,030.5 | 643.0 | 6.27× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,010.0 | 320.0 | 6.28× faster |
| argmin | 3 elements | 786.0 | 124.0 | 6.34× faster |
| ones like | 3 elements | 761.5 | 120.0 | 6.35× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.0 | 210.0 | 6.38× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,000.0 | 470.0 | 6.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,815.0 | 280.0 | 6.48× faster |
| sum | 1,024 elements | 1,134.9 | 173.7 | 6.53× faster |
| outer | 3 elements | 1,132.0 | 173.0 | 6.54× faster |
| argmax | 3 elements | 833.0 | 127.0 | 6.56× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.0 | 170.0 | 6.59× faster |
| searchsorted | 3 elements | 625.0 | 94.5 | 6.61× faster |
| linspace | 1,024 elements | 3,266.1 | 490.7 | 6.66× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,930.0 | 440.0 | 6.66× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,735.0 | 410.0 | 6.67× faster |
| argsort | 3 elements, non-monotonic | 918.5 | 137.5 | 6.68× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.0 | 200.0 | 6.70× faster |
| diagflat | 3 elements | 2,354.0 | 351.0 | 6.71× faster |
| tile | 1,024 elements | 2,210.0 | 328.0 | 6.74× faster |
| ptp | 3 elements | 1,393.5 | 206.5 | 6.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,924.9 | 4,280.0 | 6.76× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,934.9 | 3,970.0 | 6.78× faster |
| random.uniform | 3 elements | 1,183.0 | 173.5 | 6.82× faster |
| allclose | 1,024 elements | 11,471.0 | 1,650.5 | 6.95× faster |
| linspace: dtype=int64 | 8 samples | 3,270.0 | 470.0 | 6.96× faster |
| isneginf | 3 elements | 831.5 | 119.5 | 6.96× faster |
| linspace: dtype=float64 | 8 samples | 2,860.0 | 410.0 | 6.98× faster |
| unique: return index | 8 elements | 2,955.0 | 420.0 | 7.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.0 | 1,000.0 | 7.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,700.0 | 7.12× faster |
| round | 3 elements | 661.3 | 92.4 | 7.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: retstep=True | 8 samples | 2,640.0 | 360.0 | 7.33× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,300.0 | 1,670.0 | 7.37× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,560.0 | 4,010.0 | 7.37× faster |
| linspace: dtype=bool | 8 samples | 3,030.0 | 410.0 | 7.39× faster |
| cumsum | 3 elements | 1,021.0 | 136.5 | 7.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| prod | 3 elements | 972.0 | 128.5 | 7.56× faster |
| nansum | 1,024 elements, finite/NaN | 4,320.0 | 570.5 | 7.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,224.9 | 3,695.0 | 7.64× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,375.0 | 180.0 | 7.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,000.0 | 7.70× faster |
| zeros like | 3 elements | 677.2 | 87.7 | 7.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,860.0 | 240.0 | 7.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,834.9 | 3,450.0 | 7.78× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,450.0 | 1,600.0 | 7.78× faster |
| any | 1,024 elements | 1,349.0 | 173.0 | 7.80× faster |
| linspace: endpoint=False | 8 samples | 2,455.0 | 310.0 | 7.92× faster |
| interp.periodic | 3 elements | 5,636.0 | 708.5 | 7.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,960.0 | 3,620.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,400.0 | 175.0 | 8.00× faster |
| Arguments: interp period | 8 elements | 5,780.0 | 720.0 | 8.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| amax | 3 elements | 921.8 | 113.1 | 8.15× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,880.0 | 230.0 | 8.17× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,555.0 | 3,600.0 | 8.21× faster |
| indices | 2 × 2 | 1,696.0 | 206.0 | 8.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,825.0 | 220.0 | 8.30× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 220.0 | 8.32× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,619.9 | 3,440.0 | 8.32× faster |
| any | 3 elements | 1,431.5 | 172.0 | 8.32× faster |
| 2D vector squared distance | pre-existing rows | 606.8 | 72.8 | 8.34× faster |
| squared distance | 3 elements | 634.9 | 75.8 | 8.38× faster |
| mean | 1,024 elements | 1,867.5 | 222.5 | 8.39× faster |
| isposinf | 3 elements | 1,017.5 | 121.0 | 8.41× faster |
| interp.unordered | 1,024 elements | 47,640.5 | 5,651.0 | 8.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 3D vector squared distance | pre-existing rows | 620.0 | 72.7 | 8.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 750.0 | 8.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| sum | 3 elements | 949.7 | 108.4 | 8.76× faster |
| amin | 3 elements | 917.7 | 104.6 | 8.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| cross | 1,024 × 3 | 16,144.0 | 1,789.7 | 9.02× faster |
| 2D vector length (norm) | pre-existing rows | 740.8 | 82.0 | 9.03× faster |
| linalg.norm | 3 elements | 781.3 | 85.7 | 9.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector length (norm) | pre-existing rows | 779.1 | 85.1 | 9.16× faster |
| cumprod | 3 elements | 977.7 | 106.6 | 9.17× faster |
| fabs | 1,024 elements | 2,133.0 | 231.5 | 9.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,030.0 | 220.0 | 9.23× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,665.0 | 180.0 | 9.25× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 530.0 | 9.26× faster |
| roll | 1,024 elements | 4,547.5 | 489.5 | 9.29× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 250.0 | 9.36× faster |
| clip | 3 elements | 1,343.8 | 143.5 | 9.36× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,440.0 | 260.0 | 9.38× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,440.0 | 260.0 | 9.38× faster |
| 2D vector distance | pre-existing rows | 1,016.9 | 107.0 | 9.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| distance | 3 elements | 1,073.3 | 108.1 | 9.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,099.5 | 600.0 | 10.17× faster |
| 3D vector distance | pre-existing rows | 1,032.4 | 101.5 | 10.17× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 300.0 | 10.23× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 490.0 | 10.24× faster |
| all | 3 elements | 1,128.6 | 109.1 | 10.34× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,250.0 | 600.0 | 10.42× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 190.0 | 10.42× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,703.5 | 1,875.5 | 10.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| nansum | 3 elements, finite/NaN | 2,349.5 | 220.0 | 10.68× faster |
| mean | 3 elements | 1,690.5 | 157.0 | 10.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,435.0 | 780.0 | 10.81× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 650.0 | 11.08× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,108.0 | 1,673.0 | 11.42× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| linalg.det | 3 × 3 | 1,485.3 | 124.1 | 11.97× faster |
| random.randint | 3 elements | 2,696.0 | 225.0 | 11.98× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 230.0 | 12.09× faster |
| determinant | 3 × 3 | 1,604.5 | 124.5 | 12.89× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,319.9 | 2,190.0 | 12.93× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,065.0 | 2,150.0 | 13.05× faster |
| linspace | 3 elements | 2,421.5 | 184.1 | 13.15× faster |
| normalize | 3 elements | 1,148.9 | 86.8 | 13.24× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,064.9 | 2,180.0 | 13.33× faster |
| 3D vector normalization | pre-existing rows | 1,169.9 | 87.5 | 13.37× faster |
| 2D vector normalization | pre-existing rows | 1,162.1 | 86.6 | 13.42× faster |
| roll | 3 elements | 4,259.5 | 316.5 | 13.46× faster |
| argwhere | 3 elements | 1,535.2 | 112.7 | 13.62× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,679.9 | 2,150.0 | 13.80× faster |
| Output reuse: var | 8 × 3, float64 | 5,525.0 | 400.0 | 13.81× faster |
| Output reuse: std | 8 × 3, float64 | 5,850.0 | 420.0 | 13.93× faster |
| tile | 3 elements | 1,989.5 | 141.0 | 14.11× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,865.0 | 550.0 | 14.30× faster |
| Arguments: unique equal nan | 8 elements | 5,295.0 | 370.0 | 14.31× faster |
| unique: return counts | 8 elements | 5,405.0 | 360.0 | 15.01× faster |
| nanmax | 3 elements, finite/NaN | 1,709.5 | 111.5 | 15.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,425.0 | 350.0 | 15.50× faster |
| Array protocol: contains | 3 int64 elements | 1,069.0 | 68.4 | 15.63× faster |
| nanmin | 3 elements, finite/NaN | 1,733.5 | 109.5 | 15.83× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.0 | 360.0 | 15.83× faster |
| Arguments: var correction | 8 × 3, float64 | 5,625.0 | 350.0 | 16.07× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,004.9 | 1,590.0 | 16.36× faster |
| Arguments: unique options | 8 elements | 8,835.0 | 530.0 | 16.67× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,270.0 | 550.0 | 16.85× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,910.0 | 345.0 | 17.13× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,995.0 | 1,630.0 | 17.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,214.9 | 1,570.0 | 17.33× faster |
| Arguments: std correction | 8 × 3, float64 | 5,960.0 | 340.0 | 17.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,625.0 | 320.0 | 17.58× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,544.9 | 1,550.0 | 18.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,070.0 | 850.0 | 20.08× faster |
| unique | 3 elements | 4,800.0 | 201.6 | 23.81× faster |
| std | 3 elements | 5,187.0 | 217.5 | 23.85× faster |
| isclose | 3 elements | 8,421.5 | 284.0 | 29.65× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,290.0 | 640.0 | 30.14× faster |
| unique: axis=0, return counts | 512 × 2 | 134,279.7 | 4,335.0 | 30.98× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,189.7 | 4,585.0 | 32.10× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,159.9 | 650.0 | 34.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 200,015.0 | 5,610.0 | 35.65× faster |
| unique: axis=0, return index | 8 × 2 | 16,880.0 | 470.0 | 35.91× faster |
| unique: axis=0, return index | 512 × 2 | 139,794.7 | 3,850.0 | 36.31× faster |
| unique: axis=0, return counts | 8 × 2 | 18,165.0 | 480.0 | 37.84× faster |
| allclose | 3 elements | 9,543.0 | 156.5 | 60.98× faster |
| 3D vector cross product | pre-existing rows | 11,083.5 | 95.3 | 116.30× faster |
| cross | 3 elements | 11,043.5 | 90.5 | 122.03× faster |
| Array protocol: repr | 3 int64 elements | 13,145.0 | 104.1 | 126.27× faster |
| coplanar | 4 points | 13,380.5 | 50.5 | 264.96× faster |
| coplanar | 1,024 points | 713,210.0 | 978.0 | 729.25× faster |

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
