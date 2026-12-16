# nvarray full benchmark (aarch64, linux)

**2026-12-16 14:10 MST** · **4002 benchmark measurements** · **2001 NumPy comparisons**

nvarray faster than NumPy: **1996/2001**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.31× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.6 | 56.2 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 72.0 | 74.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 72.0 | 74.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 72.5 | 75.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 73.0 | 75.5 | 1.03× slower |
| Array method: tolist | 3 elements | 128.0 | 124.5 | 1.03× faster |
| Array protocol: len | 1,024 int64 elements | 55.7 | 53.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,646.5 | 85,134.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 212.0 | 202.9 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,365.0 | 15,458.5 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 487.7 | 451.5 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,685.0 | 73,095.5 | 1.09× faster |
| Array method: tobytes | 3 elements | 101.1 | 91.4 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,689.0 | 65,654.5 | 1.11× faster |
| Array method: reshape | 1,024 elements | 167.4 | 149.9 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,484.5 | 52,176.5 | 1.14× faster |
| bitwise and | 1,024 elements | 495.7 | 434.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 277.2 | 240.4 | 1.15× faster |
| Array method: transpose | 1,024 elements | 187.5 | 160.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,281.4 | 1,093.3 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.0 | 117.5 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.5 | 197.0 | 1.19× faster |
| zeros | 1,024 elements | 211.0 | 176.0 | 1.20× faster |
| Array method: ravel | 1,024 elements | 113.6 | 94.4 | 1.20× faster |
| Array method: transpose | 3 elements | 193.5 | 160.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| empty | 1,024 elements | 142.2 | 111.2 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 640.0 | 1.30× faster |
| Array method: reshape | 3 elements | 176.8 | 136.3 | 1.30× faster |
| Array method: ravel | 3 elements | 117.6 | 90.6 | 1.30× faster |
| nvarray | 1,024 elements | 190.3 | 145.5 | 1.31× faster |
| nvarray | 3 elements | 134.9 | 102.0 | 1.32× faster |
| isscalar | 3 elements | 595.5 | 448.5 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,769.6 | 2,069.3 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,435.2 | 1,062.9 | 1.35× faster |
| empty | 3 elements | 124.3 | 91.1 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,730.0 | 9,840.0 | 1.40× faster |
| random.seed | seed value | 1,330.0 | 951.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,790.0 | 9,860.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,955.0 | 9,910.0 | 1.41× faster |
| zeros | 3 elements | 128.0 | 90.8 | 1.41× faster |
| Output reuse: radians | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| sqrt | 1,024 elements | 574.9 | 395.7 | 1.45× faster |
| integer greater equal | 1,024 elements, int64 | 398.6 | 271.6 | 1.47× faster |
| multiply | 1,024 elements | 451.6 | 301.4 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| iterable | 1,024 elements | 113.5 | 75.5 | 1.50× faster |
| iterable | 3 elements | 112.5 | 74.5 | 1.51× faster |
| integer subtract | 1,024 elements, int64 | 480.4 | 317.1 | 1.51× faster |
| sqrt out | 512 elements | 470.0 | 310.0 | 1.52× faster |
| float64 | scalar 3 | 124.0 | 81.5 | 1.52× faster |
| array | 3 elements | 217.0 | 142.1 | 1.53× faster |
| mod | 3 elements | 247.9 | 162.2 | 1.53× faster |
| remainder | 3 elements | 263.7 | 172.4 | 1.53× faster |
| less equal | 1,024 elements | 402.2 | 262.5 | 1.53× faster |
| float64 | scalar 1,024 | 126.0 | 82.0 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| integer less | 1,024 elements, int64 | 419.0 | 272.0 | 1.54× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| greater equal | 1,024 elements | 402.6 | 258.7 | 1.56× faster |
| deg2rad | 3 elements | 224.0 | 143.7 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,900.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| radians | 3 elements | 213.3 | 136.6 | 1.56× faster |
| equal | 1,024 elements | 402.4 | 257.5 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 407.0 | 260.2 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| integer operator.greater | 1,024 elements, int64 | 432.9 | 275.2 | 1.57× faster |
| floor divide | 1,024 elements | 5,077.4 | 3,225.9 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 950.0 | 600.0 | 1.58× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 600.0 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 412.8 | 260.6 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,150.0 | 3,880.0 | 1.59× faster |
| integer operator.less equal | 1,024 elements, int64 | 415.7 | 261.5 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,170.0 | 3,880.0 | 1.59× faster |
| random.rand | 1,024 elements | 4,052.0 | 2,543.5 | 1.59× faster |
| Array method: flatten | 1,024 elements | 325.7 | 204.3 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| arctan | 1,024 elements | 3,450.5 | 2,156.0 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 436.9 | 272.4 | 1.60× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 437.4 | 271.9 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| integer operator.less | 1,024 elements, int64 | 417.8 | 259.3 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 650.0 | 1.62× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,050.5 | 3,745.5 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 580.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Array method: flatten | 3 elements | 175.3 | 108.1 | 1.62× faster |
| greater | 1,024 elements | 439.5 | 270.9 | 1.62× faster |
| integer operator.equal | 1,024 elements, int64 | 423.1 | 260.4 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| floor divide | 3 elements | 264.7 | 162.0 | 1.63× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| operator.xor | 1,024 elements | 481.7 | 294.3 | 1.64× faster |
| less | 1,024 elements | 422.4 | 257.9 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 700.0 | 1.64× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.5 | 302.1 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,225.0 | 3,160.0 | 1.65× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| Array method: copy | 1,024 elements | 323.0 | 193.9 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 360.0 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 483.4 | 288.2 | 1.68× faster |
| isnan | 1,024 elements | 364.0 | 217.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 505.0 | 300.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 457.5 | 271.3 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 645.2 | 380.2 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| isinf | 1,024 elements | 369.0 | 217.0 | 1.70× faster |
| subtract | 1,024 elements | 431.6 | 253.2 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 870.0 | 510.0 | 1.71× faster |
| Array protocol: unpickle | 3 int64 elements | 2,633.0 | 1,543.2 | 1.71× faster |
| not equal | 1,024 elements | 446.6 | 261.7 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 637.9 | 373.6 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,228.2 | 2,472.9 | 1.71× faster |
| Array method: all | 1,024 elements | 827.6 | 482.9 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,300.0 | 1.72× faster |
| random.uniform | 1,024 elements | 4,699.5 | 2,732.5 | 1.72× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 715.0 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| bitwise xor | 1,024 elements | 495.5 | 287.6 | 1.72× faster |
| arcsinh | 1,024 elements | 6,977.5 | 4,048.5 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 1,785.0 | 1,030.0 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 265.0 | 1.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 420.0 | 1.74× faster |
| fabs | 3 elements | 230.5 | 132.5 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| integer maximum | 1,024 elements, int64 | 425.1 | 243.3 | 1.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,110.0 | 1.75× faster |
| Array method: copy | 3 elements | 179.8 | 102.8 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 730.0 | 1.75× faster |
| bitwise or | 1,024 elements | 507.3 | 289.1 | 1.75× faster |
| logical and | 1,024 elements | 749.4 | 426.9 | 1.76× faster |
| integer add | 3 elements, int64 | 252.6 | 143.8 | 1.76× faster |
| logical or | 1,024 elements | 746.2 | 424.3 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 425.5 | 239.9 | 1.77× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.2 | 258.9 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| divide | 1,024 elements | 454.3 | 253.6 | 1.79× faster |
| trunc | 3 elements | 242.0 | 135.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| true divide | 1,024 elements | 486.7 | 269.7 | 1.80× faster |
| true divide | 3 elements | 249.1 | 138.0 | 1.81× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,390.0 | 1.81× faster |
| sqrt out | 8 elements | 280.0 | 155.0 | 1.81× faster |
| ndim | 1,024 elements | 160.5 | 88.5 | 1.81× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 325.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| ndim | 3 elements | 160.0 | 88.0 | 1.82× faster |
| integer multiply | 3 elements, int64 | 254.7 | 139.8 | 1.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,200.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 900.0 | 1.83× faster |
| arctan2 | 3 elements | 257.1 | 139.9 | 1.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,150.0 | 5,500.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| trunc | 1,024 elements | 395.5 | 213.5 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,450.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,500.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 420.0 | 1.86× faster |
| sinh | 3 elements | 252.0 | 135.5 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 5,960.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 220.0 | 1.86× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| operator.divmod | 3 elements | 566.3 | 303.4 | 1.87× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| integer pow | 3 elements, int64 | 241.7 | 129.4 | 1.87× faster |
| degrees | 3 elements | 226.1 | 121.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| logical xor | 3 elements | 245.2 | 131.1 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| concatenate | 1,024 elements | 743.0 | 396.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 820.0 | 1.88× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,000.0 | 1.88× faster |
| rad2deg | 3 elements | 227.2 | 120.8 | 1.88× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 420.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| arcsinh | 3 elements | 253.5 | 134.5 | 1.88× faster |
| integer subtract | 3 elements, int64 | 248.6 | 131.9 | 1.88× faster |
| integer divmod | 3 elements, int64 | 548.1 | 290.7 | 1.89× faster |
| logical or | 3 elements | 257.2 | 136.4 | 1.89× faster |
| fmax | 1,024 elements | 454.5 | 241.0 | 1.89× faster |
| divide | 3 elements | 249.0 | 131.9 | 1.89× faster |
| maximum | 1,024 elements | 437.6 | 230.9 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| log1p | 3 elements | 248.0 | 130.5 | 1.90× faster |
| Array method: astype | 3 elements | 219.1 | 114.8 | 1.91× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 220.0 | 1.91× faster |
| Output reuse: sign | 512 × 3, float64 | 955.0 | 500.0 | 1.91× faster |
| empty like | 3 elements | 222.0 | 116.0 | 1.91× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 785.0 | 410.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: greater | 512 × 3, float64 | 595.0 | 310.0 | 1.92× faster |
| fromiter | 3 elements | 435.0 | 226.5 | 1.92× faster |
| fmin | 1,024 elements | 455.5 | 237.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,650.0 | 1.92× faster |
| Output reuse: exp | 512 × 3, float64 | 4,850.0 | 2,520.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| exp | 1,024 elements | 3,209.0 | 1,665.5 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 155.0 | 1.94× faster |
| left shift | 3 elements | 247.7 | 127.9 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| integer power | 3 elements, int64 | 239.9 | 123.7 | 1.94× faster |
| sin | 3 elements | 218.9 | 112.8 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| Array method: min | 1,024 elements | 458.4 | 236.0 | 1.94× faster |
| logical not | 1,024 elements | 677.0 | 348.2 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,750.0 | 900.0 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 630.0 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 240.0 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 395.0 | 201.5 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| negative | 1,024 elements | 367.4 | 186.8 | 1.97× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| Arguments: tobytes order | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| square | 1,024 elements | 387.5 | 196.5 | 1.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 360.0 | 1.97× faster |
| log1p | 1,024 elements | 5,001.5 | 2,535.5 | 1.97× faster |
| log10 | 3 elements | 244.0 | 123.5 | 1.98× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| unique: return counts | 512 elements | 7,705.0 | 3,890.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 3,890.0 | 1.98× faster |
| log | 3 elements | 236.0 | 118.5 | 1.99× faster |
| logical and | 3 elements | 257.4 | 129.2 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,275.0 | 1,140.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 215.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 315.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 560.0 | 280.0 | 2.00× faster |
| not equal | 3 elements | 246.3 | 123.0 | 2.00× faster |
| arcsin | 3 elements | 247.5 | 123.5 | 2.00× faster |
| integer floor divide | 3 elements, int64 | 240.8 | 119.8 | 2.01× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 730.0 | 2.01× faster |
| add | 1,024 elements | 445.1 | 220.6 | 2.02× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 260.0 | 2.02× faster |
| abs | 1,024 elements | 367.3 | 181.8 | 2.02× faster |
| Array method: astype | 1,024 elements | 458.2 | 226.7 | 2.02× faster |
| integer greater | 3 elements, int64 | 244.2 | 120.7 | 2.02× faster |
| bitwise or | 3 elements | 241.5 | 119.3 | 2.02× faster |
| expm1 | 3 elements | 243.0 | 120.0 | 2.02× faster |
| arctan | 3 elements | 243.0 | 120.0 | 2.02× faster |
| 3D vector component-wise division | pre-existing rows | 278.1 | 137.2 | 2.03× faster |
| Output reuse: log2 | 8 × 3, float64 | 365.0 | 180.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| less | 3 elements | 249.0 | 122.6 | 2.03× faster |
| integer negative | 1,024 elements, int64 | 399.0 | 196.4 | 2.03× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 489.5 | 240.8 | 2.03× faster |
| integer maximum | 3 elements, int64 | 250.6 | 123.0 | 2.04× faster |
| copy | 1,024 elements | 465.5 | 228.0 | 2.04× faster |
| integer equal | 3 elements, int64 | 243.6 | 119.1 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| bitwise and | 3 elements | 242.9 | 118.4 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: exp | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| minimum | 1,024 elements | 455.5 | 221.9 | 2.05× faster |
| integer minimum | 3 elements, int64 | 240.8 | 117.3 | 2.05× faster |
| bitwise xor | 3 elements | 242.1 | 117.9 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 249.7 | 121.4 | 2.06× faster |
| Array method: max | 1,024 elements | 483.8 | 235.1 | 2.06× faster |
| right shift | 3 elements | 252.5 | 122.7 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| expm1 | 1,024 elements | 3,924.0 | 1,905.5 | 2.06× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| fmin.different | 1,024 elements | 424.5 | 205.5 | 2.07× faster |
| bitwise not | 3 elements | 215.2 | 104.1 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| isscalar | 1,024 elements | 529.0 | 255.5 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,615.0 | 780.0 | 2.07× faster |
| Output reuse: abs | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| log2 | 3 elements | 242.5 | 117.0 | 2.07× faster |
| integer operator.add | 3 elements, int64 | 272.6 | 131.4 | 2.07× faster |
| tan | 3 elements | 219.1 | 105.6 | 2.07× faster |
| equal | 3 elements | 246.2 | 118.6 | 2.08× faster |
| rint | 1,024 elements | 375.0 | 180.5 | 2.08× faster |
| floor | 1,024 elements | 389.1 | 187.1 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| right shift | 1,024 elements | 540.5 | 259.4 | 2.08× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,230.0 | 1,070.0 | 2.08× faster |
| size | 1,024 elements | 197.0 | 94.5 | 2.08× faster |
| integer less equal | 3 elements, int64 | 241.5 | 115.8 | 2.09× faster |
| size | 3 elements | 196.5 | 94.0 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 4,840.0 | 2.10× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| concatenate | 3 elements | 423.5 | 202.0 | 2.10× faster |
| integer not equal | 3 elements, int64 | 243.5 | 116.1 | 2.10× faster |
| integer operator.negative | 1,024 elements, int64 | 409.8 | 195.3 | 2.10× faster |
| cos | 3 elements | 218.9 | 104.3 | 2.10× faster |
| integer operator.multiply | 3 elements, int64 | 270.6 | 128.9 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise xor | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| minimum | 3 elements | 257.6 | 122.6 | 2.10× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer negative | 3 elements, int64 | 217.1 | 103.1 | 2.11× faster |
| hypot | 3 elements | 261.3 | 123.9 | 2.11× faster |
| integer remainder | 3 elements, int64 | 255.0 | 120.8 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 4,119.1 | 1,951.2 | 2.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 450.0 | 2.11× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| integer mod | 3 elements, int64 | 244.1 | 115.6 | 2.11× faster |
| arccos | 3 elements | 230.6 | 109.0 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,550.5 | 6,400.0 | 2.12× faster |
| integer less | 3 elements, int64 | 245.0 | 115.7 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| greater equal | 3 elements | 252.0 | 119.0 | 2.12× faster |
| less equal | 3 elements | 247.7 | 116.9 | 2.12× faster |
| exp | 3 elements | 247.0 | 116.5 | 2.12× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 9,900.0 | 2.12× faster |
| signbit | 1,024 elements | 338.0 | 159.0 | 2.13× faster |
| maximum | 3 elements | 256.9 | 120.8 | 2.13× faster |
| ceil | 1,024 elements | 379.8 | 178.2 | 2.13× faster |
| left shift | 1,024 elements | 531.9 | 249.2 | 2.13× faster |
| operator.right shift | 1,024 elements | 566.4 | 264.8 | 2.14× faster |
| 2D vector component-wise division | pre-existing rows | 276.7 | 129.3 | 2.14× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 500.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 259.3 | 121.0 | 2.14× faster |
| integer abs | 3 elements, int64 | 217.0 | 101.2 | 2.14× faster |
| invert | 3 elements | 213.3 | 99.4 | 2.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,250.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| integer operator.subtract | 3 elements, int64 | 281.7 | 130.4 | 2.16× faster |
| absolute | 1,024 elements | 385.7 | 178.5 | 2.16× faster |
| sign | 1,024 elements | 739.2 | 342.0 | 2.16× faster |
| squeeze | 1 × 16 × 64 | 237.0 | 109.5 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| frombuffer.writable | 1,024 elements | 182.0 | 84.0 | 2.17× faster |
| isfinite | 1,024 elements | 358.5 | 165.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 5,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| frombuffer.writable | 3 elements | 184.5 | 84.5 | 2.18× faster |
| integer add | 1,024 elements, int64 | 478.4 | 218.5 | 2.19× faster |
| operator.floordiv | 3 elements | 277.9 | 126.8 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,850.0 | 1,300.0 | 2.19× faster |
| bitwise invert | 3 elements | 216.6 | 98.8 | 2.19× faster |
| isinf | 3 elements | 239.5 | 109.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| isfinite | 3 elements | 252.5 | 114.5 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,800.0 | 2,630.0 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,780.0 | 2.21× faster |
| column stack | 1,024 elements | 1,728.0 | 782.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 24,909.0 | 11,265.0 | 2.21× faster |
| empty like | 1,024 elements | 251.0 | 113.5 | 2.21× faster |
| integer operator.equal | 3 elements, int64 | 269.4 | 121.8 | 2.21× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 185.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 450.0 | 2.22× faster |
| signbit | 3 elements | 240.0 | 108.0 | 2.22× faster |
| Output reuse: sinh | 8 × 3, float64 | 445.0 | 200.0 | 2.23× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,350.0 | 5,100.0 | 2.23× faster |
| atleast 1d | 3 elements | 217.0 | 97.5 | 2.23× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 310.0 | 2.23× faster |
| copy | 3 elements | 311.0 | 139.5 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| arcsin | 1,024 elements | 4,067.0 | 1,823.0 | 2.23× faster |
| isnan | 3 elements | 244.5 | 109.5 | 2.23× faster |
| rint | 3 elements | 233.5 | 104.5 | 2.23× faster |
| integer absolute | 3 elements, int64 | 225.2 | 100.7 | 2.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 460.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| copysign | 1,024 elements | 712.5 | 316.5 | 2.25× faster |
| operator.xor | 3 elements | 268.6 | 119.2 | 2.25× faster |
| square | 3 elements | 243.5 | 108.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,700.0 | 2.26× faster |
| integer positive | 3 elements, int64 | 219.3 | 97.0 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.3 | 119.1 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 275.8 | 121.5 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 279.2 | 122.9 | 2.27× faster |
| logical not | 3 elements | 218.0 | 95.8 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 266.3 | 116.9 | 2.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.1 | 97.9 | 2.28× faster |
| operator.left shift | 1,024 elements | 560.9 | 246.0 | 2.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 570.0 | 2.28× faster |
| integer operator.greater | 3 elements, int64 | 264.9 | 116.1 | 2.28× faster |
| operator.right shift | 3 elements | 274.9 | 120.4 | 2.28× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,275.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| sign | 3 elements | 230.3 | 100.0 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| Array method: max | 3 elements | 356.1 | 154.2 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 269.5 | 116.4 | 2.32× faster |
| bitwise not | 1,024 elements | 432.5 | 186.8 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 454.3 | 196.2 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 277.2 | 119.7 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,250.0 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 463.1 | 199.2 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 219.1 | 94.1 | 2.33× faster |
| vstack | 1,024 elements | 1,696.0 | 728.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| arange | 3 elements | 270.3 | 115.6 | 2.34× faster |
| negative | 3 elements | 217.0 | 92.8 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,710.1 | 2.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 280.8 | 120.0 | 2.34× faster |
| copysign | 3 elements | 257.5 | 110.0 | 2.34× faster |
| power | 1,024 elements | 6,811.6 | 2,909.4 | 2.34× faster |
| pow | 3 elements | 271.9 | 116.1 | 2.34× faster |
| integer positive | 1,024 elements, int64 | 462.6 | 197.3 | 2.34× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,720.0 | 1,160.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 219.6 | 93.5 | 2.35× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,510.0 | 2.35× faster |
| absolute | 3 elements | 219.7 | 93.4 | 2.35× faster |
| operator.divmod | 1,024 elements | 1,912.8 | 813.1 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,200.0 | 2.36× faster |
| Output reuse: hypot | 8 × 3, float64 | 495.0 | 210.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,250.0 | 2.36× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| positive | 3 elements | 227.3 | 96.2 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| atleast 1d | 1,024 elements | 230.5 | 97.5 | 2.36× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,655.0 | 700.0 | 2.36× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| operator.left shift | 3 elements | 284.4 | 120.0 | 2.37× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 5,900.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,000.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,050.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,050.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,775.0 | 2,845.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,400.0 | 2.39× faster |
| sqrt | 3 elements | 222.8 | 93.2 | 2.39× faster |
| atleast 2d | 3 elements | 398.0 | 166.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| divmod | 1,024 elements | 5,189.8 | 2,161.5 | 2.40× faster |
| power | 3 elements | 257.4 | 107.1 | 2.40× faster |
| atleast 2d | 1,024 elements | 403.5 | 167.5 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 237.3 | 98.4 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 235.3 | 97.4 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,625.0 | 670.0 | 2.43× faster |
| result type | 3 elements | 173.5 | 71.4 | 2.43× faster |
| operator.floordiv | 1,024 elements | 1,216.8 | 500.5 | 2.43× faster |
| result type | 1,024 elements | 173.6 | 71.4 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| abs | 3 elements | 229.3 | 94.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,750.0 | 2.44× faster |
| greater | 3 elements | 300.9 | 123.2 | 2.44× faster |
| fmax | 3 elements | 267.5 | 109.5 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,087.5 | 853.5 | 2.45× faster |
| integer operator.absolute | 3 elements, int64 | 233.6 | 95.5 | 2.45× faster |
| searchsorted | 1,024 elements | 9,189.5 | 3,755.5 | 2.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,495.0 | 3,060.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 456.8 | 185.9 | 2.46× faster |
| ceil | 3 elements | 225.9 | 91.9 | 2.46× faster |
| pow | 1,024 elements | 7,162.1 | 2,913.5 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 247.8 | 100.7 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 2,650.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,300.0 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 454.0 | 183.9 | 2.47× faster |
| fmin | 3 elements | 268.0 | 108.5 | 2.47× faster |
| bool | scalar 3 | 180.5 | 73.0 | 2.47× faster |
| arccos | 1,024 elements | 4,501.5 | 1,819.3 | 2.47× faster |
| floor | 3 elements | 228.5 | 92.3 | 2.48× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,700.0 | 2.48× faster |
| vstack | 3 elements | 1,308.5 | 526.0 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 470.0 | 2.49× faster |
| integer divmod | 1,024 elements, int64 | 1,912.0 | 767.8 | 2.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,217.7 | 488.9 | 2.49× faster |
| Array method: min | 3 elements | 363.7 | 145.7 | 2.50× faster |
| bitwise invert | 1,024 elements | 445.6 | 178.3 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 475.0 | 190.0 | 2.50× faster |
| reshape | 1,024 elements | 511.5 | 204.5 | 2.50× faster |
| multiply | 3 elements | 243.4 | 97.3 | 2.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,500.0 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 330.0 | 2.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.0 | 330.0 | 2.52× faster |
| Arguments: unique equal nan | 512 elements | 6,995.0 | 2,780.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,350.5 | 4,900.0 | 2.52× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 2,205.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| shape | 1,024 elements | 182.0 | 72.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,900.0 | 4,700.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,650.0 | 4,200.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| Array method: prod | 3 elements | 446.0 | 175.0 | 2.55× faster |
| bool | scalar 1,024 | 187.5 | 73.5 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,850.0 | 4,250.0 | 2.55× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 2,180.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| invert | 1,024 elements | 460.3 | 179.9 | 2.56× faster |
| Output reuse: subtract | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| shape | 3 elements | 183.0 | 71.5 | 2.56× faster |
| round.decimals | 1,024 elements | 2,165.0 | 845.5 | 2.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,100.0 | 2.56× faster |
| column stack | 3 elements | 1,268.0 | 495.0 | 2.56× faster |
| around.decimals | 1,024 elements | 2,128.0 | 830.5 | 2.56× faster |
| divmod | 3 elements | 540.4 | 210.9 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 454.0 | 176.5 | 2.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,055.0 | 410.0 | 2.57× faster |
| unravel index | 3 elements | 502.5 | 195.0 | 2.58× faster |
| add | 3 elements | 260.9 | 101.1 | 2.58× faster |
| 2D vector negation | pre-existing rows | 246.0 | 95.3 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 3D vector unary plus | pre-existing rows | 246.9 | 95.4 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| log2 | 1,024 elements | 3,647.5 | 1,408.5 | 2.59× faster |
| bincount | 3 elements | 243.5 | 94.0 | 2.59× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,850.0 | 1,100.0 | 2.59× faster |
| diag | 32 elements | 1,009.0 | 389.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 3,700.0 | 2.59× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,520.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 4,155.0 | 1,590.0 | 2.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,255.0 | 480.0 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 830.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 6,160.0 | 2,350.0 | 2.62× faster |
| array equiv | 1,024 elements | 1,263.5 | 481.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 480.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 690.0 | 2.64× faster |
| subtract | 3 elements | 242.8 | 92.0 | 2.64× faster |
| unravel index | 1,024 elements | 1,791.0 | 678.5 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,250.0 | 2.64× faster |
| 3D vector negation | pre-existing rows | 243.5 | 92.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 4,150.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 850.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 300.0 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 850.0 | 2.68× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 295.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,950.0 | 6,700.0 | 2.68× faster |
| 2D vector unary plus | pre-existing rows | 255.1 | 95.1 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,900.0 | 4,800.0 | 2.69× faster |
| nonzero | 3 elements | 433.0 | 161.0 | 2.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 680.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: less equal | 8 × 3, float64 | 445.0 | 165.0 | 2.70× faster |
| 3D vector addition | pre-existing rows | 268.9 | 99.7 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 4,300.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,350.0 | 500.0 | 2.70× faster |
| logical xor | 1,024 elements | 852.3 | 315.3 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 4,400.0 | 2.70× faster |
| array equal | 1,024 elements | 1,074.0 | 397.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,200.0 | 2.71× faster |
| ones | 1,024 elements | 819.2 | 302.1 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,420.0 | 890.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,250.0 | 2.72× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,185.0 | 2,640.0 | 2.72× faster |
| arctan2 | 1,024 elements | 8,371.5 | 3,073.6 | 2.72× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 290.0 | 2.72× faster |
| sin out | 512 elements | 2,235.0 | 820.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,600.0 | 2.74× faster |
| full | 1,024 elements | 742.0 | 270.5 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 4,300.0 | 2.74× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.0 | 1,720.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 4,700.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,745.0 | 3,550.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 160.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,950.0 | 4,700.0 | 2.76× faster |
| Array method: any | 3 elements | 734.5 | 266.5 | 2.76× faster |
| sinh | 1,024 elements | 6,614.5 | 2,397.0 | 2.76× faster |
| outer | 1,024 elements | 6,376.5 | 2,309.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| reshape | 3 elements | 521.0 | 188.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| around.decimals | 3 elements | 1,579.5 | 566.5 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 950.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| diag | 3 elements | 782.5 | 280.5 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| frombuffer | 3 elements | 220.5 | 79.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 750.0 | 2.80× faster |
| round.decimals | 3 elements | 1,612.5 | 575.5 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 290.0 | 103.5 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 1,300.0 | 2.81× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,180.0 | 420.0 | 2.81× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,180.0 | 420.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| frombuffer | 1,024 elements | 221.0 | 78.5 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,790.0 | 990.0 | 2.82× faster |
| count nonzero | 3 elements | 236.0 | 83.5 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 398.0 | 140.4 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,650.0 | 4,100.5 | 2.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,500.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,950.0 | 4,200.0 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| Arguments: interp period | 512 elements | 9,580.0 | 3,360.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,343.6 | 470.2 | 2.86× faster |
| 2D vector addition | pre-existing rows | 268.4 | 93.9 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 4,300.0 | 2.86× faster |
| transpose | 16 × 64 | 310.5 | 108.5 | 2.86× faster |
| full like | 1,024 elements | 851.5 | 297.5 | 2.86× faster |
| transpose | 1 × 3 | 309.5 | 108.0 | 2.87× faster |
| Output reuse: std | 512 × 3, float64 | 14,765.0 | 5,150.0 | 2.87× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,190.0 | 415.0 | 2.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 820.0 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,350.0 | 2.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,650.0 | 4,400.0 | 2.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 269.7 | 93.7 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,600.0 | 900.0 | 2.89× faster |
| stack | 1,024 elements | 1,808.4 | 625.1 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: positive | 512 × 3, float64 | 870.0 | 300.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 4,150.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: stack | 8 × 3, float64 | 1,750.0 | 600.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,787.0 | 611.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,200.0 | 2.92× faster |
| normalize | 1,024 elements | 1,869.5 | 639.2 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,786.5 | 610.0 | 2.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.7 | 95.5 | 2.93× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,115.0 | 720.0 | 2.94× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,450.0 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| intp | scalar 1,024 | 212.0 | 72.0 | 2.94× faster |
| int64 | scalar 1,024 | 215.0 | 73.0 | 2.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 3,800.0 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,490.0 | 505.0 | 2.95× faster |
| log | 1,024 elements | 4,192.0 | 1,418.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| int64 | scalar 3 | 215.5 | 72.5 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 2,000.0 | 2.97× faster |
| arange | 1,024 elements | 622.9 | 207.7 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| fmin.different | 3 elements | 237.5 | 79.0 | 3.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 4,250.0 | 3.01× faster |
| intp | scalar 3 | 217.0 | 72.0 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,000.0 | 5,300.0 | 3.02× faster |
| diagonal | 1 × 3 | 531.0 | 175.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| diagonal | 32 × 32 | 533.0 | 175.0 | 3.05× faster |
| all | 1,024 elements | 1,361.0 | 446.3 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,050.0 | 2,300.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Array method: sum | 1,024 elements | 544.7 | 176.9 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,125.0 | 690.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,500.0 | 3.08× faster |
| integer power | 1,024 elements, int64 | 1,557.2 | 505.1 | 3.08× faster |
| random.randint | 1,024 elements | 8,735.0 | 2,827.5 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,230.0 | 720.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 3D vector subtraction | pre-existing rows | 285.3 | 91.7 | 3.11× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| cumprod | 1,024 elements | 4,368.8 | 1,400.3 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| positive | 1,024 elements | 608.3 | 194.5 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,815.0 | 4,725.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,350.0 | 5,200.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,800.0 | 3.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,700.0 | 4,975.0 | 3.16× faster |
| fliplr | 1,024 elements | 279.5 | 88.5 | 3.16× faster |
| stack | 3 elements | 1,310.0 | 414.3 | 3.16× faster |
| take | 1,024 elements | 1,362.0 | 430.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,850.0 | 5,000.0 | 3.17× faster |
| flip | 1,024 elements | 352.5 | 111.0 | 3.18× faster |
| count nonzero | 1,024 elements | 538.5 | 169.5 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 600.0 | 3.18× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 1,300.0 | 3.19× faster |
| integer pow | 1,024 elements, int64 | 1,558.5 | 488.1 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| ix  | 1,024 elements | 1,704.2 | 531.7 | 3.21× faster |
| isneginf | 1,024 elements | 1,100.0 | 342.5 | 3.21× faster |
| integer operator.power | 1,024 elements, int64 | 1,577.3 | 491.1 | 3.21× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 165.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 660.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 635.0 | 3.24× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 495.1 | 152.6 | 3.24× faster |
| array equal | 3 elements | 848.0 | 261.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| Arguments: index range | 8 × 3, float64 | 1,530.0 | 470.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,659.0 | 5,424.1 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,600.0 | 3.26× faster |
| argmax | 1,024 elements | 1,043.5 | 320.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 380.0 | 3.26× faster |
| trace | 32 × 32 | 834.5 | 255.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 550.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| Output reuse: right shift | 8 × 3, int64 | 540.0 | 165.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 3,410.0 | 1,040.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,050.0 | 2,150.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| ix  | 3 elements | 1,646.1 | 500.3 | 3.29× faster |
| fliplr | 3 elements | 283.5 | 86.0 | 3.30× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.7 | 154.9 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D vector subtraction | pre-existing rows | 292.4 | 88.5 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.2 | 161.6 | 3.31× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 290.0 | 3.31× faster |
| sort | 3 elements, non-monotonic | 569.0 | 171.5 | 3.32× faster |
| Arguments: std correction | 512 × 3, float64 | 15,620.0 | 4,690.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| Array protocol: iter | 3 int64 elements | 514.1 | 154.1 | 3.34× faster |
| trace | 1 × 3 | 801.0 | 239.5 | 3.34× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 522.3 | 155.9 | 3.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,075.0 | 2,110.0 | 3.35× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 360.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,010.0 | 300.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 640.0 | 3.38× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,080.0 | 320.0 | 3.38× faster |
| matmul | 3 elements | 476.0 | 141.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 2,060.0 | 3.38× faster |
| Array method: prod | 1,024 elements | 1,678.5 | 496.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as left operand | 532.8 | 156.9 | 3.40× faster |
| 2D vector addition | indexed row, tuple as right operand | 532.2 | 156.7 | 3.40× faster |
| integer mod | 1,024 elements, int64 | 1,630.1 | 479.9 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.5 | 156.5 | 3.40× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,650.0 | 3.41× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 320.0 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,975.0 | 2,340.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| squeeze | 1 × 3 | 238.5 | 69.5 | 3.43× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,666.8 | 485.4 | 3.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,065.0 | 310.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Array method: sum | 3 elements | 379.3 | 109.4 | 3.47× faster |
| Output reuse: mean | 512 × 3, float64 | 5,930.0 | 1,710.0 | 3.47× faster |
| array equiv | 3 elements | 1,185.0 | 341.5 | 3.47× faster |
| integer true divide | 3 elements, int64 | 519.1 | 149.5 | 3.47× faster |
| fromiter | 1,024 elements | 13,599.5 | 3,916.5 | 3.47× faster |
| Array method: any | 1,024 elements | 885.5 | 255.0 | 3.47× faster |
| integer remainder | 1,024 elements, int64 | 1,702.1 | 490.0 | 3.47× faster |
| 3D vector addition | indexed row, tuple as left operand | 550.7 | 158.4 | 3.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 529.1 | 151.0 | 3.50× faster |
| flip | 3 elements | 389.5 | 111.0 | 3.51× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 600.0 | 3.52× faster |
| mod | 1,024 elements | 4,872.9 | 1,384.7 | 3.52× faster |
| frombuffer.offset | 3 elements | 416.0 | 118.0 | 3.53× faster |
| log10 | 1,024 elements | 5,268.5 | 1,493.0 | 3.53× faster |
| frombuffer.offset | 1,024 elements | 415.5 | 117.5 | 3.54× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 543.9 | 153.6 | 3.54× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 240.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 534.9 | 149.9 | 3.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,330.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| broadcast arrays | 3 elements | 903.5 | 252.0 | 3.59× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 547.2 | 152.3 | 3.59× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,780.0 | 1,330.0 | 3.59× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 1,390.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 546.2 | 151.6 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| integer operator.matmul | 3 elements, int64 | 453.4 | 125.5 | 3.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 532.9 | 146.9 | 3.63× faster |
| integer divide | 3 elements, int64 | 519.2 | 143.1 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 556.9 | 153.2 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| integer operator.true divide | 3 elements, int64 | 533.8 | 146.6 | 3.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| flatnonzero | 3 elements | 804.5 | 220.0 | 3.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 470.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 559.3 | 152.3 | 3.67× faster |
| moveaxis | 1 × 3 | 2,020.0 | 550.0 | 3.67× faster |
| eye | 2 × 2 | 926.0 | 252.0 | 3.67× faster |
| moveaxis | 16 × 64 | 2,019.5 | 549.5 | 3.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 600.0 | 3.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,200.0 | 3.71× faster |
| ones like | 1,024 elements | 1,102.0 | 297.0 | 3.71× faster |
| meshgrid | two 32-element vectors | 7,857.0 | 2,110.0 | 3.72× faster |
| random.rand | 3 elements | 499.0 | 134.0 | 3.72× faster |
| remainder | 1,024 elements | 5,128.6 | 1,375.7 | 3.73× faster |
| vecdot | 3 elements | 413.0 | 110.5 | 3.74× faster |
| 2D vector addition | existing row, tuple as right operand | 435.5 | 116.4 | 3.74× faster |
| linspace: retstep=True | 512 samples | 3,220.0 | 860.0 | 3.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,210.0 | 590.0 | 3.75× faster |
| linspace: dtype=int64 | 512 samples | 4,160.0 | 1,110.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| broadcast shapes | 1,024 elements | 885.0 | 236.0 | 3.75× faster |
| where | 1,024 elements | 1,056.9 | 281.1 | 3.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.8 | 113.0 | 3.77× faster |
| linspace: dtype=bool | 512 samples | 3,775.0 | 1,000.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.7 | 115.8 | 3.78× faster |
| squared distance | 1,024 elements | 1,338.4 | 353.8 | 3.78× faster |
| broadcast arrays | 1,024 elements | 934.0 | 246.5 | 3.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,550.0 | 1,200.0 | 3.79× faster |
| diff | 1,024 elements | 1,753.0 | 461.5 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| linalg.norm | 1,024 elements | 1,187.7 | 312.4 | 3.80× faster |
| 2D vector addition | existing row, tuple as left operand | 451.6 | 118.7 | 3.80× faster |
| identity | 32 × 32 | 1,460.0 | 383.5 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 427.2 | 112.1 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 440.0 | 3.84× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,730.0 | 450.0 | 3.84× faster |
| ravel multi index | 3 elements | 615.5 | 160.0 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| matmul | 1,024 elements | 887.0 | 229.6 | 3.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 453.2 | 117.3 | 3.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,235.8 | 319.7 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.0 | 160.0 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,365.0 | 1,900.0 | 3.88× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,435.0 | 370.0 | 3.88× faster |
| radians | 1,024 elements | 1,181.2 | 303.9 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: var | 512 × 3, float64 | 14,505.0 | 3,710.0 | 3.91× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.3 | 114.4 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 370.0 | 3.92× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,540.0 | 2,430.0 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,990.0 | 1,015.0 | 3.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 451.0 | 114.7 | 3.93× faster |
| deg2rad | 1,024 elements | 1,206.3 | 306.6 | 3.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.4 | 119.3 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 453.3 | 113.7 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 370.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 420.0 | 4.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,565.0 | 890.0 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 451.7 | 112.6 | 4.01× faster |
| Array method: all | 3 elements | 605.4 | 150.6 | 4.02× faster |
| degrees | 1,024 elements | 1,246.3 | 310.0 | 4.02× faster |
| hstack | 1,024 elements | 1,427.5 | 354.7 | 4.02× faster |
| 3D vector addition | existing row, tuple as left operand | 469.4 | 116.6 | 4.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 600.0 | 4.03× faster |
| diff | 3 elements | 1,500.5 | 372.0 | 4.03× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 456.5 | 113.1 | 4.04× faster |
| integer divide | 1,024 elements, int64 | 1,210.9 | 299.8 | 4.04× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,450.0 | 3,575.0 | 4.04× faster |
| integer true divide | 1,024 elements, int64 | 1,281.1 | 316.6 | 4.05× faster |
| where | 3 elements | 532.3 | 131.1 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,100.0 | 4.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| rollaxis | 16 × 64 | 505.0 | 123.5 | 4.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 860.0 | 210.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| rollaxis | 1 × 3 | 511.0 | 124.5 | 4.10× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,685.0 | 410.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 438.7 | 106.2 | 4.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,250.0 | 4.16× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,350.0 | 1,045.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| identity | 2 × 2 | 1,186.5 | 284.5 | 4.17× faster |
| repeat | 1,024 elements | 1,877.0 | 450.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,245.0 | 1,010.0 | 4.20× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,310.0 | 1,260.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| isposinf | 1,024 elements | 1,443.0 | 342.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,435.0 | 6,970.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,010.0 | 4.22× faster |
| unique: return index | 512 elements | 8,560.0 | 2,025.0 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,700.0 | 3,000.0 | 4.23× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,310.0 | 1,250.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 670.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 550.0 | 4.27× faster |
| 3D vector addition | existing row, tuple as right operand | 475.8 | 111.3 | 4.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,440.0 | 570.0 | 4.28× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,538.0 | 5,025.7 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,150.0 | 500.0 | 4.30× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,360.0 | 3,330.0 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,900.0 | 6,210.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| take | 3 elements | 687.5 | 158.5 | 4.34× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,892.5 | 2,970.5 | 4.34× faster |
| broadcast shapes | 3 elements | 1,070.0 | 246.5 | 4.34× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 410.0 | 4.34× faster |
| rad2deg | 1,024 elements | 1,261.1 | 290.3 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 22,621.0 | 5,161.8 | 4.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,429.0 | 1,006.0 | 4.40× faster |
| expand dims | 1,024 elements | 1,180.5 | 268.0 | 4.40× faster |
| ptp | 1,024 elements | 1,558.5 | 353.5 | 4.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 290.0 | 4.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,650.0 | 600.0 | 4.42× faster |
| expand dims | 3 elements | 1,182.5 | 266.5 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,970.0 | 1,120.0 | 4.44× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 960.0 | 4.47× faster |
| linspace: endpoint=False | 512 samples | 2,995.0 | 670.0 | 4.47× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| clip | 1,024 elements | 1,621.8 | 361.4 | 4.49× faster |
| full | 3 elements | 500.5 | 111.5 | 4.49× faster |
| eye | 32 × 32 | 1,623.5 | 361.5 | 4.49× faster |
| Arguments: var correction | 512 × 3, float64 | 15,105.0 | 3,360.0 | 4.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,585.1 | 6,580.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| full like | 3 elements | 615.0 | 136.0 | 4.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,020.0 | 445.0 | 4.54× faster |
| around | 1,024 elements | 899.0 | 198.0 | 4.54× faster |
| indices | 32 × 32 | 2,362.5 | 519.5 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 175.0 | 4.57× faster |
| operator.matmul | 3 elements | 432.0 | 94.5 | 4.57× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,030.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 850.0 | 4.59× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 170.0 | 4.59× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| array split | 1,024 elements | 4,444.0 | 964.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 390.0 | 4.64× faster |
| broadcast to | 3 elements | 1,576.5 | 339.5 | 4.64× faster |
| vecdot | 1,024 elements | 854.0 | 183.5 | 4.65× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 522.0 | 112.0 | 4.66× faster |
| broadcast to | 1,024 elements | 1,620.5 | 347.5 | 4.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,350.0 | 500.0 | 4.70× faster |
| distance | 1,024 elements | 1,711.9 | 363.8 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| argwhere | 1,024 elements | 3,470.7 | 736.1 | 4.71× faster |
| interp | 1,024 elements | 3,271.5 | 692.5 | 4.72× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| Output reuse: take | 512 × 3, float64 | 2,155.0 | 450.0 | 4.79× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,700.1 | 980.0 | 4.80× faster |
| interp | 3 elements | 542.0 | 113.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,050.0 | 2,300.0 | 4.80× faster |
| round | 1,024 elements | 895.0 | 186.2 | 4.81× faster |
| prod | 1,024 elements | 2,278.0 | 472.5 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 480.0 | 4.83× faster |
| dot | 3 elements | 355.4 | 73.3 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| meshgrid | two 3-element vectors | 7,177.5 | 1,476.5 | 4.86× faster |
| 3D vector dot product | pre-existing rows | 373.7 | 76.7 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,610.0 | 330.0 | 4.88× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 210.0 | 4.90× faster |
| 2D vector cross product | pre-existing rows | 357.1 | 72.6 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 1,900.0 | 4.92× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,765.0 | 5,630.0 | 4.93× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 340.0 | 4.94× faster |
| repeat | 3 elements | 645.5 | 130.5 | 4.95× faster |
| inner | 1,024 elements | 895.0 | 180.5 | 4.96× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,540.0 | 309.5 | 4.98× faster |
| array split | 3 elements | 3,837.0 | 771.0 | 4.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| inner | 3 elements | 457.5 | 91.5 | 5.00× faster |
| hypot | 1,024 elements | 4,614.8 | 920.5 | 5.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 650.0 | 5.02× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,030.0 | 1,800.0 | 5.02× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,510.0 | 500.0 | 5.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,585.0 | 710.0 | 5.05× faster |
| dot | 1,024 elements | 792.4 | 156.7 | 5.06× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,875.0 | 370.0 | 5.07× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,590.0 | 510.0 | 5.08× faster |
| split | 1,024 elements | 5,054.0 | 985.0 | 5.13× faster |
| 2D vector dot product | pre-existing rows | 375.3 | 72.8 | 5.16× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 190.0 | 5.16× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| Array method: mean | 1,024 elements | 1,626.0 | 314.0 | 5.18× faster |
| interp.unordered | 3 elements | 599.0 | 115.5 | 5.19× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,870.0 | 360.0 | 5.19× faster |
| array | 1,024 elements | 18,477.0 | 3,552.4 | 5.20× faster |
| linalg.det | 32 × 32 | 6,245.3 | 1,191.9 | 5.24× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| amax | 1,024 elements | 1,028.7 | 196.1 | 5.25× faster |
| split | 3 elements | 4,433.0 | 845.0 | 5.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,950.0 | 940.0 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 295.0 | 5.29× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,705.0 | 510.0 | 5.30× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,750.0 | 5.31× faster |
| squared length | 1,024 elements | 861.0 | 161.3 | 5.34× faster |
| amin | 1,024 elements | 1,069.2 | 199.1 | 5.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,400.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 250.0 | 5.40× faster |
| 3D vector squared length | pre-existing rows | 400.6 | 73.8 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,350.0 | 800.0 | 5.44× faster |
| hstack | 3 elements | 954.7 | 174.6 | 5.47× faster |
| nonzero | 1,024 elements | 2,461.5 | 448.0 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,190.0 | 580.0 | 5.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,930.0 | 1,260.0 | 5.50× faster |
| flatnonzero | 1,024 elements | 2,790.0 | 506.0 | 5.51× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 230.0 | 5.52× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,310.0 | 1,840.0 | 5.60× faster |
| argmin | 1,024 elements | 1,044.0 | 186.0 | 5.61× faster |
| determinant | 32 × 32 | 6,657.8 | 1,183.9 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| squared length | 3 elements | 403.4 | 71.4 | 5.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,885.0 | 510.0 | 5.66× faster |
| Array method: mean | 3 elements | 1,450.0 | 256.0 | 5.66× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,895.0 | 510.0 | 5.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,140.0 | 200.0 | 5.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| Arguments: unique options | 512 elements | 17,095.0 | 2,990.0 | 5.72× faster |
| 2D vector squared length | pre-existing rows | 413.8 | 72.2 | 5.73× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,695.1 | 3,085.0 | 5.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 800.0 | 5.75× faster |
| ones | 3 elements | 539.3 | 93.6 | 5.76× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| ravel multi index | 1,024 elements | 3,701.5 | 631.5 | 5.86× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,995.0 | 340.0 | 5.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,120.0 | 190.0 | 5.89× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 880.0 | 5.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,600.0 | 5.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,855.0 | 480.0 | 5.95× faster |
| Array protocol: contains | 1,024 int64 elements | 1,237.3 | 207.7 | 5.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,605.0 | 1,780.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,000.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 450.0 | 6.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 150.0 | 6.00× faster |
| isclose | 1,024 elements | 10,504.0 | 1,746.5 | 6.01× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,260.0 | 1,200.0 | 6.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,590.0 | 1,750.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 450.0 | 6.11× faster |
| diagflat | 32 elements | 2,737.0 | 444.5 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| linspace | 1,024 elements | 3,130.2 | 506.5 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| unique: return index | 8 elements | 2,770.0 | 445.0 | 6.22× faster |
| bincount | 1,024 elements | 1,399.0 | 224.5 | 6.23× faster |
| Output reuse: amin | 512 × 3, float64 | 8,920.0 | 1,410.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 270.0 | 6.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,700.0 | 2,000.0 | 6.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| around | 3 elements | 737.5 | 116.0 | 6.36× faster |
| zeros like | 1,024 elements | 953.3 | 149.6 | 6.37× faster |
| argmax | 3 elements | 785.0 | 122.0 | 6.43× faster |
| sum | 1,024 elements | 1,104.5 | 171.5 | 6.44× faster |
| argmin | 3 elements | 773.5 | 120.0 | 6.45× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,270.0 | 1,120.0 | 6.49× faster |
| operator.matmul | 1,024 elements | 1,185.5 | 181.5 | 6.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 1,700.0 | 6.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,100.0 | 4,090.0 | 6.63× faster |
| random.uniform | 3 elements | 1,091.5 | 164.5 | 6.64× faster |
| ones like | 3 elements | 803.0 | 121.0 | 6.64× faster |
| linspace: dtype=float64 | 8 samples | 2,990.0 | 450.0 | 6.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| linspace: dtype=int64 | 8 samples | 3,470.0 | 520.0 | 6.67× faster |
| round | 3 elements | 673.5 | 100.0 | 6.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,550.0 | 1,100.0 | 6.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,685.0 | 4,030.0 | 6.87× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,275.0 | 2,360.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,755.0 | 1,120.0 | 6.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| tile | 1,024 elements | 2,222.5 | 317.0 | 7.01× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,340.0 | 190.0 | 7.05× faster |
| linspace: retstep=True | 8 samples | 2,765.0 | 390.0 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| allclose | 1,024 elements | 11,787.0 | 1,656.0 | 7.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,500.0 | 1,050.0 | 7.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 155.0 | 7.16× faster |
| linspace: dtype=bool | 8 samples | 3,225.0 | 450.0 | 7.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| argsort | 3 elements, non-monotonic | 911.5 | 126.5 | 7.21× faster |
| Arguments: interp period | 8 elements | 6,140.0 | 850.0 | 7.22× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,880.0 | 260.0 | 7.23× faster |
| linspace: endpoint=False | 8 samples | 2,540.0 | 350.0 | 7.26× faster |
| ptp | 3 elements | 1,421.0 | 194.0 | 7.32× faster |
| zeros like | 3 elements | 685.2 | 92.9 | 7.38× faster |
| searchsorted | 3 elements | 697.5 | 94.5 | 7.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,500.0 | 470.0 | 7.45× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 250.0 | 7.48× faster |
| outer | 3 elements | 1,131.0 | 151.0 | 7.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 1,600.0 | 7.53× faster |
| diagflat | 3 elements | 2,486.0 | 330.0 | 7.53× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,160.0 | 3,470.0 | 7.54× faster |
| isneginf | 3 elements | 826.5 | 108.0 | 7.65× faster |
| any | 3 elements | 1,199.0 | 156.5 | 7.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,000.0 | 7.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,495.0 | 3,555.0 | 7.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,385.0 | 3,410.0 | 7.74× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,475.0 | 190.0 | 7.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| prod | 3 elements | 954.0 | 122.0 | 7.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,220.1 | 3,470.0 | 7.84× faster |
| interp.periodic | 3 elements | 6,173.0 | 783.0 | 7.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,485.0 | 3,460.0 | 7.94× faster |
| amin | 3 elements | 903.6 | 113.6 | 7.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.5 | 800.0 | 8.00× faster |
| nansum | 1,024 elements, finite/NaN | 4,359.5 | 544.0 | 8.01× faster |
| squared distance | 3 elements | 620.5 | 77.3 | 8.03× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,615.0 | 3,430.0 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| interp.unordered | 1,024 elements | 41,668.5 | 5,111.0 | 8.15× faster |
| cumsum | 3 elements | 1,045.5 | 128.0 | 8.17× faster |
| sum | 3 elements | 943.9 | 115.3 | 8.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,410.0 | 1,610.0 | 8.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| amax | 3 elements | 904.9 | 107.8 | 8.39× faster |
| 3D vector squared distance | pre-existing rows | 649.2 | 77.3 | 8.40× faster |
| 2D vector squared distance | pre-existing rows | 649.4 | 77.2 | 8.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,940.0 | 230.0 | 8.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 850.0 | 8.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| mean | 1,024 elements | 1,876.0 | 217.5 | 8.63× faster |
| cumprod | 3 elements | 997.1 | 115.5 | 8.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,584.5 | 2,246.5 | 8.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| var | 1,024 elements | 5,588.0 | 629.0 | 8.88× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,045.0 | 230.0 | 8.89× faster |
| std | 1,024 elements | 5,984.5 | 669.0 | 8.95× faster |
| indices | 2 × 2 | 1,694.0 | 188.5 | 8.99× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 200.0 | 9.05× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.1 | 270.0 | 9.15× faster |
| any | 1,024 elements | 1,428.0 | 155.5 | 9.18× faster |
| clip | 3 elements | 1,317.4 | 142.2 | 9.26× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| 3D vector length (norm) | pre-existing rows | 746.7 | 79.7 | 9.37× faster |
| cross | 1,024 × 3 | 16,897.5 | 1,801.0 | 9.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 650.0 | 9.38× faster |
| isposinf | 3 elements | 1,014.0 | 108.0 | 9.39× faster |
| 2D vector distance | pre-existing rows | 1,043.6 | 109.6 | 9.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 510.0 | 9.61× faster |
| 3D vector distance | pre-existing rows | 1,035.2 | 107.4 | 9.64× faster |
| fabs | 1,024 elements | 2,126.5 | 217.0 | 9.80× faster |
| tan | 1,024 elements | 4,347.6 | 441.9 | 9.84× faster |
| Output reuse: mean | 8 × 3, float64 | 2,365.0 | 240.0 | 9.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D vector length (norm) | pre-existing rows | 787.7 | 79.7 | 9.88× faster |
| linalg.norm | 3 elements | 786.5 | 79.5 | 9.89× faster |
| roll | 1,024 elements | 4,561.0 | 460.0 | 9.92× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,705.0 | 170.0 | 10.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,420.0 | 830.0 | 10.14× faster |
| all | 3 elements | 1,188.2 | 117.1 | 10.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| sin | 1,024 elements | 4,121.3 | 401.8 | 10.26× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| cos | 1,024 elements | 4,274.7 | 408.4 | 10.47× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 600.0 | 10.50× faster |
| Output reuse: all | 512 × 3, float64 | 5,040.0 | 480.0 | 10.50× faster |
| distance | 3 elements | 1,106.8 | 104.1 | 10.63× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 275.0 | 11.16× faster |
| mean | 3 elements | 1,702.5 | 152.0 | 11.20× faster |
| Output reuse: std | 8 × 3, float64 | 5,875.0 | 520.0 | 11.30× faster |
| nansum | 3 elements, finite/NaN | 2,344.5 | 207.5 | 11.30× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,170.0 | 1,070.0 | 11.37× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,850.0 | 600.0 | 11.42× faster |
| determinant | 3 × 3 | 1,473.6 | 128.5 | 11.47× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,106.0 | 1,665.5 | 11.47× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,760.0 | 240.0 | 11.50× faster |
| linalg.det | 3 × 3 | 1,557.3 | 135.4 | 11.50× faster |
| Output reuse: var | 8 × 3, float64 | 5,560.0 | 480.0 | 11.58× faster |
| linspace | 3 elements | 2,448.3 | 198.1 | 12.36× faster |
| unique: return counts | 8 elements | 5,315.0 | 430.0 | 12.36× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,450.0 | 600.0 | 12.42× faster |
| 2D vector normalization | pre-existing rows | 1,185.3 | 94.4 | 12.56× faster |
| random.randint | 3 elements | 2,734.0 | 216.0 | 12.66× faster |
| Arguments: unique equal nan | 8 elements | 5,290.0 | 410.0 | 12.90× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,100.0 | 2,250.0 | 12.93× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,310.0 | 2,180.0 | 12.99× faster |
| 3D vector normalization | pre-existing rows | 1,254.4 | 95.9 | 13.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,425.0 | 2,090.0 | 13.12× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,910.0 | 2,200.0 | 13.14× faster |
| argwhere | 3 elements | 1,515.3 | 115.3 | 13.14× faster |
| normalize | 3 elements | 1,221.4 | 92.7 | 13.18× faster |
| roll | 3 elements | 4,318.0 | 321.5 | 13.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,950.0 | 660.0 | 13.56× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,670.1 | 2,260.0 | 13.57× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,865.0 | 2,110.0 | 13.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,260.0 | 590.0 | 14.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,885.0 | 2,060.0 | 14.02× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,750.0 | 400.0 | 14.38× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,995.0 | 2,125.0 | 14.59× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,135.0 | 550.0 | 14.79× faster |
| Array protocol: contains | 3 int64 elements | 1,026.4 | 68.1 | 15.07× faster |
| nanmax | 3 elements, finite/NaN | 1,684.0 | 109.0 | 15.45× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,060.0 | 390.0 | 15.54× faster |
| tile | 3 elements | 1,985.0 | 127.5 | 15.57× faster |
| Arguments: unique options | 8 elements | 9,185.0 | 580.0 | 15.84× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,640.0 | 1,640.0 | 16.24× faster |
| Arguments: var correction | 8 × 3, float64 | 5,735.0 | 350.0 | 16.39× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,225.0 | 1,600.0 | 16.39× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,080.0 | 1,585.0 | 16.45× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,975.0 | 360.0 | 16.60× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,700.0 | 340.0 | 16.76× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,650.0 | 1,560.0 | 17.08× faster |
| Arguments: std correction | 8 × 3, float64 | 6,025.0 | 350.0 | 17.21× faster |
| unique | 1,024 elements | 8,184.2 | 470.4 | 17.40× faster |
| nanmin | 3 elements, finite/NaN | 2,004.0 | 107.0 | 18.73× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,240.0 | 850.0 | 19.11× faster |
| unique | 3 elements | 4,900.0 | 219.2 | 22.35× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,370.0 | 710.0 | 28.69× faster |
| isclose | 3 elements | 8,869.0 | 286.0 | 31.01× faster |
| unique: axis=0, return index | 8 × 2 | 17,170.0 | 550.0 | 31.22× faster |
| unique: axis=0, return counts | 512 × 2 | 145,070.0 | 4,545.0 | 31.92× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,425.0 | 730.0 | 32.09× faster |
| std | 3 elements | 5,202.0 | 158.5 | 32.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 159,440.0 | 4,830.0 | 33.01× faster |
| unique: axis=0, return counts | 8 × 2 | 19,280.0 | 560.0 | 34.43× faster |
| unique: axis=0, return index | 512 × 2 | 150,450.1 | 4,105.0 | 36.65× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 200,310.0 | 5,290.0 | 37.87× faster |
| var | 3 elements | 4,814.0 | 117.5 | 40.97× faster |
| allclose | 3 elements | 9,509.5 | 145.0 | 65.58× faster |
| cross | 3 elements | 10,975.0 | 98.1 | 111.88× faster |
| 3D vector cross product | pre-existing rows | 11,505.0 | 98.8 | 116.45× faster |
| Array protocol: repr | 3 int64 elements | 12,898.5 | 107.3 | 120.21× faster |
| coplanar | 4 points | 13,797.0 | 51.0 | 270.53× faster |
| coplanar | 1,024 points | 726,526.2 | 978.0 | 742.87× faster |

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
