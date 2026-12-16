# nvarray full benchmark (aarch64, linux)

**2026-12-16 16:26 MST** · **4082 benchmark measurements** · **2041 NumPy comparisons**

nvarray faster than NumPy: **2036/2041**
Median nvarray vs NumPy: **2.72× faster** · Average nvarray vs NumPy: **4.33× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 11,132.0 | 12,458.5 | 1.12× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 69.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 68.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.0 | 1.02× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.3 | 1.00× faster |
| Array method: tolist | 3 elements | 135.0 | 132.8 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 213.2 | 208.6 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,368.1 | 83,406.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,081.5 | 69,599.5 | 1.05× faster |
| Array protocol: len | 3 int64 elements | 56.3 | 53.4 | 1.05× faster |
| Array method: tobytes | 3 elements | 101.2 | 91.8 | 1.10× faster |
| Array method: reshape | 1,024 elements | 176.3 | 159.6 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 16,995.0 | 15,310.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 266.7 | 238.4 | 1.12× faster |
| Array method: transpose | 1,024 elements | 188.5 | 168.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.5 | 205.0 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 3 elements | 189.5 | 163.5 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 77,017.5 | 66,369.5 | 1.16× faster |
| Array method: ravel | 1,024 elements | 114.3 | 97.9 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,217.4 | 1,039.8 | 1.17× faster |
| zeros | 1,024 elements | 200.6 | 168.7 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.0 | 118.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 66,511.0 | 55,321.5 | 1.20× faster |
| Array method: ravel | 3 elements | 114.1 | 92.5 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Array method: reshape | 3 elements | 173.0 | 137.9 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,705.1 | 10,400.0 | 1.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,775.1 | 10,410.0 | 1.32× faster |
| empty | 3 elements | 124.7 | 93.8 | 1.33× faster |
| nvarray | 3 elements | 135.2 | 101.5 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| empty | 1,024 elements | 156.4 | 116.6 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,250.1 | 9,870.1 | 1.34× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 1,000.0 | 1.35× faster |
| random.seed | seed value | 1,376.5 | 1,003.5 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,471.1 | 1,070.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 610.0 | 1.38× faster |
| nvarray | 1,024 elements | 213.6 | 153.6 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,710.3 | 1,902.1 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 350.0 | 1.43× faster |
| zeros | 3 elements | 129.1 | 89.9 | 1.44× faster |
| multiply | 1,024 elements | 432.5 | 300.7 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| integer operator.greater | 1,024 elements, int64 | 426.0 | 292.5 | 1.46× faster |
| sqrt | 1,024 elements | 609.5 | 417.1 | 1.46× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 750.0 | 1.47× faster |
| integer equal | 1,024 elements, int64 | 396.7 | 270.4 | 1.47× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,933.5 | 3,321.0 | 1.49× faster |
| less | 1,024 elements | 405.8 | 271.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| float64 | scalar 1,024 | 128.5 | 85.5 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 3,890.0 | 1.51× faster |
| array | 3 elements | 216.6 | 143.4 | 1.51× faster |
| floor divide | 1,024 elements | 4,842.3 | 3,203.9 | 1.51× faster |
| Array method: copy | 1,024 elements | 312.6 | 206.2 | 1.52× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,599.0 | 1,054.0 | 1.52× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| greater equal | 1,024 elements | 404.6 | 265.8 | 1.52× faster |
| float64 | scalar 3 | 129.5 | 85.0 | 1.52× faster |
| integer operator.less | 1,024 elements, int64 | 414.6 | 272.0 | 1.52× faster |
| integer subtract | 1,024 elements, int64 | 460.5 | 301.5 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 411.1 | 266.8 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 417.3 | 270.1 | 1.54× faster |
| mod | 3 elements | 253.1 | 163.5 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 421.2 | 270.7 | 1.56× faster |
| radians | 3 elements | 213.9 | 137.4 | 1.56× faster |
| greater | 1,024 elements | 407.3 | 261.4 | 1.56× faster |
| less equal | 1,024 elements | 401.6 | 257.4 | 1.56× faster |
| integer less | 1,024 elements, int64 | 423.4 | 271.3 | 1.56× faster |
| random.rand | 1,024 elements | 4,014.0 | 2,572.0 | 1.56× faster |
| Output reuse: isfinite | 512 × 3, float64 | 455.0 | 290.0 | 1.57× faster |
| iterable | 1,024 elements | 111.5 | 71.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 3 elements | 110.0 | 70.0 | 1.57× faster |
| Array protocol: unpickle | 3 int64 elements | 2,471.9 | 1,568.7 | 1.58× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.9 | 281.2 | 1.58× faster |
| arctan | 1,024 elements | 3,424.0 | 2,169.0 | 1.58× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,171.0 | 7,075.0 | 1.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 600.0 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,870.1 | 3,680.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,065.5 | 3,792.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| remainder | 3 elements | 266.1 | 165.7 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Array method: all | 1,024 elements | 823.7 | 511.9 | 1.61× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| not equal | 1,024 elements | 438.4 | 271.5 | 1.61× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,365.5 | 7,038.5 | 1.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.5 | 650.0 | 1.62× faster |
| bitwise xor | 1,024 elements | 493.4 | 304.9 | 1.62× faster |
| operator.xor | 1,024 elements | 486.1 | 300.1 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| bitwise and | 1,024 elements | 493.0 | 303.8 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Array method: copy | 3 elements | 171.0 | 105.2 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| bitwise or | 1,024 elements | 473.1 | 289.9 | 1.63× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| deg2rad | 3 elements | 224.2 | 137.1 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| equal | 1,024 elements | 421.8 | 257.2 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 423.0 | 257.8 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 825.0 | 500.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 5,900.0 | 1.65× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 490.0 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,160.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| isnan | 1,024 elements | 380.0 | 229.5 | 1.66× faster |
| Array method: flatten | 1,024 elements | 324.6 | 195.7 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: degrees | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,850.0 | 5,900.0 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 501.1 | 298.9 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Array method: flatten | 3 elements | 175.7 | 104.3 | 1.68× faster |
| logical or | 1,024 elements | 747.1 | 443.3 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 438.3 | 258.8 | 1.69× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 360.0 | 1.69× faster |
| arcsinh | 1,024 elements | 6,887.5 | 4,061.5 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 509.1 | 300.2 | 1.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 491.0 | 289.3 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| integer multiply | 1,024 elements, int64 | 646.2 | 380.0 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 335.0 | 1.70× faster |
| trunc | 3 elements | 240.5 | 141.0 | 1.71× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,106.0 | 4,747.0 | 1.71× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 550.0 | 1.71× faster |
| fabs | 3 elements | 232.5 | 136.0 | 1.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 663.0 | 387.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.5 | 700.0 | 1.71× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,270.0 | 740.0 | 1.72× faster |
| integer multiply | 3 elements, int64 | 239.4 | 139.4 | 1.72× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| isinf | 1,024 elements | 387.0 | 224.0 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,120.0 | 1.73× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 265.0 | 1.74× faster |
| divide | 3 elements | 243.6 | 139.8 | 1.74× faster |
| integer add | 3 elements, int64 | 244.3 | 140.2 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 473.0 | 271.4 | 1.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.5 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.5 | 1.75× faster |
| degrees | 3 elements | 215.4 | 123.1 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: isinf | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| rad2deg | 3 elements | 215.2 | 122.5 | 1.76× faster |
| floor divide | 3 elements | 255.2 | 145.1 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: trunc | 512 × 3, float64 | 495.0 | 280.0 | 1.77× faster |
| operator.divmod | 3 elements | 563.3 | 318.4 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 650.0 | 1.77× faster |
| logical and | 1,024 elements | 751.2 | 422.9 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| fromiter | 3 elements | 453.5 | 255.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,336.2 | 2,424.4 | 1.79× faster |
| true divide | 1,024 elements | 479.1 | 267.8 | 1.79× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 950.0 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 1,780.0 | 990.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| divide | 1,024 elements | 482.1 | 267.5 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 410.0 | 1.80× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,325.0 | 730.0 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| subtract | 1,024 elements | 434.9 | 238.5 | 1.82× faster |
| sinh | 3 elements | 250.0 | 137.0 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 400.0 | 1.83× faster |
| arctan2 | 3 elements | 257.7 | 141.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| concatenate | 1,024 elements | 726.0 | 396.0 | 1.83× faster |
| ndim | 3 elements | 159.0 | 86.5 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 476.9 | 258.9 | 1.84× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 565.8 | 306.0 | 1.85× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| exp | 1,024 elements | 3,248.0 | 1,750.0 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 458.1 | 246.8 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 210.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,110.0 | 5,980.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 439.9 | 236.3 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.5 | 1.86× faster |
| unique: return counts | 512 elements | 7,115.0 | 3,820.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| trunc | 1,024 elements | 412.5 | 220.5 | 1.87× faster |
| ndim | 1,024 elements | 160.0 | 85.5 | 1.87× faster |
| logical xor | 3 elements | 245.9 | 131.4 | 1.87× faster |
| empty like | 3 elements | 206.0 | 110.0 | 1.87× faster |
| true divide | 3 elements | 248.6 | 132.6 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| arcsinh | 3 elements | 260.0 | 138.5 | 1.88× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,989.0 | 6,913.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 250.0 | 1.88× faster |
| integer negative | 1,024 elements, int64 | 372.1 | 197.9 | 1.88× faster |
| integer power | 3 elements, int64 | 256.5 | 136.4 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 335.0 | 1.88× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 555.0 | 295.0 | 1.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.5 | 198.5 | 1.89× faster |
| Array method: astype | 3 elements | 218.2 | 115.6 | 1.89× faster |
| Array method: max | 1,024 elements | 455.9 | 241.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.5 | 5,400.0 | 1.89× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 995.0 | 1.89× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 3,220.0 | 1.90× faster |
| add | 1,024 elements | 432.5 | 227.9 | 1.90× faster |
| concatenate | 3 elements | 402.5 | 212.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,635.1 | 860.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: exp | 512 × 3, float64 | 4,850.0 | 2,540.0 | 1.91× faster |
| random.uniform | 1,024 elements | 5,041.0 | 2,637.5 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| logical or | 3 elements | 244.6 | 127.5 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| expm1 | 3 elements | 240.0 | 125.0 | 1.92× faster |
| frombuffer.writable | 3 elements | 184.0 | 95.5 | 1.93× faster |
| arcsin | 3 elements | 246.0 | 127.5 | 1.93× faster |
| bitwise and | 3 elements | 245.7 | 127.2 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 184.5 | 95.5 | 1.93× faster |
| Array method: min | 1,024 elements | 486.2 | 251.6 | 1.93× faster |
| 2D vector component-wise division | pre-existing rows | 255.9 | 132.4 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| integer operator.add | 3 elements, int64 | 263.8 | 136.4 | 1.93× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 635.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| integer subtract | 3 elements, int64 | 256.9 | 132.5 | 1.94× faster |
| logical not | 1,024 elements | 675.3 | 348.1 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| integer pow | 3 elements, int64 | 246.5 | 126.9 | 1.94× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,437.5 | 11,031.5 | 1.94× faster |
| Output reuse: exp | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| left shift | 3 elements | 242.2 | 124.4 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| log10 | 3 elements | 250.5 | 128.5 | 1.95× faster |
| right shift | 3 elements | 257.0 | 131.8 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 210.0 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| maximum | 1,024 elements | 460.5 | 235.4 | 1.96× faster |
| exp | 3 elements | 236.0 | 120.0 | 1.97× faster |
| arctan | 3 elements | 244.0 | 124.0 | 1.97× faster |
| integer operator.multiply | 3 elements, int64 | 267.9 | 135.9 | 1.97× faster |
| expm1 | 1,024 elements | 3,818.5 | 1,937.0 | 1.97× faster |
| log1p | 3 elements | 250.0 | 126.5 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,250.0 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 260.0 | 131.0 | 1.98× faster |
| column stack | 1,024 elements | 1,686.5 | 849.0 | 1.99× faster |
| hypot | 3 elements | 244.1 | 122.5 | 1.99× faster |
| cos | 3 elements | 219.8 | 110.3 | 1.99× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 470.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| bitwise xor | 3 elements | 242.2 | 120.9 | 2.00× faster |
| log1p | 1,024 elements | 5,005.5 | 2,496.5 | 2.01× faster |
| integer floor divide | 3 elements, int64 | 244.6 | 121.6 | 2.01× faster |
| log | 3 elements | 242.5 | 120.5 | 2.01× faster |
| sin | 3 elements | 219.7 | 109.0 | 2.02× faster |
| bitwise or | 3 elements | 253.4 | 125.4 | 2.02× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 118.5 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,580.0 | 780.0 | 2.03× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 360.0 | 2.03× faster |
| logical and | 3 elements | 247.7 | 122.1 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| integer minimum | 3 elements, int64 | 241.2 | 118.7 | 2.03× faster |
| fmin | 1,024 elements | 505.0 | 248.5 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| integer add | 1,024 elements, int64 | 465.5 | 228.2 | 2.04× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 1,250.0 | 2.04× faster |
| fmax | 1,024 elements | 514.0 | 251.5 | 2.04× faster |
| integer maximum | 3 elements, int64 | 240.4 | 117.6 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| absolute | 1,024 elements | 374.0 | 182.8 | 2.05× faster |
| floor | 1,024 elements | 393.5 | 192.3 | 2.05× faster |
| integer operator.negative | 1,024 elements, int64 | 399.8 | 195.1 | 2.05× faster |
| Output reuse: sign | 512 × 3, float64 | 1,025.0 | 500.0 | 2.05× faster |
| bitwise not | 3 elements | 213.0 | 103.8 | 2.05× faster |
| right shift | 1,024 elements | 559.1 | 272.4 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| integer less | 3 elements, int64 | 253.4 | 123.4 | 2.05× faster |
| operator.left shift | 3 elements | 272.5 | 132.6 | 2.06× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| integer operator.subtract | 3 elements, int64 | 268.3 | 130.2 | 2.06× faster |
| copy | 3 elements | 300.0 | 145.5 | 2.06× faster |
| copy | 1,024 elements | 489.5 | 237.0 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 930.0 | 450.0 | 2.07× faster |
| integer equal | 3 elements, int64 | 240.8 | 116.5 | 2.07× faster |
| less equal | 3 elements | 248.8 | 120.3 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| minimum | 1,024 elements | 460.1 | 222.3 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 140.0 | 2.07× faster |
| integer not equal | 3 elements, int64 | 252.2 | 121.7 | 2.07× faster |
| integer remainder | 3 elements, int64 | 242.9 | 117.2 | 2.07× faster |
| square | 1,024 elements | 415.0 | 200.0 | 2.08× faster |
| empty like | 1,024 elements | 234.5 | 113.0 | 2.08× faster |
| integer less equal | 3 elements, int64 | 254.6 | 122.6 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.5 | 2.08× faster |
| log2 | 3 elements | 252.0 | 121.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| left shift | 1,024 elements | 520.9 | 249.5 | 2.09× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,725.0 | 3,700.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 4,840.0 | 2.10× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| integer greater | 3 elements, int64 | 254.2 | 121.3 | 2.10× faster |
| tan | 3 elements | 230.4 | 109.9 | 2.10× faster |
| integer mod | 3 elements, int64 | 247.3 | 117.9 | 2.10× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 690.5 | 329.0 | 2.10× faster |
| integer positive | 3 elements, int64 | 215.4 | 102.6 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 500.1 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| not equal | 3 elements | 246.0 | 117.0 | 2.10× faster |
| negative | 1,024 elements | 378.0 | 179.6 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,390.0 | 1,135.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| arccos | 3 elements | 219.8 | 104.2 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 263.6 | 124.7 | 2.11× faster |
| fmin.different | 1,024 elements | 469.5 | 222.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| minimum | 3 elements | 243.1 | 114.6 | 2.12× faster |
| nanmax | 1,024 elements, finite/NaN | 1,818.0 | 856.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 400.0 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 4,134.4 | 1,945.6 | 2.12× faster |
| less | 3 elements | 249.6 | 117.3 | 2.13× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 310.0 | 2.13× faster |
| greater equal | 3 elements | 249.5 | 117.1 | 2.13× faster |
| square | 3 elements | 235.5 | 110.5 | 2.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| abs | 1,024 elements | 371.9 | 174.2 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 280.0 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 205.0 | 2.15× faster |
| bitwise invert | 3 elements | 213.9 | 99.4 | 2.15× faster |
| maximum | 3 elements | 257.8 | 119.8 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Array method: astype | 1,024 elements | 464.4 | 215.3 | 2.16× faster |
| sign | 1,024 elements | 746.4 | 345.7 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,250.0 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| rint | 1,024 elements | 418.5 | 193.0 | 2.17× faster |
| isfinite | 1,024 elements | 373.0 | 172.0 | 2.17× faster |
| equal | 3 elements | 254.6 | 117.4 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 525.0 | 2.17× faster |
| invert | 3 elements | 215.3 | 99.1 | 2.17× faster |
| sign | 3 elements | 219.7 | 101.0 | 2.18× faster |
| operator.right shift | 3 elements | 266.3 | 122.3 | 2.18× faster |
| operator.floordiv | 3 elements | 278.6 | 127.7 | 2.18× faster |
| isscalar | 1,024 elements | 564.0 | 258.5 | 2.18× faster |
| signbit | 3 elements | 239.0 | 109.5 | 2.18× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,810.0 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 254.8 | 116.4 | 2.19× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 260.0 | 2.19× faster |
| size | 3 elements | 199.5 | 91.0 | 2.19× faster |
| size | 1,024 elements | 199.5 | 91.0 | 2.19× faster |
| operator.xor | 3 elements | 267.7 | 121.9 | 2.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 279.6 | 127.3 | 2.20× faster |
| integer negative | 3 elements, int64 | 215.5 | 98.1 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| greater | 3 elements | 262.7 | 119.3 | 2.20× faster |
| isscalar | 3 elements | 561.0 | 254.5 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| searchsorted | 1,024 elements | 9,180.5 | 4,155.0 | 2.21× faster |
| isinf | 3 elements | 242.0 | 109.5 | 2.21× faster |
| operator.left shift | 1,024 elements | 546.1 | 246.6 | 2.21× faster |
| rint | 3 elements | 236.0 | 106.5 | 2.22× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 185.0 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,530.0 | 690.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 5,000.0 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.8 | 120.6 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 485.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,800.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| signbit | 1,024 elements | 356.0 | 159.5 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| operator.right shift | 1,024 elements | 572.6 | 256.2 | 2.23× faster |
| positive | 3 elements | 218.0 | 97.4 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.0 | 99.1 | 2.24× faster |
| isnan | 3 elements | 250.0 | 111.5 | 2.24× faster |
| arcsin | 1,024 elements | 4,116.0 | 1,834.0 | 2.24× faster |
| negative | 3 elements | 219.5 | 97.8 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 262.2 | 116.8 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 262.0 | 116.6 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 265.7 | 118.2 | 2.25× faster |
| 3D vector absolute value | pre-existing rows | 216.0 | 96.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,350.5 | 2.26× faster |
| isfinite | 3 elements | 250.0 | 110.5 | 2.26× faster |
| integer absolute | 3 elements, int64 | 225.0 | 99.4 | 2.26× faster |
| reshape | 1,024 elements | 518.5 | 229.0 | 2.26× faster |
| column stack | 3 elements | 1,131.0 | 499.5 | 2.26× faster |
| ceil | 1,024 elements | 402.2 | 177.4 | 2.27× faster |
| logical not | 3 elements | 219.8 | 96.9 | 2.27× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,280.0 | 1,005.0 | 2.27× faster |
| power | 1,024 elements | 6,803.1 | 2,996.2 | 2.27× faster |
| sqrt | 3 elements | 221.9 | 97.7 | 2.27× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,137.5 | 936.5 | 2.28× faster |
| result type | 3 elements | 165.0 | 72.2 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.5 | 1,200.0 | 2.29× faster |
| integer abs | 3 elements, int64 | 217.0 | 94.5 | 2.30× faster |
| interp.periodic | 1,024 elements | 25,419.5 | 11,069.0 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 432.8 | 188.4 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,400.0 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,150.0 | 500.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| copysign | 3 elements | 270.5 | 117.5 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 446.2 | 193.8 | 2.30× faster |
| atleast 1d | 3 elements | 205.0 | 89.0 | 2.30× faster |
| integer operator.negative | 3 elements, int64 | 236.3 | 102.4 | 2.31× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.5 | 4,200.0 | 2.32× faster |
| atleast 1d | 1,024 elements | 205.5 | 88.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,450.0 | 4,500.0 | 2.32× faster |
| copysign | 1,024 elements | 778.0 | 335.0 | 2.32× faster |
| Output reuse: cos | 512 × 3, float64 | 5,805.0 | 2,490.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.5 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| Output reuse: hypot | 8 × 3, float64 | 490.0 | 210.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| floor | 3 elements | 218.2 | 93.5 | 2.33× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 680.0 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,710.0 | 2.34× faster |
| arange | 3 elements | 270.5 | 115.5 | 2.34× faster |
| integer operator.equal | 3 elements, int64 | 278.6 | 118.9 | 2.34× faster |
| integer floor divide | 1,024 elements, int64 | 1,195.5 | 510.2 | 2.34× faster |
| atleast 2d | 1,024 elements | 377.5 | 161.0 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 276.5 | 117.6 | 2.35× faster |
| atleast 2d | 3 elements | 381.5 | 161.5 | 2.36× faster |
| absolute | 3 elements | 217.4 | 92.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| arccos | 1,024 elements | 4,294.3 | 1,815.2 | 2.37× faster |
| Array method: max | 3 elements | 355.0 | 149.6 | 2.37× faster |
| operator.divmod | 1,024 elements | 1,918.6 | 808.2 | 2.37× faster |
| abs | 3 elements | 218.7 | 92.1 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 241.1 | 101.2 | 2.38× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,200.0 | 2.38× faster |
| integer operator.less equal | 3 elements, int64 | 277.9 | 116.6 | 2.38× faster |
| ceil | 3 elements | 230.3 | 96.4 | 2.39× faster |
| integer operator.add | 1,024 elements, int64 | 504.4 | 211.1 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,350.0 | 2.39× faster |
| pow | 1,024 elements | 6,804.7 | 2,843.9 | 2.39× faster |
| integer operator.not equal | 3 elements, int64 | 280.4 | 117.1 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,300.0 | 2.40× faster |
| power | 3 elements | 257.5 | 107.4 | 2.40× faster |
| fmax | 3 elements | 283.0 | 118.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,750.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,001.0 | 416.0 | 2.41× faster |
| result type | 1,024 elements | 174.0 | 72.2 | 2.41× faster |
| fmin | 3 elements | 282.0 | 117.0 | 2.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,465.0 | 3,090.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,900.0 | 2.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,685.0 | 1,110.0 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| divmod | 1,024 elements | 5,196.0 | 2,146.0 | 2.42× faster |
| unravel index | 3 elements | 515.0 | 212.5 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 449.2 | 185.3 | 2.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| Array method: prod | 3 elements | 429.5 | 176.5 | 2.43× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.0 | 340.0 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 450.0 | 2.44× faster |
| operator.floordiv | 1,024 elements | 1,211.8 | 495.2 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,550.5 | 3,900.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,350.0 | 3,000.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,900.5 | 4,850.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| around.decimals | 3 elements | 1,571.0 | 639.5 | 2.46× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,949.5 | 4,449.5 | 2.46× faster |
| integer operator.positive | 1,024 elements, int64 | 454.7 | 184.7 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,850.0 | 4,000.0 | 2.46× faster |
| integer operator.absolute | 3 elements, int64 | 234.2 | 95.1 | 2.46× faster |
| invert | 1,024 elements | 439.5 | 178.4 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 2,650.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,300.0 | 2.47× faster |
| integer divmod | 1,024 elements, int64 | 1,896.7 | 769.3 | 2.47× faster |
| bitwise not | 1,024 elements | 440.6 | 178.6 | 2.47× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,345.0 | 545.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,750.0 | 3,950.0 | 2.47× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,104.5 | 4,496.0 | 2.47× faster |
| 2D vector absolute value | pre-existing rows | 227.0 | 91.8 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,430.0 | 2.48× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 770.5 | 311.0 | 2.48× faster |
| bincount | 3 elements | 256.5 | 103.5 | 2.48× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 250.0 | 2.48× faster |
| vstack | 3 elements | 1,261.5 | 508.5 | 2.48× faster |
| round.decimals | 3 elements | 1,568.5 | 629.5 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 460.8 | 184.7 | 2.49× faster |
| diag | 32 elements | 954.5 | 382.5 | 2.50× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,770.0 | 2,710.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.5 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| integer operator.invert | 1,024 elements, int64 | 453.6 | 181.0 | 2.51× faster |
| round.decimals | 1,024 elements | 2,203.0 | 879.0 | 2.51× faster |
| pow | 3 elements | 269.3 | 107.4 | 2.51× faster |
| bitwise invert | 1,024 elements | 448.0 | 178.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| Output reuse: divide | 8 × 3, float64 | 455.0 | 180.0 | 2.53× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| around.decimals | 1,024 elements | 2,212.0 | 873.5 | 2.53× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 450.0 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,550.0 | 1,400.0 | 2.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| Array method: min | 3 elements | 390.0 | 153.6 | 2.54× faster |
| log | 1,024 elements | 3,624.0 | 1,425.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,000.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,400.0 | 2,900.0 | 2.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 435.0 | 2.55× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 470.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 241.2 | 94.4 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.5 | 4,800.0 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 244.7 | 95.4 | 2.56× faster |
| bool | scalar 1,024 | 192.5 | 75.0 | 2.57× faster |
| 2D vector negation | pre-existing rows | 234.1 | 91.2 | 2.57× faster |
| add | 3 elements | 244.2 | 95.1 | 2.57× faster |
| array equiv | 1,024 elements | 1,298.5 | 505.0 | 2.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 630.0 | 2.57× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 175.0 | 2.57× faster |
| frombuffer | 3 elements | 222.5 | 86.5 | 2.57× faster |
| frombuffer | 1,024 elements | 223.0 | 86.5 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 480.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| nanmin | 1,024 elements, finite/NaN | 1,888.0 | 730.5 | 2.58× faster |
| log2 | 1,024 elements | 3,637.5 | 1,407.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| bool | scalar 3 | 194.5 | 75.0 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,105.0 | 1,580.0 | 2.60× faster |
| 3D vector unary plus | pre-existing rows | 246.1 | 94.7 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,650.0 | 2.60× faster |
| 3D vector negation | pre-existing rows | 238.2 | 91.4 | 2.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,165.0 | 830.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 730.0 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| reshape | 3 elements | 510.0 | 194.5 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 4,500.0 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 4,500.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| transpose | 16 × 64 | 307.5 | 117.0 | 2.63× faster |
| multiply | 3 elements | 254.4 | 96.7 | 2.63× faster |
| unravel index | 1,024 elements | 1,857.0 | 705.5 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| full | 1,024 elements | 739.5 | 280.5 | 2.64× faster |
| shape | 3 elements | 181.0 | 68.5 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| subtract | 3 elements | 242.8 | 91.8 | 2.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,300.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,900.0 | 2.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 730.0 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,100.0 | 2.66× faster |
| diag | 3 elements | 769.0 | 288.5 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 4,500.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| eye | 32 × 32 | 1,004.5 | 376.5 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 850.0 | 2.67× faster |
| sinh | 1,024 elements | 6,440.5 | 2,411.5 | 2.67× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,650.0 | 18,194.5 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 310.0 | 2.68× faster |
| Array method: any | 3 elements | 718.0 | 268.0 | 2.68× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 530.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 4,400.0 | 2.68× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,800.5 | 2.68× faster |
| diagonal | 1 × 3 | 498.0 | 185.5 | 2.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,190.0 | 815.0 | 2.69× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,965.0 | 730.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: sin | 512 × 3, float64 | 6,010.0 | 2,230.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| transpose | 1 × 3 | 316.5 | 117.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.5 | 4,100.0 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.5 | 1,200.0 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,550.0 | 940.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,300.0 | 4,900.0 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,400.0 | 2.71× faster |
| array equal | 1,024 elements | 1,121.0 | 413.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,450.0 | 900.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,800.0 | 4,700.0 | 2.72× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 2,040.0 | 2.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 165.0 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 2,035.0 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,965.0 | 1,450.0 | 2.73× faster |
| Output reuse: subtract | 8 × 3, float64 | 465.0 | 170.0 | 2.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,050.0 | 4,400.0 | 2.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,350.5 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,500.0 | 2.74× faster |
| diagonal | 32 × 32 | 507.0 | 185.0 | 2.74× faster |
| nonzero | 3 elements | 410.5 | 149.5 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.0 | 610.0 | 2.75× faster |
| ones | 1,024 elements | 833.0 | 301.3 | 2.76× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 415.0 | 150.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: less | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 393.7 | 141.4 | 2.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 309.5 | 111.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,175.0 | 420.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| eye | 2 × 2 | 750.5 | 268.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,050.0 | 4,300.0 | 2.80× faster |
| 3D vector addition | pre-existing rows | 278.1 | 99.2 | 2.80× faster |
| Arguments: unique equal nan | 512 elements | 7,365.0 | 2,620.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 750.0 | 2.81× faster |
| outer | 1,024 elements | 6,404.0 | 2,275.5 | 2.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.8 | 93.7 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| vstack | 1,024 elements | 2,019.5 | 714.5 | 2.83× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| divmod | 3 elements | 566.7 | 200.3 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.5 | 900.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,900.0 | 4,900.0 | 2.84× faster |
| full like | 1,024 elements | 861.5 | 303.5 | 2.84× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 155.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| array equiv | 3 elements | 1,060.5 | 373.0 | 2.84× faster |
| Arguments: index range | 512 × 3, float64 | 18,005.0 | 6,330.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,950.0 | 4,200.0 | 2.85× faster |
| logical xor | 1,024 elements | 855.1 | 300.4 | 2.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,350.0 | 2.85× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,540.0 | 2,640.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,200.0 | 420.0 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 5,700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 4,150.0 | 2.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 780.0 | 2.87× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 3,570.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 4,300.0 | 2.88× faster |
| count nonzero | 3 elements | 223.5 | 77.5 | 2.88× faster |
| arctan2 | 1,024 elements | 8,832.8 | 3,060.5 | 2.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,550.0 | 4,000.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 450.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,000.0 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,550.5 | 2,600.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,400.0 | 2.91× faster |
| fmin.different | 3 elements | 251.0 | 86.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.8 | 89.9 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D vector addition | pre-existing rows | 274.7 | 93.6 | 2.93× faster |
| flip | 3 elements | 343.0 | 116.5 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.5 | 900.0 | 2.95× faster |
| trace | 32 × 32 | 758.5 | 257.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 4,500.0 | 2.96× faster |
| flip | 1,024 elements | 346.0 | 117.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,550.0 | 1,200.0 | 2.96× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,930.0 | 990.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,600.0 | 2.96× faster |
| sort | 3 elements, non-monotonic | 577.0 | 194.0 | 2.97× faster |
| stack | 1,024 elements | 1,880.0 | 630.4 | 2.98× faster |
| Output reuse: sum | 512 × 3, float64 | 5,120.0 | 1,710.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 5,400.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 330.0 | 3.00× faster |
| all | 1,024 elements | 1,337.2 | 445.4 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,663.0 | 552.5 | 3.01× faster |
| count nonzero | 1,024 elements | 512.5 | 170.0 | 3.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,850.0 | 2,600.0 | 3.02× faster |
| Arguments: take clip | 8 × 3, float64 | 785.0 | 260.0 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 5,000.0 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 4,200.0 | 3.02× faster |
| Array protocol: iter | 3 int64 elements | 438.8 | 145.0 | 3.03× faster |
| intp | scalar 1,024 | 225.5 | 74.5 | 3.03× faster |
| int64 | scalar 1,024 | 224.0 | 74.0 | 3.03× faster |
| arange | 1,024 elements | 621.6 | 204.9 | 3.03× faster |
| intp | scalar 3 | 224.5 | 74.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,300.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 950.0 | 3.05× faster |
| int64 | scalar 3 | 226.0 | 74.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 900.0 | 3.06× faster |
| integer pow | 1,024 elements, int64 | 1,521.1 | 497.5 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 5,200.0 | 3.06× faster |
| Array method: sum | 1,024 elements | 515.9 | 168.6 | 3.06× faster |
| trace | 1 × 3 | 752.0 | 245.5 | 3.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 600.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| Arguments: interp period | 512 elements | 9,790.0 | 3,190.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| squeeze | 1 × 3 | 233.5 | 76.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| normalize | 1,024 elements | 1,977.9 | 641.4 | 3.08× faster |
| matmul | 3 elements | 454.5 | 147.3 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,135.0 | 690.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 5,200.5 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,336.6 | 431.3 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| integer power | 1,024 elements, int64 | 1,582.2 | 510.3 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,350.0 | 4,950.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,850.5 | 5,100.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 410.0 | 3.12× faster |
| 2D vector subtraction | pre-existing rows | 277.4 | 88.8 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 3D vector subtraction | pre-existing rows | 278.8 | 89.2 | 3.13× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,768.5 | 19,757.5 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,950.0 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 413.0 | 132.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| stack | 3 elements | 1,304.7 | 415.9 | 3.14× faster |
| integer operator.power | 1,024 elements, int64 | 1,516.1 | 482.6 | 3.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.5 | 4,700.0 | 3.15× faster |
| take | 1,024 elements | 1,471.0 | 466.5 | 3.15× faster |
| array equal | 3 elements | 872.5 | 276.5 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,055.0 | 650.0 | 3.16× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.5 | 3.16× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.5 | 3.16× faster |
| frombuffer.offset | 3 elements | 419.5 | 132.5 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: std | 512 × 3, float64 | 15,685.0 | 4,930.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 670.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| fliplr | 3 elements | 281.5 | 87.5 | 3.22× faster |
| fliplr | 1,024 elements | 281.5 | 87.5 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 750.0 | 3.23× faster |
| ix  | 1,024 elements | 1,670.0 | 517.3 | 3.23× faster |
| linspace: dtype=float64 | 512 samples | 3,230.0 | 1,000.0 | 3.23× faster |
| integer remainder | 1,024 elements, int64 | 1,638.4 | 505.7 | 3.24× faster |
| positive | 1,024 elements | 606.1 | 187.0 | 3.24× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,240.0 | 690.0 | 3.25× faster |
| random.randint | 1,024 elements | 9,133.5 | 2,813.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 17,570.1 | 5,402.2 | 3.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 590.0 | 3.25× faster |
| 3D vector addition | indexed row, tuple as left operand | 519.5 | 158.3 | 3.28× faster |
| Arguments: index range | 8 × 3, float64 | 1,510.0 | 460.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| isneginf | 1,024 elements | 1,150.5 | 350.0 | 3.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.0 | 620.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 522.2 | 158.1 | 3.30× faster |
| diff | 1,024 elements | 1,587.5 | 480.5 | 3.30× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 493.4 | 149.3 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,636.8 | 493.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 150.0 | 3.33× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 526.3 | 157.4 | 3.34× faster |
| diff | 3 elements | 1,356.5 | 403.5 | 3.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 565.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 502.3 | 149.2 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 560.0 | 3.38× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 320.0 | 3.38× faster |
| Arguments: std correction | 512 × 3, float64 | 15,920.0 | 4,710.0 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,713.1 | 506.8 | 3.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,960.0 | 4,720.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as left operand | 507.0 | 149.5 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,150.0 | 3.39× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 280.0 | 3.39× faster |
| moveaxis | 1 × 3 | 2,019.5 | 595.0 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 535.9 | 157.8 | 3.40× faster |
| broadcast arrays | 3 elements | 934.5 | 275.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| ix  | 3 elements | 1,677.0 | 491.6 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 943.5 | 276.0 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,694.0 | 495.5 | 3.42× faster |
| cumprod | 1,024 elements | 4,475.3 | 1,308.8 | 3.42× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 350.0 | 3.43× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.2 | 148.1 | 3.43× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 770.5 | 224.5 | 3.43× faster |
| Array method: any | 1,024 elements | 895.0 | 260.5 | 3.44× faster |
| identity | 32 × 32 | 1,398.0 | 406.5 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| vecdot | 3 elements | 404.0 | 117.0 | 3.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.8 | 147.1 | 3.46× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 260.0 | 3.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,005.0 | 290.0 | 3.47× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,110.0 | 320.0 | 3.47× faster |
| moveaxis | 16 × 64 | 2,048.0 | 589.0 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| flatnonzero | 3 elements | 754.0 | 216.5 | 3.48× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,010.0 | 290.0 | 3.48× faster |
| random.rand | 3 elements | 468.5 | 134.0 | 3.50× faster |
| Array method: sum | 3 elements | 384.8 | 110.0 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 523.8 | 149.7 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 260.0 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 530.6 | 151.4 | 3.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,470.0 | 2,130.0 | 3.51× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,570.0 | 4,720.0 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,050.0 | 3.52× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,990.0 | 2,265.0 | 3.53× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 1,970.0 | 3.53× faster |
| meshgrid | two 32-element vectors | 7,985.0 | 2,258.0 | 3.54× faster |
| remainder | 1,024 elements | 5,127.0 | 1,447.3 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| log10 | 1,024 elements | 5,283.0 | 1,490.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,995.0 | 1,400.0 | 3.57× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,590.0 | 1,565.0 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 537.7 | 150.4 | 3.58× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 590.0 | 3.58× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 590.0 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.5 | 900.0 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,050.0 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 4,500.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 534.1 | 147.4 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 428.3 | 117.9 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,985.0 | 2,465.0 | 3.65× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 255.0 | 3.65× faster |
| integer divide | 3 elements, int64 | 545.2 | 149.3 | 3.65× faster |
| ones like | 1,024 elements | 1,033.5 | 283.0 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 470.0 | 3.66× faster |
| integer operator.matmul | 3 elements, int64 | 460.6 | 125.8 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 210.0 | 3.67× faster |
| mod | 1,024 elements | 5,102.7 | 1,389.6 | 3.67× faster |
| linspace: retstep=True | 512 samples | 3,050.1 | 830.0 | 3.67× faster |
| take | 3 elements | 665.0 | 180.0 | 3.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,350.0 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,575.0 | 965.0 | 3.70× faster |
| 3D vector addition | indexed row, tuple as right operand | 550.4 | 148.5 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 551.9 | 148.7 | 3.71× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.5 | 112.0 | 3.73× faster |
| broadcast shapes | 1,024 elements | 894.0 | 239.5 | 3.73× faster |
| fromiter | 1,024 elements | 14,619.5 | 3,916.5 | 3.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 423.0 | 113.3 | 3.73× faster |
| ravel multi index | 3 elements | 638.5 | 171.0 | 3.73× faster |
| Output reuse: mean | 512 × 3, float64 | 6,395.0 | 1,710.0 | 3.74× faster |
| 2D vector addition | existing row, tuple as left operand | 444.3 | 118.8 | 3.74× faster |
| linalg.norm | 1,024 elements | 1,198.6 | 319.9 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| where | 1,024 elements | 1,065.7 | 284.0 | 3.75× faster |
| linspace: dtype=int64 | 512 samples | 3,940.1 | 1,050.0 | 3.75× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.2 | 118.9 | 3.75× faster |
| squared distance | 1,024 elements | 1,328.9 | 353.4 | 3.76× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 424.2 | 112.5 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| argmax | 1,024 elements | 1,169.5 | 309.5 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 545.7 | 144.4 | 3.78× faster |
| broadcast shapes | 3 elements | 904.5 | 239.0 | 3.78× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,624.0 | 1,221.0 | 3.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.2 | 117.7 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| identity | 2 × 2 | 1,120.5 | 294.5 | 3.80× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 939.0 | 246.5 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.5 | 800.0 | 3.81× faster |
| integer operator.true divide | 3 elements, int64 | 540.0 | 141.5 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| rollaxis | 1 × 3 | 502.5 | 131.5 | 3.82× faster |
| radians | 1,024 elements | 1,191.0 | 311.5 | 3.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D vector addition | existing row, tuple as right operand | 434.0 | 113.1 | 3.84× faster |
| hstack | 1,024 elements | 1,387.6 | 361.3 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 190.0 | 3.84× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,669.0 | 434.0 | 3.85× faster |
| where | 3 elements | 522.9 | 135.9 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.5 | 3.85× faster |
| rollaxis | 16 × 64 | 505.0 | 131.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| deg2rad | 1,024 elements | 1,183.6 | 305.6 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector addition | existing row, tuple as left operand | 443.1 | 114.2 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 450.0 | 3.89× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 450.0 | 3.89× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 935.5 | 240.0 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| integer true divide | 3 elements, int64 | 556.2 | 142.3 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.5 | 111.7 | 3.93× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.7 | 113.1 | 3.93× faster |
| Array method: all | 3 elements | 609.1 | 154.9 | 3.93× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| integer true divide | 1,024 elements, int64 | 1,256.6 | 316.5 | 3.97× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 390.0 | 3.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 469.8 | 117.8 | 3.99× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,350.5 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 150.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.5 | 500.0 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 456.1 | 113.5 | 4.02× faster |
| degrees | 1,024 elements | 1,185.4 | 293.7 | 4.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,250.0 | 1,300.0 | 4.04× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,102.5 | 2,990.5 | 4.05× faster |
| rad2deg | 1,024 elements | 1,248.0 | 306.6 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.5 | 1,300.0 | 4.08× faster |
| repeat | 1,024 elements | 1,865.0 | 457.0 | 4.08× faster |
| expand dims | 3 elements | 1,177.5 | 288.5 | 4.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,241.1 | 5,202.3 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 459.4 | 112.3 | 4.09× faster |
| expand dims | 1,024 elements | 1,178.5 | 288.0 | 4.09× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,410.0 | 4,249.0 | 4.10× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,975.0 | 970.0 | 4.10× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,770.1 | 7,000.1 | 4.11× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,810.0 | 440.0 | 4.11× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,110.0 | 1,240.0 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as left operand | 466.8 | 113.2 | 4.12× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,960.0 | 960.0 | 4.12× faster |
| integer divide | 1,024 elements, int64 | 1,295.9 | 313.6 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.5 | 3,000.0 | 4.13× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| unique: return index | 512 elements | 8,460.0 | 2,040.0 | 4.15× faster |
| broadcast to | 1,024 elements | 1,591.5 | 383.5 | 4.15× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,665.0 | 880.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,855.0 | 680.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| in-place mod | 1,024 elements | 2,100.0 | 500.0 | 4.20× faster |
| isposinf | 1,024 elements | 1,466.0 | 349.0 | 4.20× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,256.1 | 298.6 | 4.21× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 190.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,800.0 | 2,800.0 | 4.21× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| matmul | 1,024 elements | 933.5 | 221.3 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,470.2 | 6,970.0 | 4.23× faster |
| clip | 1,024 elements | 1,614.8 | 381.9 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,010.0 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,700.0 | 3,000.0 | 4.23× faster |
| array split | 3 elements | 3,860.0 | 910.5 | 4.24× faster |
| array split | 1,024 elements | 4,451.5 | 1,050.0 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| ptp | 1,024 elements | 1,584.0 | 372.5 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 480.0 | 112.5 | 4.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,610.0 | 845.0 | 4.27× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,240.0 | 290.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: var | 512 × 3, float64 | 15,160.0 | 3,530.0 | 4.29× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.5 | 750.0 | 4.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 530.0 | 4.34× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,425.0 | 1,250.0 | 4.34× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,910.0 | 440.0 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 21,453.1 | 4,933.0 | 4.35× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,050.0 | 470.0 | 4.36× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 650.0 | 4.37× faster |
| cumsum | 1,024 elements | 4,450.5 | 1,018.0 | 4.37× faster |
| full | 3 elements | 488.5 | 111.5 | 4.38× faster |
| broadcast to | 3 elements | 1,675.5 | 382.0 | 4.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,345.1 | 5,990.0 | 4.40× faster |
| distance | 1,024 elements | 1,720.6 | 390.5 | 4.41× faster |
| meshgrid | two 3-element vectors | 7,617.0 | 1,721.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| full like | 3 elements | 663.5 | 149.0 | 4.45× faster |
| indices | 32 × 32 | 2,422.5 | 543.0 | 4.46× faster |
| 3D vector dot product | pre-existing rows | 349.4 | 78.2 | 4.47× faster |
| Output reuse: stack | 512 × 3, float64 | 4,740.0 | 1,060.0 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 960.0 | 4.48× faster |
| around | 1,024 elements | 909.5 | 202.5 | 4.49× faster |
| hypot | 1,024 elements | 4,216.0 | 936.9 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| split | 1,024 elements | 4,957.0 | 1,101.0 | 4.50× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 175.0 | 4.51× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 8,130.0 | 1,800.0 | 4.52× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,420.1 | 6,270.1 | 4.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,435.0 | 3,390.0 | 4.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 800.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| repeat | 3 elements | 636.0 | 139.0 | 4.58× faster |
| 2D vector dot product | pre-existing rows | 349.8 | 76.4 | 4.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,590.1 | 1,000.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D vector cross product | pre-existing rows | 332.6 | 72.3 | 4.60× faster |
| vecdot | 1,024 elements | 886.0 | 192.5 | 4.60× faster |
| operator.matmul | 3 elements | 435.5 | 94.5 | 4.61× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 160.0 | 4.62× faster |
| split | 3 elements | 4,419.0 | 954.5 | 4.63× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,500.0 | 4.64× faster |
| dot | 3 elements | 355.1 | 76.5 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,580.0 | 340.0 | 4.65× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,455.0 | 525.0 | 4.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 490.0 | 4.71× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 180.0 | 4.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| Arguments: var correction | 512 × 3, float64 | 16,085.0 | 3,385.0 | 4.75× faster |
| Output reuse: take | 512 × 3, float64 | 2,045.0 | 430.0 | 4.76× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,569.5 | 329.0 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| Array method: mean | 1,024 elements | 1,549.0 | 323.5 | 4.79× faster |
| interp.unordered | 3 elements | 570.5 | 119.0 | 4.79× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 980.0 | 4.81× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,060.0 | 3,340.0 | 4.81× faster |
| interp | 1,024 elements | 3,329.5 | 691.0 | 4.82× faster |
| interp | 3 elements | 563.0 | 116.5 | 4.83× faster |
| round | 1,024 elements | 856.4 | 177.1 | 4.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 6,050.0 | 1,250.0 | 4.84× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 380.0 | 4.84× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 970.0 | 4.90× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 200.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| argwhere | 1,024 elements | 3,635.6 | 737.4 | 4.93× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 960.0 | 4.94× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 340.0 | 4.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,345.0 | 1,485.0 | 4.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 220.0 | 4.95× faster |
| operator.matmul | 1,024 elements | 865.0 | 174.5 | 4.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,415.0 | 480.1 | 5.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,625.0 | 520.0 | 5.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| determinant | 32 × 32 | 6,318.2 | 1,245.7 | 5.07× faster |
| array | 1,024 elements | 18,509.9 | 3,634.0 | 5.09× faster |
| inner | 1,024 elements | 911.0 | 178.0 | 5.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,485.0 | 680.0 | 5.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| inner | 3 elements | 463.0 | 90.0 | 5.14× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 190.0 | 5.21× faster |
| 2D vector squared length | pre-existing rows | 383.3 | 73.3 | 5.23× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,005.0 | 1,720.0 | 5.24× faster |
| amax | 1,024 elements | 1,028.5 | 196.2 | 5.24× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,263.5 | 6,534.5 | 5.24× faster |
| squared length | 1,024 elements | 818.3 | 155.7 | 5.26× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,840.0 | 350.0 | 5.26× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| nonzero | 1,024 elements | 2,290.0 | 435.0 | 5.26× faster |
| linalg.det | 32 × 32 | 6,305.6 | 1,196.4 | 5.27× faster |
| dot | 1,024 elements | 831.5 | 157.7 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| amin | 1,024 elements | 1,031.7 | 194.4 | 5.31× faster |
| flatnonzero | 1,024 elements | 2,642.5 | 497.5 | 5.31× faster |
| Array method: mean | 3 elements | 1,379.0 | 259.0 | 5.32× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,145.0 | 590.0 | 5.33× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,840.0 | 345.0 | 5.33× faster |
| bincount | 1,024 elements | 1,278.5 | 238.5 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,090.0 | 940.0 | 5.41× faster |
| 3D vector squared length | pre-existing rows | 383.1 | 70.6 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,720.0 | 500.0 | 5.44× faster |
| Output reuse: logical or | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.5 | 550.0 | 5.46× faster |
| hstack | 3 elements | 918.7 | 167.4 | 5.49× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 280.0 | 5.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| squared length | 3 elements | 408.7 | 73.2 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| Output reuse: amax | 8 × 3, float64 | 1,400.0 | 250.0 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: prod | 8 × 3, float64 | 1,350.0 | 240.0 | 5.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,140.0 | 1,800.0 | 5.63× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| Array protocol: contains | 1,024 int64 elements | 1,231.2 | 217.0 | 5.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 185.0 | 5.68× faster |
| ones | 3 elements | 550.1 | 96.9 | 5.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,745.1 | 2,940.0 | 5.70× faster |
| prod | 1,024 elements | 2,528.0 | 443.5 | 5.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 240.0 | 5.71× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 36,105.0 | 6,299.0 | 5.73× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,875.0 | 1,890.0 | 5.75× faster |
| ravel multi index | 1,024 elements | 3,782.0 | 656.5 | 5.76× faster |
| Arguments: unique options | 512 elements | 16,360.0 | 2,830.0 | 5.78× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,007.5 | 1,201.0 | 5.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 325.0 | 5.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,730.0 | 460.0 | 5.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 800.0 | 5.94× faster |
| Output reuse: amin | 8 × 3, float64 | 1,430.0 | 240.0 | 5.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,675.0 | 1,790.1 | 5.96× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,350.5 | 1,900.0 | 5.97× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,611.5 | 4,787.5 | 5.98× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,420.0 | 5.98× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,870.0 | 480.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| diagflat | 32 elements | 2,684.0 | 445.5 | 6.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,895.1 | 480.0 | 6.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| around | 3 elements | 721.0 | 119.0 | 6.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 140.0 | 6.07× faster |
| argmax | 3 elements | 773.0 | 127.0 | 6.09× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| argmin | 3 elements | 796.5 | 130.5 | 6.10× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,800.0 | 290.0 | 6.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,900.0 | 6.26× faster |
| zeros like | 1,024 elements | 933.0 | 148.8 | 6.27× faster |
| unique: return index | 8 elements | 2,760.0 | 440.0 | 6.27× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,253.0 | 198.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| sum | 1,024 elements | 1,105.0 | 173.7 | 6.36× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,724.0 | 270.0 | 6.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,900.0 | 6.42× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 210.0 | 6.43× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,095.0 | 170.0 | 6.44× faster |
| random.uniform | 3 elements | 1,186.5 | 184.0 | 6.45× faster |
| argmin | 1,024 elements | 1,249.0 | 192.5 | 6.49× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,920.0 | 450.0 | 6.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,435.0 | 2,370.0 | 6.51× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,260.0 | 1,110.0 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 270.0 | 6.56× faster |
| searchsorted | 3 elements | 656.5 | 100.0 | 6.57× faster |
| ones like | 3 elements | 759.5 | 115.5 | 6.58× faster |
| linspace: dtype=int64 | 8 samples | 3,290.0 | 500.0 | 6.58× faster |
| linspace: dtype=float64 | 8 samples | 2,865.0 | 435.0 | 6.59× faster |
| isclose | 1,024 elements | 11,850.5 | 1,798.0 | 6.59× faster |
| linspace | 1,024 elements | 3,150.1 | 477.4 | 6.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.5 | 1,100.0 | 6.64× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,790.0 | 1,170.0 | 6.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| diagflat | 3 elements | 2,331.5 | 349.5 | 6.67× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,540.0 | 830.0 | 6.67× faster |
| round | 3 elements | 660.5 | 97.5 | 6.77× faster |
| argsort | 3 elements, non-monotonic | 912.0 | 134.5 | 6.78× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,665.0 | 1,130.0 | 6.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,688.0 | 245.0 | 6.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 550.0 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,650.0 | 1,100.0 | 6.95× faster |
| outer | 3 elements | 1,164.0 | 167.0 | 6.97× faster |
| linspace: dtype=bool | 8 samples | 3,075.1 | 440.0 | 6.99× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,485.2 | 4,070.1 | 7.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,600.0 | 1,800.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.5 | 1,100.0 | 7.00× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 380.0 | 7.03× faster |
| tile | 1,024 elements | 2,246.5 | 319.5 | 7.03× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 150.0 | 7.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,800.0 | 1,100.0 | 7.09× faster |
| any | 3 elements | 1,167.5 | 164.0 | 7.12× faster |
| interp.unordered | 1,024 elements | 43,049.0 | 6,031.0 | 7.14× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,785.0 | 250.0 | 7.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| allclose | 1,024 elements | 12,004.5 | 1,663.5 | 7.22× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 335.0 | 7.28× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,771.0 | 242.5 | 7.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,450.0 | 1,700.0 | 7.32× faster |
| Arguments: interp period | 8 elements | 5,870.0 | 795.0 | 7.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| zeros like | 3 elements | 685.9 | 92.4 | 7.42× faster |
| ptp | 3 elements | 1,444.5 | 194.0 | 7.45× faster |
| isneginf | 3 elements | 814.0 | 108.5 | 7.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,320.0 | 440.0 | 7.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| prod | 3 elements | 933.0 | 122.0 | 7.65× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,465.0 | 190.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,470.0 | 190.0 | 7.74× faster |
| cumsum | 3 elements | 1,070.0 | 137.0 | 7.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,605.1 | 3,470.0 | 7.96× faster |
| cumprod | 3 elements | 992.8 | 124.2 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 850.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,130.2 | 3,495.0 | 8.05× faster |
| indices | 2 × 2 | 1,717.0 | 212.0 | 8.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,115.2 | 3,465.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,803.0 | 221.0 | 8.16× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,025.2 | 3,420.0 | 8.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,900.0 | 230.0 | 8.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,320.1 | 1,610.0 | 8.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,450.5 | 900.0 | 8.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,450.1 | 3,435.0 | 8.28× faster |
| any | 1,024 elements | 1,364.0 | 163.5 | 8.34× faster |
| amax | 3 elements | 925.6 | 110.5 | 8.38× faster |
| mean | 1,024 elements | 1,848.5 | 220.0 | 8.40× faster |
| 2D vector squared distance | pre-existing rows | 613.5 | 72.8 | 8.43× faster |
| interp.periodic | 3 elements | 5,554.5 | 659.0 | 8.43× faster |
| 3D vector squared distance | pre-existing rows | 645.7 | 76.6 | 8.43× faster |
| squared distance | 3 elements | 610.6 | 72.1 | 8.47× faster |
| sum | 3 elements | 986.5 | 116.3 | 8.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,465.1 | 3,460.0 | 8.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,785.1 | 3,450.0 | 8.63× faster |
| amin | 3 elements | 925.9 | 107.2 | 8.64× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,542.5 | 178.0 | 8.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 700.0 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,935.0 | 220.0 | 8.80× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,131.0 | 128.5 | 8.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,485.0 | 280.0 | 8.88× faster |
| var | 1,024 elements | 5,591.5 | 622.5 | 8.98× faster |
| clip | 3 elements | 1,308.3 | 144.9 | 9.03× faster |
| cross | 1,024 × 3 | 16,275.9 | 1,800.3 | 9.04× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,635.0 | 180.0 | 9.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| std | 1,024 elements | 5,985.5 | 654.5 | 9.15× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,015.0 | 220.0 | 9.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 255.0 | 9.22× faster |
| isposinf | 3 elements | 1,016.5 | 110.0 | 9.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,000.0 | 750.0 | 9.33× faster |
| linalg.norm | 3 elements | 779.7 | 82.9 | 9.41× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 520.0 | 9.44× faster |
| 3D vector distance | pre-existing rows | 1,030.9 | 108.4 | 9.51× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,810.0 | 190.0 | 9.53× faster |
| sin | 1,024 elements | 4,045.4 | 423.7 | 9.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 190.0 | 9.63× faster |
| roll | 1,024 elements | 4,734.5 | 490.5 | 9.65× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,844.0 | 600.0 | 9.74× faster |
| 3D vector length (norm) | pre-existing rows | 777.4 | 79.4 | 9.79× faster |
| Output reuse: mean | 8 × 3, float64 | 2,520.0 | 255.0 | 9.88× faster |
| 2D vector length (norm) | pre-existing rows | 789.6 | 79.1 | 9.98× faster |
| distance | 3 elements | 1,037.3 | 103.7 | 10.00× faster |
| all | 3 elements | 1,145.3 | 113.9 | 10.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,410.0 | 830.0 | 10.13× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 700.0 | 10.14× faster |
| 2D vector distance | pre-existing rows | 1,038.3 | 102.2 | 10.16× faster |
| tan | 1,024 elements | 4,616.7 | 448.8 | 10.29× faster |
| fabs | 1,024 elements | 2,249.5 | 218.0 | 10.32× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,250.0 | 700.0 | 10.36× faster |
| cos | 1,024 elements | 4,421.0 | 426.6 | 10.36× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 480.0 | 10.48× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,350.0 | 600.0 | 10.58× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,516.0 | 237.0 | 10.62× faster |
| mean | 3 elements | 1,677.0 | 157.5 | 10.65× faster |
| Output reuse: var | 8 × 3, float64 | 5,290.0 | 490.0 | 10.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,165.0 | 200.0 | 10.82× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,168.5 | 1,853.5 | 10.88× faster |
| Output reuse: std | 8 × 3, float64 | 5,570.0 | 500.0 | 11.14× faster |
| normalize | 3 elements | 1,156.0 | 103.0 | 11.22× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,155.1 | 1,080.0 | 11.25× faster |
| determinant | 3 × 3 | 1,483.4 | 129.1 | 11.49× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,046.0 | 1,649.0 | 11.55× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,245.0 | 280.0 | 11.59× faster |
| linalg.det | 3 × 3 | 1,498.7 | 129.0 | 11.62× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,012.0 | 173.0 | 11.63× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,710.5 | 146.0 | 11.72× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,945.0 | 250.0 | 11.78× faster |
| 3D vector normalization | pre-existing rows | 1,186.4 | 100.1 | 11.85× faster |
| linspace | 3 elements | 2,450.0 | 204.1 | 12.00× faster |
| unique: return counts | 8 elements | 5,005.1 | 410.0 | 12.21× faster |
| 2D vector normalization | pre-existing rows | 1,206.7 | 98.8 | 12.21× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 96,048.1 | 7,713.5 | 12.45× faster |
| nansum | 1,024 elements, finite/NaN | 4,425.5 | 353.5 | 12.52× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,320.2 | 2,160.0 | 13.11× faster |
| argwhere | 3 elements | 1,560.0 | 117.7 | 13.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,815.1 | 580.0 | 13.47× faster |
| random.randint | 3 elements | 3,020.5 | 223.0 | 13.54× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,405.2 | 2,230.0 | 13.63× faster |
| Arguments: unique equal nan | 8 elements | 5,315.0 | 385.0 | 13.81× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,155.0 | 590.0 | 13.82× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,405.0 | 390.0 | 13.86× faster |
| roll | 3 elements | 4,482.0 | 317.5 | 14.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,435.1 | 2,155.0 | 14.12× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,865.1 | 620.0 | 14.30× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,530.2 | 2,195.0 | 14.36× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,905.2 | 2,055.0 | 14.55× faster |
| Array protocol: contains | 3 int64 elements | 999.5 | 68.6 | 14.57× faster |
| tile | 3 elements | 2,019.0 | 136.0 | 14.85× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,475.2 | 1,950.0 | 15.12× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 58,952.0 | 3,881.0 | 15.19× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,705.0 | 375.0 | 15.21× faster |
| Arguments: unique options | 8 elements | 8,980.0 | 590.0 | 15.22× faster |
| Arguments: var correction | 8 × 3, float64 | 5,645.1 | 360.0 | 15.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,585.2 | 1,920.0 | 15.93× faster |
| nanmin | 3 elements, finite/NaN | 1,771.0 | 110.5 | 16.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 31,015.2 | 1,930.0 | 16.07× faster |
| Arguments: std correction | 8 × 3, float64 | 6,000.1 | 370.0 | 16.22× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,940.0 | 360.0 | 16.50× faster |
| nanmax | 3 elements, finite/NaN | 1,732.5 | 105.0 | 16.50× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,852.0 | 168.5 | 16.93× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,625.0 | 320.0 | 17.58× faster |
| unique | 1,024 elements | 9,066.5 | 515.1 | 17.60× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,240.0 | 875.0 | 18.56× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 28,055.1 | 1,450.1 | 19.35× faster |
| sum method: out | 512 × 4 × 3, float64 | 28,275.1 | 1,450.0 | 19.50× faster |
| unique | 3 elements | 4,800.0 | 238.9 | 20.09× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 30,305.2 | 1,490.1 | 20.34× faster |
| sum function: out | 512 × 4 × 3, float64 | 30,295.1 | 1,420.0 | 21.33× faster |
| nansum | 3 elements, finite/NaN | 2,395.0 | 107.0 | 22.38× faster |
| isclose | 3 elements | 8,573.0 | 287.5 | 29.82× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,425.0 | 680.0 | 30.04× faster |
| unique: axis=0, return counts | 512 × 2 | 133,260.8 | 4,310.0 | 30.92× faster |
| unique: axis=0, return index | 8 × 2 | 15,920.1 | 510.0 | 31.22× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,880.1 | 700.0 | 31.26× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,380.8 | 4,590.0 | 31.89× faster |
| std | 3 elements | 5,140.0 | 154.0 | 33.38× faster |
| unique: axis=0, return counts | 8 × 2 | 18,055.1 | 530.0 | 34.07× faster |
| unique: axis=0, return index | 512 × 2 | 138,585.8 | 3,880.0 | 35.72× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,175.1 | 5,060.0 | 37.19× faster |
| var | 3 elements | 5,247.0 | 114.0 | 46.03× faster |
| allclose | 3 elements | 9,793.5 | 148.0 | 66.17× faster |
| 3D vector cross product | pre-existing rows | 10,946.0 | 94.9 | 115.34× faster |
| cross | 3 elements | 11,561.9 | 95.5 | 121.07× faster |
| Array protocol: repr | 3 int64 elements | 13,244.1 | 109.0 | 121.51× faster |
| coplanar | 4 points | 14,101.0 | 51.0 | 276.49× faster |
| coplanar | 1,024 points | 706,714.4 | 979.5 | 721.51× faster |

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
