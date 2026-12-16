# nvarray full benchmark (aarch64, linux)

**2026-12-16 14:29 MST** · **4022 benchmark measurements** · **2011 NumPy comparisons**

nvarray faster than NumPy: **1999/2011**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.38× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,770.5 | 36,342.5 | 3.09× slower |
| 2D repeat, axis 1 **NumPy wins** | 48 × 64, count 2 | 4,665.5 | 11,783.0 | 2.53× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 11,282.5 | 23,499.0 | 2.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 55.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 65.5 | 67.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 86,813.5 | 86,883.5 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 3 elements | 134.6 | 134.4 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 221.5 | 213.2 | 1.04× faster |
| log | 3 elements | 242.5 | 232.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 17,211.0 | 16,204.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 767.0 | 706.0 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 264.6 | 237.7 | 1.11× faster |
| Array method: tobytes | 3 elements | 102.8 | 92.2 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,643.0 | 51,204.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 80,453.5 | 71,254.5 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,832.0 | 64,810.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: reshape | 1,024 elements | 172.7 | 148.9 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.0 | 201.0 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 148.0 | 126.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,285.3 | 1,094.9 | 1.17× faster |
| Array method: transpose | 3 elements | 198.0 | 163.0 | 1.21× faster |
| zeros | 1,024 elements | 211.7 | 174.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 3 elements | 167.0 | 134.5 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 3 elements | 113.8 | 90.5 | 1.26× faster |
| nvarray | 3 elements | 129.2 | 102.3 | 1.26× faster |
| Array method: ravel | 1,024 elements | 113.7 | 89.8 | 1.27× faster |
| Array method: transpose | 1,024 elements | 207.5 | 162.5 | 1.28× faster |
| empty | 1,024 elements | 142.9 | 111.4 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 835.0 | 640.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,462.5 | 1,118.3 | 1.31× faster |
| random.seed | seed value | 1,463.5 | 1,068.0 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,095.0 | 9,440.1 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,960.0 | 9,335.0 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,085.0 | 10,100.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| empty | 3 elements | 124.9 | 86.9 | 1.44× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,587.5 | 1,104.5 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| zeros | 3 elements | 130.7 | 90.4 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,913.4 | 2,009.4 | 1.45× faster |
| nvarray | 1,024 elements | 221.7 | 152.4 | 1.45× faster |
| Arguments: empty like shape | 8 × 3, float64 | 335.0 | 230.0 | 1.46× faster |
| sqrt | 1,024 elements | 593.6 | 407.4 | 1.46× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,330.0 | 1.49× faster |
| equal | 1,024 elements | 404.2 | 270.7 | 1.49× faster |
| greater equal | 1,024 elements | 403.6 | 269.6 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 900.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| integer less | 1,024 elements, int64 | 400.5 | 265.5 | 1.51× faster |
| multiply | 1,024 elements | 452.2 | 299.3 | 1.51× faster |
| float64 | scalar 3 | 123.0 | 81.0 | 1.52× faster |
| random.rand | 1,024 elements | 3,706.5 | 2,439.5 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| exp | 1,024 elements | 3,166.5 | 2,079.0 | 1.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| array | 3 elements | 219.6 | 143.1 | 1.53× faster |
| iterable | 3 elements | 110.5 | 72.0 | 1.53× faster |
| floor divide | 1,024 elements | 4,856.7 | 3,148.4 | 1.54× faster |
| Array method: flatten | 3 elements | 173.5 | 112.3 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 550.0 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 401.8 | 258.8 | 1.55× faster |
| mod | 3 elements | 255.0 | 164.2 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| integer operator.greater | 1,024 elements, int64 | 422.1 | 271.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 401.5 | 257.4 | 1.56× faster |
| greater | 1,024 elements | 403.3 | 258.4 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| iterable | 1,024 elements | 112.5 | 72.0 | 1.56× faster |
| arctan | 1,024 elements | 3,400.0 | 2,173.5 | 1.56× faster |
| deg2rad | 3 elements | 214.8 | 137.3 | 1.56× faster |
| integer multiply | 1,024 elements, int64 | 608.8 | 389.1 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 415.0 | 1.57× faster |
| remainder | 3 elements | 255.7 | 163.2 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| less | 1,024 elements | 406.0 | 258.2 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,140.0 | 3,890.0 | 1.58× faster |
| integer subtract | 1,024 elements, int64 | 473.0 | 299.5 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,150.0 | 3,890.0 | 1.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 406.2 | 256.3 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| Array method: copy | 1,024 elements | 335.0 | 211.2 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,043.5 | 3,767.5 | 1.60× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 385.0 | 240.0 | 1.60× faster |
| radians | 3 elements | 219.1 | 136.4 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 765.0 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| integer operator.less | 1,024 elements, int64 | 436.2 | 271.1 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,671.8 | 1,660.1 | 1.61× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 418.0 | 259.5 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| Array method: copy | 3 elements | 168.3 | 104.3 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 650.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 418.3 | 258.2 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,600.0 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,600.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,488.9 | 2,754.7 | 1.63× faster |
| Array method: all | 1,024 elements | 791.9 | 484.3 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| less equal | 1,024 elements | 424.1 | 257.4 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,950.0 | 3,000.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 426.3 | 257.3 | 1.66× faster |
| Array method: flatten | 1,024 elements | 326.0 | 196.1 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 430.6 | 258.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 485.0 | 290.0 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,525.0 | 6,290.0 | 1.67× faster |
| isinf | 1,024 elements | 363.0 | 216.5 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 525.6 | 312.1 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 420.0 | 1.69× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 550.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| isnan | 1,024 elements | 368.0 | 216.5 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| sin out | 8 elements | 340.0 | 200.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,915.5 | 4,064.5 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| integer not equal | 1,024 elements, int64 | 438.8 | 257.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| operator.xor | 1,024 elements | 514.5 | 300.9 | 1.71× faster |
| bitwise or | 1,024 elements | 490.5 | 286.3 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 1,120.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 350.0 | 1.71× faster |
| in-place power | 3 elements | 600.0 | 350.0 | 1.71× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,380.0 | 1.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 495.0 | 1.72× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 900.0 | 1.72× faster |
| bitwise xor | 1,024 elements | 498.1 | 288.9 | 1.72× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.0 | 293.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| divide | 1,024 elements | 463.7 | 268.1 | 1.73× faster |
| floor divide | 3 elements | 251.2 | 145.2 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 498.5 | 286.7 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 780.0 | 1.74× faster |
| random.uniform | 1,024 elements | 4,791.5 | 2,746.5 | 1.74× faster |
| divide | 3 elements | 240.4 | 137.6 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 360.0 | 1.75× faster |
| arctan2 | 3 elements | 260.0 | 148.2 | 1.75× faster |
| subtract | 1,024 elements | 437.7 | 249.3 | 1.76× faster |
| fabs | 3 elements | 237.0 | 134.5 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 650.0 | 1.77× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 220.0 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.1 | 256.6 | 1.77× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 440.2 | 245.7 | 1.79× faster |
| integer divmod | 3 elements, int64 | 545.4 | 304.0 | 1.79× faster |
| rad2deg | 3 elements | 219.7 | 122.4 | 1.79× faster |
| integer add | 3 elements, int64 | 245.5 | 136.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| not equal | 1,024 elements | 465.3 | 258.3 | 1.80× faster |
| logical or | 1,024 elements | 806.9 | 447.5 | 1.80× faster |
| true divide | 1,024 elements | 459.8 | 254.7 | 1.81× faster |
| trunc | 1,024 elements | 392.0 | 217.0 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| integer operator.multiply | 1,024 elements, int64 | 665.5 | 366.9 | 1.81× faster |
| trunc | 3 elements | 246.0 | 135.5 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 424.9 | 233.1 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 5,150.0 | 1.83× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| bitwise and | 1,024 elements | 526.3 | 287.8 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 405.0 | 220.0 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 5,100.0 | 1.84× faster |
| operator.divmod | 3 elements | 564.5 | 305.8 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| sqrt out | 8 elements | 305.0 | 165.0 | 1.85× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 330.0 | 1.85× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 265.0 | 1.85× faster |
| logical and | 1,024 elements | 802.8 | 432.5 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| ndim | 1,024 elements | 160.0 | 86.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,545.0 | 4,055.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 5,100.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 5,100.0 | 1.86× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,280.0 | 1,220.0 | 1.87× faster |
| degrees | 3 elements | 229.0 | 122.4 | 1.87× faster |
| Output reuse: clip | 512 × 3, float64 | 1,815.0 | 970.0 | 1.87× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,595.0 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| ndim | 3 elements | 160.5 | 85.5 | 1.88× faster |
| integer operator.negative | 1,024 elements, int64 | 378.3 | 201.4 | 1.88× faster |
| integer subtract | 3 elements, int64 | 261.0 | 138.9 | 1.88× faster |
| arcsinh | 3 elements | 257.5 | 137.0 | 1.88× faster |
| concatenate | 1,024 elements | 701.0 | 372.5 | 1.88× faster |
| Array method: astype | 3 elements | 220.3 | 117.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 860.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 260.0 | 1.88× faster |
| sinh | 3 elements | 253.5 | 134.5 | 1.88× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,885.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| integer multiply | 3 elements, int64 | 246.9 | 130.6 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| true divide | 3 elements | 247.7 | 130.5 | 1.90× faster |
| Arguments: take clip | 512 × 3, float64 | 1,900.0 | 1,000.0 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 500.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| left shift | 3 elements | 246.0 | 127.7 | 1.93× faster |
| fromiter | 3 elements | 432.0 | 224.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 435.0 | 1.93× faster |
| logical not | 1,024 elements | 679.7 | 351.4 | 1.93× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| integer power | 3 elements, int64 | 240.2 | 124.1 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| integer pow | 3 elements, int64 | 241.5 | 124.4 | 1.94× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 679.5 | 349.0 | 1.95× faster |
| hypot | 3 elements | 256.2 | 131.4 | 1.95× faster |
| fmax | 1,024 elements | 453.5 | 232.5 | 1.95× faster |
| fmin | 1,024 elements | 457.5 | 234.5 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 665.0 | 1.95× faster |
| copy | 1,024 elements | 446.5 | 228.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,195.0 | 610.0 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 240.5 | 122.5 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,100.0 | 8,200.0 | 1.96× faster |
| add | 1,024 elements | 435.2 | 221.5 | 1.96× faster |
| Output reuse: fmin | 512 × 3, float64 | 845.0 | 430.0 | 1.97× faster |
| minimum | 1,024 elements | 452.0 | 229.8 | 1.97× faster |
| arctan | 3 elements | 243.0 | 123.5 | 1.97× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| Array method: max | 1,024 elements | 470.6 | 239.0 | 1.97× faster |
| arcsin | 3 elements | 241.5 | 122.5 | 1.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 360.0 | 1.97× faster |
| integer greater equal | 3 elements, int64 | 243.7 | 123.5 | 1.97× faster |
| right shift | 3 elements | 254.8 | 129.0 | 1.98× faster |
| log1p | 3 elements | 246.0 | 124.5 | 1.98× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 415.0 | 210.0 | 1.98× faster |
| expm1 | 3 elements | 239.5 | 121.0 | 1.98× faster |
| maximum | 1,024 elements | 459.3 | 232.0 | 1.98× faster |
| logical xor | 3 elements | 256.0 | 129.3 | 1.98× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,940.0 | 1.98× faster |
| expm1 | 1,024 elements | 3,818.5 | 1,925.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,600.0 | 1.98× faster |
| sin | 3 elements | 221.1 | 111.0 | 1.99× faster |
| log1p | 1,024 elements | 4,980.5 | 2,494.5 | 2.00× faster |
| 3D vector component-wise division | pre-existing rows | 270.8 | 135.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 450.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 460.0 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 215.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| log10 | 3 elements | 247.0 | 123.5 | 2.00× faster |
| integer operator.multiply | 3 elements, int64 | 268.3 | 134.0 | 2.00× faster |
| log2 | 3 elements | 237.5 | 118.5 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 379.9 | 189.5 | 2.00× faster |
| logical or | 3 elements | 263.2 | 131.2 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 4,085.3 | 2,035.1 | 2.01× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 730.0 | 2.01× faster |
| integer mod | 3 elements, int64 | 246.3 | 122.3 | 2.01× faster |
| concatenate | 3 elements | 387.5 | 192.0 | 2.02× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,495.0 | 740.0 | 2.02× faster |
| square | 1,024 elements | 398.0 | 196.5 | 2.03× faster |
| integer operator.add | 3 elements, int64 | 269.0 | 132.8 | 2.03× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 369.5 | 181.5 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,700.0 | 2.04× faster |
| 2D vector component-wise division | pre-existing rows | 263.1 | 128.7 | 2.04× faster |
| logical and | 3 elements | 260.7 | 127.4 | 2.05× faster |
| less equal | 3 elements | 250.5 | 122.4 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| rint | 1,024 elements | 380.5 | 185.5 | 2.05× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| empty like | 3 elements | 234.0 | 114.0 | 2.05× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 185.0 | 2.05× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,080.0 | 2.06× faster |
| not equal | 3 elements | 250.2 | 121.7 | 2.06× faster |
| minimum | 3 elements | 246.3 | 119.5 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| cos | 3 elements | 220.7 | 107.0 | 2.06× faster |
| floor | 1,024 elements | 366.0 | 177.4 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| bitwise and | 3 elements | 244.9 | 118.5 | 2.07× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| integer less equal | 3 elements, int64 | 249.2 | 120.5 | 2.07× faster |
| exp | 3 elements | 243.0 | 117.5 | 2.07× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| bitwise or | 3 elements | 255.3 | 122.9 | 2.08× faster |
| Output reuse: not equal | 512 × 3, float64 | 665.0 | 320.0 | 2.08× faster |
| arccos | 3 elements | 219.5 | 105.5 | 2.08× faster |
| integer maximum | 3 elements, int64 | 240.8 | 115.7 | 2.08× faster |
| fmin.different | 1,024 elements | 429.0 | 206.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| integer minimum | 3 elements, int64 | 241.2 | 115.6 | 2.09× faster |
| integer abs | 3 elements, int64 | 215.1 | 102.9 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,125.0 | 4,840.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,350.0 | 6,850.0 | 2.09× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,630.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: abs | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| Output reuse: floor | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| operator.right shift | 3 elements | 265.8 | 126.2 | 2.11× faster |
| sign | 1,024 elements | 739.8 | 351.0 | 2.11× faster |
| tan | 3 elements | 223.6 | 106.0 | 2.11× faster |
| frombuffer.writable | 3 elements | 182.5 | 86.5 | 2.11× faster |
| Array method: min | 1,024 elements | 498.6 | 236.2 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| column stack | 1,024 elements | 1,696.0 | 803.0 | 2.11× faster |
| bitwise xor | 3 elements | 253.1 | 119.3 | 2.12× faster |
| Array method: astype | 1,024 elements | 457.3 | 215.4 | 2.12× faster |
| integer equal | 3 elements, int64 | 248.1 | 116.7 | 2.13× faster |
| greater equal | 3 elements | 261.5 | 122.9 | 2.13× faster |
| Output reuse: cos | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| Output reuse: tan | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| integer less | 3 elements, int64 | 247.0 | 115.6 | 2.14× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 145.0 | 2.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,155.0 | 540.0 | 2.14× faster |
| integer greater | 3 elements, int64 | 245.1 | 114.5 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| negative | 1,024 elements | 376.5 | 175.7 | 2.14× faster |
| integer add | 1,024 elements, int64 | 462.4 | 215.7 | 2.14× faster |
| integer remainder | 3 elements, int64 | 248.3 | 115.8 | 2.14× faster |
| left shift | 1,024 elements | 532.5 | 248.0 | 2.15× faster |
| squeeze | 1 × 16 × 64 | 235.5 | 109.5 | 2.15× faster |
| integer operator.subtract | 3 elements, int64 | 286.6 | 133.1 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 261.2 | 120.9 | 2.16× faster |
| ceil | 1,024 elements | 383.1 | 177.3 | 2.16× faster |
| integer positive | 3 elements, int64 | 214.0 | 99.0 | 2.16× faster |
| greater | 3 elements | 261.9 | 121.1 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| absolute | 1,024 elements | 387.9 | 178.6 | 2.17× faster |
| isfinite | 1,024 elements | 353.0 | 162.5 | 2.17× faster |
| empty like | 1,024 elements | 232.5 | 107.0 | 2.17× faster |
| signbit | 1,024 elements | 333.0 | 153.0 | 2.18× faster |
| less | 3 elements | 254.1 | 116.5 | 2.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| integer operator.less | 3 elements, int64 | 267.5 | 122.6 | 2.18× faster |
| integer absolute | 3 elements, int64 | 215.9 | 98.9 | 2.18× faster |
| bitwise invert | 3 elements | 214.2 | 98.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 4,800.0 | 2.19× faster |
| integer operator.remainder | 3 elements, int64 | 264.8 | 121.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,050.0 | 2.19× faster |
| rint | 3 elements | 232.5 | 106.0 | 2.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 10,100.0 | 2.20× faster |
| isscalar | 1,024 elements | 532.0 | 242.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| operator.floordiv | 3 elements | 264.5 | 120.2 | 2.20× faster |
| isscalar | 3 elements | 530.5 | 241.0 | 2.20× faster |
| size | 3 elements | 201.5 | 91.5 | 2.20× faster |
| maximum | 3 elements | 256.4 | 116.3 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,450.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 145.0 | 2.21× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,170.0 | 530.0 | 2.21× faster |
| sign | 3 elements | 235.4 | 106.6 | 2.21× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| size | 1,024 elements | 199.0 | 90.0 | 2.21× faster |
| invert | 3 elements | 217.4 | 98.3 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| operator.left shift | 3 elements | 280.5 | 126.5 | 2.22× faster |
| copy | 3 elements | 300.5 | 135.5 | 2.22× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,790.0 | 2.22× faster |
| signbit | 3 elements | 239.0 | 107.5 | 2.22× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 580.0 | 2.22× faster |
| right shift | 1,024 elements | 570.6 | 256.3 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,050.0 | 6,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| arcsin | 1,024 elements | 4,046.5 | 1,812.0 | 2.23× faster |
| interp.periodic | 1,024 elements | 24,922.0 | 11,158.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,700.0 | 2.23× faster |
| integer not equal | 3 elements, int64 | 256.9 | 114.9 | 2.24× faster |
| equal | 3 elements | 259.0 | 115.7 | 2.24× faster |
| square | 3 elements | 243.0 | 108.5 | 2.24× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 700.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,500.0 | 2.24× faster |
| positive | 3 elements | 220.2 | 98.1 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 470.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,435.0 | 2,850.0 | 2.26× faster |
| integer operator.greater equal | 3 elements, int64 | 277.7 | 122.8 | 2.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 234.7 | 103.7 | 2.26× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,290.0 | 2.26× faster |
| isnan | 3 elements | 257.0 | 113.5 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,500.0 | 2.27× faster |
| copysign | 1,024 elements | 706.0 | 311.0 | 2.27× faster |
| sqrt | 3 elements | 211.7 | 93.2 | 2.27× faster |
| operator.xor | 3 elements | 283.5 | 124.6 | 2.28× faster |
| isinf | 3 elements | 246.0 | 108.0 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 263.4 | 115.4 | 2.28× faster |
| abs | 1,024 elements | 401.1 | 175.7 | 2.28× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| isfinite | 3 elements | 247.5 | 108.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| atleast 1d | 3 elements | 205.0 | 89.0 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 264.9 | 114.9 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| arange | 3 elements | 272.5 | 117.9 | 2.31× faster |
| integer negative | 3 elements, int64 | 226.6 | 98.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 207.0 | 89.5 | 2.31× faster |
| bitwise not | 3 elements | 227.3 | 98.2 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,090.0 | 470.0 | 2.32× faster |
| pow | 1,024 elements | 6,816.5 | 2,924.7 | 2.33× faster |
| frombuffer.writable | 1,024 elements | 200.5 | 86.0 | 2.33× faster |
| result type | 1,024 elements | 164.6 | 70.6 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,700.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: sin | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer operator.add | 1,024 elements, int64 | 519.6 | 222.6 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 274.2 | 117.3 | 2.34× faster |
| copysign | 3 elements | 258.5 | 110.5 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,025.0 | 4,710.0 | 2.34× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| logical not | 3 elements | 225.7 | 96.3 | 2.34× faster |
| arccos | 1,024 elements | 4,286.9 | 1,828.4 | 2.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 442.1 | 188.3 | 2.35× faster |
| negative | 3 elements | 229.8 | 97.8 | 2.35× faster |
| integer operator.negative | 3 elements, int64 | 231.7 | 98.6 | 2.35× faster |
| Output reuse: sinh | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| integer operator.less equal | 3 elements, int64 | 285.4 | 121.4 | 2.35× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.7 | 118.4 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: power | 8 × 3, float64 | 615.0 | 260.0 | 2.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| operator.floordiv | 1,024 elements | 1,205.8 | 508.5 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| operator.left shift | 1,024 elements | 559.5 | 235.3 | 2.38× faster |
| divmod | 1,024 elements | 5,489.7 | 2,308.4 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 472.4 | 198.5 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,183.0 | 495.9 | 2.39× faster |
| power | 1,024 elements | 6,803.1 | 2,851.4 | 2.39× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 285.0 | 119.3 | 2.39× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,210.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| atleast 2d | 3 elements | 380.5 | 159.0 | 2.39× faster |
| floor | 3 elements | 218.6 | 91.3 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,200.0 | 2.40× faster |
| Array method: min | 3 elements | 366.8 | 152.8 | 2.40× faster |
| integer absolute | 1,024 elements, int64 | 446.9 | 185.9 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 446.1 | 185.5 | 2.40× faster |
| operator.right shift | 1,024 elements | 604.5 | 251.3 | 2.41× faster |
| ceil | 3 elements | 218.7 | 90.8 | 2.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 220.0 | 2.41× faster |
| absolute | 3 elements | 225.9 | 93.7 | 2.41× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,124.5 | 880.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 222.7 | 92.1 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,110.0 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 635.0 | 2.43× faster |
| integer operator.invert | 3 elements, int64 | 235.7 | 97.1 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 448.3 | 184.6 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 350.0 | 2.43× faster |
| pow | 3 elements | 270.9 | 111.4 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,000.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,900.0 | 2.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.positive | 3 elements, int64 | 233.8 | 95.7 | 2.44× faster |
| 3D vector absolute value | pre-existing rows | 229.2 | 93.8 | 2.44× faster |
| searchsorted | 1,024 elements | 9,166.0 | 3,751.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,500.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,500.0 | 2.44× faster |
| Array method: max | 3 elements | 366.3 | 149.8 | 2.45× faster |
| integer operator.absolute | 3 elements, int64 | 232.2 | 94.9 | 2.45× faster |
| 3D vector unary plus | pre-existing rows | 245.2 | 100.1 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,200.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| result type | 3 elements | 173.3 | 70.5 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,200.0 | 2.46× faster |
| integer divmod | 1,024 elements, int64 | 1,887.0 | 766.7 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,850.0 | 4,000.0 | 2.46× faster |
| fmax | 3 elements | 268.5 | 109.0 | 2.46× faster |
| operator.divmod | 1,024 elements | 2,008.1 | 815.2 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,100.0 | 2.46× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| bitwise invert | 1,024 elements | 458.6 | 185.6 | 2.47× faster |
| abs | 3 elements | 230.8 | 93.4 | 2.47× faster |
| atleast 2d | 1,024 elements | 396.0 | 160.0 | 2.48× faster |
| vstack | 1,024 elements | 1,623.0 | 654.5 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,950.0 | 2.48× faster |
| Arguments: unique equal nan | 512 elements | 6,965.0 | 2,805.0 | 2.48× faster |
| fmin | 3 elements | 267.5 | 107.5 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,500.0 | 2.49× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,350.0 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,195.0 | 480.0 | 2.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| unravel index | 1,024 elements | 1,786.5 | 713.5 | 2.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 2,980.0 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,420.0 | 2.51× faster |
| add | 3 elements | 245.5 | 97.8 | 2.51× faster |
| shape | 1,024 elements | 182.5 | 72.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 4,250.0 | 2.52× faster |
| invert | 1,024 elements | 446.0 | 177.0 | 2.52× faster |
| shape | 3 elements | 181.5 | 72.0 | 2.52× faster |
| reshape | 1,024 elements | 515.0 | 204.0 | 2.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 4,350.0 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,500.0 | 2.53× faster |
| power | 3 elements | 271.1 | 106.8 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,400.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 1,000.0 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,055.0 | 6,685.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 3,900.0 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 243.3 | 95.1 | 2.56× faster |
| Arguments: reshape copy | 8 × 3, float64 | 795.0 | 310.0 | 2.56× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 440.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 4,305.0 | 1,675.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| unravel index | 3 elements | 505.5 | 196.0 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 4,300.0 | 2.58× faster |
| bitwise not | 1,024 elements | 458.1 | 177.4 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,140.0 | 440.0 | 2.59× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,760.0 | 2.59× faster |
| integer operator.invert | 1,024 elements, int64 | 453.6 | 174.8 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,700.0 | 2.60× faster |
| round.decimals | 1,024 elements | 2,204.0 | 849.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| bool | scalar 1,024 | 186.0 | 71.5 | 2.60× faster |
| Array method: prod | 3 elements | 436.0 | 167.5 | 2.60× faster |
| bool | scalar 3 | 185.0 | 71.0 | 2.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,305.0 | 500.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| around.decimals | 1,024 elements | 2,188.0 | 836.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,200.0 | 2.62× faster |
| 2D vector negation | pre-existing rows | 238.1 | 90.9 | 2.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| sinh | 1,024 elements | 6,423.0 | 2,443.0 | 2.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 730.0 | 2.63× faster |
| array equiv | 1,024 elements | 1,275.5 | 484.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| subtract | 3 elements | 248.0 | 94.0 | 2.64× faster |
| ones | 1,024 elements | 796.8 | 301.6 | 2.64× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 2,700.0 | 2.64× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| multiply | 3 elements | 243.8 | 92.1 | 2.65× faster |
| 3D vector negation | pre-existing rows | 245.1 | 92.4 | 2.65× faster |
| bincount | 3 elements | 251.0 | 94.5 | 2.66× faster |
| nonzero | 3 elements | 410.5 | 154.5 | 2.66× faster |
| column stack | 3 elements | 1,156.0 | 435.0 | 2.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 730.0 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 480.0 | 2.67× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 300.0 | 2.67× faster |
| log | 1,024 elements | 3,661.5 | 1,370.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,600.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,800.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,250.0 | 4,200.0 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 850.0 | 2.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 820.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 3,800.0 | 2.68× faster |
| log2 | 1,024 elements | 3,745.0 | 1,394.5 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 800.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 160.0 | 2.69× faster |
| full | 1,024 elements | 716.5 | 266.5 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,200.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.1 | 850.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,600.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,080.0 | 770.0 | 2.70× faster |
| array equal | 1,024 elements | 1,085.5 | 401.5 | 2.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,400.0 | 2.73× faster |
| sin out | 512 elements | 2,360.0 | 865.0 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,440.0 | 2.74× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,550.0 | 930.0 | 2.74× faster |
| 2D vector addition | pre-existing rows | 264.6 | 96.3 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 282.0 | 102.5 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| round.decimals | 3 elements | 1,757.0 | 636.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| divmod | 3 elements | 564.9 | 203.9 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 1,100.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| diag | 32 elements | 1,002.0 | 361.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: greater | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,250.0 | 4,400.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,200.0 | 2.79× faster |
| Output reuse: sum | 512 × 3, float64 | 5,195.0 | 1,860.0 | 2.79× faster |
| count nonzero | 3 elements | 222.5 | 79.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| frombuffer | 1,024 elements | 218.5 | 78.0 | 2.80× faster |
| around.decimals | 3 elements | 1,637.5 | 584.5 | 2.80× faster |
| transpose | 16 × 64 | 308.5 | 110.0 | 2.80× faster |
| diag | 3 elements | 741.5 | 264.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,785.0 | 990.0 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 4,400.0 | 2.82× faster |
| vstack | 3 elements | 1,239.0 | 439.5 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| frombuffer | 3 elements | 221.5 | 78.5 | 2.82× faster |
| outer | 1,024 elements | 6,419.0 | 2,273.5 | 2.82× faster |
| transpose | 1 × 3 | 313.0 | 110.5 | 2.83× faster |
| logical xor | 1,024 elements | 854.9 | 301.8 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,600.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,550.0 | 900.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 3,700.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| full like | 1,024 elements | 852.0 | 299.0 | 2.85× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.5 | 3,700.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 6,000.0 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,150.0 | 2.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 4,250.0 | 2.87× faster |
| reshape | 3 elements | 531.5 | 185.0 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 408.6 | 142.0 | 2.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,768.5 | 614.5 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,750.0 | 1,650.0 | 2.88× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 330.0 | 2.88× faster |
| 3D vector addition | pre-existing rows | 272.7 | 94.7 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 4,300.0 | 2.88× faster |
| 2D vector subtraction | pre-existing rows | 266.5 | 92.3 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 820.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| arctan2 | 1,024 elements | 8,802.6 | 3,029.4 | 2.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 465.0 | 160.0 | 2.91× faster |
| eye | 32 × 32 | 997.5 | 343.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 4,000.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,050.0 | 4,100.0 | 2.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,770.0 | 600.0 | 2.95× faster |
| nanmin | 1,024 elements, finite/NaN | 1,809.0 | 612.5 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.5 | 1,250.0 | 2.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.6 | 89.6 | 2.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.0 | 90.6 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.0 | 2,100.0 | 2.98× faster |
| 3D vector subtraction | pre-existing rows | 269.3 | 90.4 | 2.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,507.6 | 505.0 | 2.99× faster |
| Array protocol: iter | 3 int64 elements | 455.4 | 152.3 | 2.99× faster |
| stack | 1,024 elements | 1,867.6 | 622.7 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,350.0 | 5,100.0 | 3.01× faster |
| Output reuse: clip | 8 × 3, float64 | 1,505.0 | 500.0 | 3.01× faster |
| eye | 2 × 2 | 742.0 | 246.5 | 3.01× faster |
| arange | 1,024 elements | 623.7 | 206.7 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,350.0 | 3.02× faster |
| flip | 1,024 elements | 347.5 | 115.0 | 3.02× faster |
| fmin.different | 3 elements | 237.5 | 78.5 | 3.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 340.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,050.0 | 3.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| intp | scalar 3 | 213.0 | 70.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| flip | 3 elements | 347.0 | 114.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| Array method: any | 3 elements | 746.0 | 244.0 | 3.06× faster |
| int64 | scalar 1,024 | 216.0 | 70.5 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,115.0 | 690.0 | 3.07× faster |
| normalize | 1,024 elements | 1,977.0 | 644.7 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 2,000.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| intp | scalar 1,024 | 215.5 | 70.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| int64 | scalar 3 | 217.5 | 70.5 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 690.0 | 3.09× faster |
| array equiv | 3 elements | 1,045.5 | 338.5 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| Arguments: interp period | 512 elements | 9,830.0 | 3,175.0 | 3.10× faster |
| all | 1,024 elements | 1,428.7 | 461.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| diagonal | 1 × 3 | 521.0 | 168.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| integer pow | 1,024 elements, int64 | 1,490.9 | 479.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,850.0 | 3.11× faster |
| sort | 3 elements, non-monotonic | 562.0 | 180.5 | 3.11× faster |
| integer power | 1,024 elements, int64 | 1,493.5 | 479.5 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,900.0 | 5,100.0 | 3.12× faster |
| diagonal | 32 × 32 | 527.5 | 169.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,800.0 | 3.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,352.0 | 431.6 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Array method: sum | 1,024 elements | 560.6 | 178.3 | 3.14× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 494.1 | 156.9 | 3.15× faster |
| stack | 3 elements | 1,368.4 | 434.4 | 3.15× faster |
| Output reuse: std | 512 × 3, float64 | 15,665.0 | 4,970.0 | 3.15× faster |
| random.randint | 1,024 elements | 9,392.0 | 2,979.5 | 3.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 15,750.0 | 4,970.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| count nonzero | 1,024 elements | 509.5 | 160.0 | 3.18× faster |
| positive | 1,024 elements | 602.3 | 189.1 | 3.19× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,040.0 | 640.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 4,900.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| isneginf | 1,024 elements | 1,096.5 | 342.5 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,150.0 | 3.21× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 165.0 | 3.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,100.0 | 3.21× faster |
| random.rand | 3 elements | 405.5 | 126.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 310.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| take | 1,024 elements | 1,408.0 | 435.5 | 3.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,550.0 | 4,800.0 | 3.24× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 535.0 | 165.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 2,330.0 | 3.25× faster |
| Arguments: take wrap | 8 × 3, float64 | 815.0 | 250.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 1,010.0 | 3.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| trace | 32 × 32 | 775.0 | 236.0 | 3.28× faster |
| ix  | 1,024 elements | 1,683.3 | 512.4 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 630.0 | 3.30× faster |
| squeeze | 1 × 3 | 228.0 | 69.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,325.0 | 400.0 | 3.31× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 650.0 | 3.32× faster |
| Arguments: index range | 8 × 3, float64 | 1,530.0 | 460.0 | 3.33× faster |
| Array method: prod | 1,024 elements | 1,656.0 | 497.5 | 3.33× faster |
| fliplr | 3 elements | 281.5 | 84.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| matmul | 3 elements | 473.6 | 141.9 | 3.34× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.9 | 152.1 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,200.0 | 3.34× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 522.3 | 156.2 | 3.34× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,835.0 | 4,735.0 | 3.34× faster |
| cumprod | 1,024 elements | 4,434.2 | 1,325.9 | 3.34× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.3 | 152.7 | 3.35× faster |
| fliplr | 1,024 elements | 285.0 | 85.0 | 3.35× faster |
| 3D vector addition | indexed row, tuple as right operand | 525.9 | 156.8 | 3.35× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| 2D vector addition | indexed row, tuple as left operand | 505.8 | 150.6 | 3.36× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 2,070.0 | 3.36× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,695.0 | 4,965.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 560.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 640.0 | 3.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 560.0 | 3.39× faster |
| trace | 1 × 3 | 751.0 | 221.0 | 3.40× faster |
| ix  | 3 elements | 1,671.3 | 491.8 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| integer mod | 1,024 elements, int64 | 1,708.0 | 502.0 | 3.40× faster |
| integer remainder | 1,024 elements, int64 | 1,625.8 | 476.9 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Array protocol: repr | 1,024 int64 elements | 18,511.5 | 5,398.4 | 3.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 995.0 | 290.0 | 3.43× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 620.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 6,410.0 | 1,860.0 | 3.45× faster |
| argmax | 1,024 elements | 1,038.0 | 301.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| Array method: sum | 3 elements | 362.0 | 104.8 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,150.0 | 1,200.0 | 3.46× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 865.0 | 250.0 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 514.9 | 148.8 | 3.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 520.0 | 3.46× faster |
| 3D vector addition | indexed row, tuple as left operand | 526.8 | 151.7 | 3.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 535.3 | 154.0 | 3.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,653.4 | 474.5 | 3.48× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.7 | 143.6 | 3.49× faster |
| flatnonzero | 3 elements | 751.5 | 215.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.0 | 153.4 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 543.6 | 154.5 | 3.52× faster |
| log10 | 1,024 elements | 5,257.0 | 1,488.0 | 3.53× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.3 | 116.9 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 526.2 | 148.8 | 3.54× faster |
| frombuffer.offset | 3 elements | 417.5 | 118.0 | 3.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 310.0 | 3.55× faster |
| array equal | 3 elements | 900.0 | 253.5 | 3.55× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.7 | 149.4 | 3.55× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,010.0 | 1,410.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| mod | 1,024 elements | 4,902.4 | 1,377.8 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 538.5 | 151.2 | 3.56× faster |
| remainder | 1,024 elements | 4,924.0 | 1,382.3 | 3.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| frombuffer.offset | 1,024 elements | 426.0 | 118.5 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| broadcast arrays | 1,024 elements | 904.0 | 251.0 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 4,700.0 | 3.62× faster |
| ones like | 1,024 elements | 1,017.0 | 281.0 | 3.62× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.5 | 143.6 | 3.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 800.0 | 3.62× faster |
| linalg.norm | 1,024 elements | 1,192.1 | 328.7 | 3.63× faster |
| moveaxis | 16 × 64 | 2,011.0 | 554.0 | 3.63× faster |
| 2D vector subtraction | existing row, tuple as left operand | 429.5 | 118.3 | 3.63× faster |
| broadcast arrays | 3 elements | 919.0 | 253.0 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,640.0 | 1,550.0 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,860.0 | 510.0 | 3.65× faster |
| moveaxis | 1 × 3 | 2,027.5 | 555.0 | 3.65× faster |
| Array method: any | 1,024 elements | 884.0 | 241.5 | 3.66× faster |
| vecdot | 3 elements | 410.5 | 112.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| integer operator.matmul | 3 elements, int64 | 465.4 | 126.8 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,030.0 | 2,460.0 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,050.0 | 1,100.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 950.0 | 3.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| where | 3 elements | 509.6 | 137.5 | 3.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,710.0 | 1,270.0 | 3.71× faster |
| linspace: retstep=True | 512 samples | 3,230.0 | 870.0 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 600.0 | 3.72× faster |
| integer divide | 3 elements, int64 | 552.4 | 148.5 | 3.72× faster |
| integer operator.true divide | 3 elements, int64 | 549.9 | 147.7 | 3.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 550.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| deg2rad | 1,024 elements | 1,191.4 | 319.5 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 3,810.0 | 1,020.0 | 3.74× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 950.0 | 3.74× faster |
| diff | 1,024 elements | 1,647.5 | 440.5 | 3.74× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,748.5 | 467.5 | 3.74× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,310.0 | 350.0 | 3.74× faster |
| 3D vector addition | existing row, tuple as left operand | 446.8 | 119.2 | 3.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,395.0 | 1,970.0 | 3.75× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,770.0 | 1,270.0 | 3.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 424.3 | 112.5 | 3.77× faster |
| identity | 32 × 32 | 1,372.5 | 363.5 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 450.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| broadcast shapes | 1,024 elements | 886.5 | 234.5 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 950.5 | 3.79× faster |
| squared distance | 1,024 elements | 1,272.8 | 335.6 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| fromiter | 1,024 elements | 13,493.5 | 3,546.5 | 3.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,865.0 | 490.1 | 3.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 451.4 | 118.6 | 3.81× faster |
| ravel multi index | 3 elements | 613.0 | 161.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,050.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| linspace: dtype=int64 | 512 samples | 3,985.0 | 1,045.0 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,970.0 | 1,300.0 | 3.82× faster |
| 2D vector addition | existing row, tuple as left operand | 429.6 | 112.3 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,150.0 | 3.83× faster |
| hstack | 1,024 elements | 1,438.5 | 375.6 | 3.83× faster |
| meshgrid | two 32-element vectors | 8,037.0 | 2,096.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,650.0 | 950.0 | 3.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| where | 1,024 elements | 1,085.8 | 282.0 | 3.85× faster |
| radians | 1,024 elements | 1,176.1 | 305.3 | 3.85× faster |
| 2D vector addition | existing row, tuple as right operand | 430.5 | 111.7 | 3.85× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| integer true divide | 3 elements, int64 | 550.4 | 142.2 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 436.6 | 112.5 | 3.88× faster |
| Arguments: searchsorted right | 512 elements | 815.0 | 210.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.7 | 112.8 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.9 | 111.3 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.8 | 114.1 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| 3D vector subtraction | existing row, tuple as right operand | 456.4 | 116.5 | 3.92× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 370.0 | 3.92× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 370.0 | 3.92× faster |
| Arguments: var correction | 512 × 3, float64 | 15,220.0 | 3,880.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| broadcast shapes | 3 elements | 911.0 | 231.5 | 3.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| rollaxis | 16 × 64 | 501.5 | 126.5 | 3.96× faster |
| rad2deg | 1,024 elements | 1,183.7 | 298.3 | 3.97× faster |
| Output reuse: var | 512 × 3, float64 | 15,205.0 | 3,820.0 | 3.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,220.0 | 3,820.0 | 3.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,560.0 | 390.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 640.0 | 160.0 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 420.0 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 448.6 | 112.1 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,340.0 | 1,330.0 | 4.02× faster |
| rollaxis | 1 × 3 | 504.0 | 125.5 | 4.02× faster |
| 3D vector addition | existing row, tuple as right operand | 447.7 | 111.1 | 4.03× faster |
| isposinf | 1,024 elements | 1,379.0 | 341.5 | 4.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,850.0 | 1,200.0 | 4.04× faster |
| matmul | 1,024 elements | 888.6 | 219.8 | 4.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.5 | 117.5 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 770.0 | 190.0 | 4.05× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,360.0 | 1,320.0 | 4.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,150.0 | 4.09× faster |
| degrees | 1,024 elements | 1,198.7 | 292.7 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 460.8 | 112.5 | 4.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,980.0 | 970.0 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,231.0 | 2,966.5 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| integer true divide | 1,024 elements, int64 | 1,215.2 | 294.4 | 4.13× faster |
| Array method: all | 3 elements | 625.7 | 151.4 | 4.13× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,355.0 | 3,715.0 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,980.0 | 960.0 | 4.15× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,545.0 | 7,365.0 | 4.15× faster |
| diff | 3 elements | 1,451.0 | 349.5 | 4.15× faster |
| identity | 2 × 2 | 1,113.0 | 268.0 | 4.15× faster |
| expand dims | 3 elements | 1,189.0 | 286.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| integer divide | 1,024 elements, int64 | 1,291.7 | 308.9 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,800.0 | 430.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 1,300.0 | 4.19× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| repeat | 1,024 elements | 1,874.0 | 445.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,585.0 | 850.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,485.0 | 2,010.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,050.1 | 7,355.0 | 4.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 570.0 | 4.23× faster |
| unique: return index | 512 elements | 9,020.0 | 2,130.0 | 4.23× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,050.0 | 720.0 | 4.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,256.6 | 295.2 | 4.26× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,446.5 | 5,025.4 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,950.0 | 2,800.0 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,900.0 | 440.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| take | 3 elements | 690.0 | 159.5 | 4.33× faster |
| Array protocol: iter | 1,024 int64 elements | 21,492.5 | 4,965.5 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 850.0 | 4.35× faster |
| clip | 1,024 elements | 1,644.0 | 376.9 | 4.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,225.0 | 280.0 | 4.38× faster |
| linspace: endpoint=False | 512 samples | 2,845.0 | 650.0 | 4.38× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 995.0 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,735.0 | 6,310.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 200.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,460.0 | 1,012.0 | 4.41× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 190.0 | 4.42× faster |
| broadcast to | 3 elements | 1,635.0 | 369.0 | 4.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,720.0 | 1,065.0 | 4.43× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,050.0 | 460.0 | 4.46× faster |
| full like | 3 elements | 611.0 | 137.0 | 4.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,500.0 | 560.0 | 4.46× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 190.0 | 4.47× faster |
| zeros like: dtype=bool | 8 elements | 850.0 | 190.0 | 4.47× faster |
| ptp | 1,024 elements | 1,566.5 | 349.5 | 4.48× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 960.0 | 4.49× faster |
| expand dims | 1,024 elements | 1,189.0 | 264.5 | 4.50× faster |
| indices | 32 × 32 | 2,362.5 | 522.0 | 4.53× faster |
| operator.matmul | 3 elements | 432.5 | 95.5 | 4.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,425.0 | 6,270.0 | 4.53× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 850.0 | 4.59× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 340.0 | 4.62× faster |
| array split | 1,024 elements | 4,336.5 | 939.0 | 4.62× faster |
| 2D vector cross product | pre-existing rows | 334.2 | 72.2 | 4.63× faster |
| hypot | 1,024 elements | 4,327.8 | 929.4 | 4.66× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 3D vector dot product | pre-existing rows | 363.2 | 77.7 | 4.67× faster |
| vecdot | 1,024 elements | 855.5 | 182.5 | 4.69× faster |
| full | 3 elements | 479.5 | 102.0 | 4.70× faster |
| around | 1,024 elements | 911.0 | 193.5 | 4.71× faster |
| interp.unordered | 3 elements | 547.0 | 115.5 | 4.74× faster |
| interp | 1,024 elements | 3,272.0 | 690.0 | 4.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,671.0 | 350.0 | 4.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| distance | 1,024 elements | 1,896.3 | 395.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,470.0 | 510.0 | 4.84× faster |
| meshgrid | two 3-element vectors | 7,225.5 | 1,491.5 | 4.84× faster |
| round | 1,024 elements | 895.9 | 184.9 | 4.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,670.0 | 550.0 | 4.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,760.0 | 980.0 | 4.86× faster |
| Output reuse: take | 512 × 3, float64 | 2,040.0 | 420.0 | 4.86× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,250.0 | 1,080.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 160.0 | 4.88× faster |
| repeat | 3 elements | 646.0 | 132.5 | 4.88× faster |
| array split | 3 elements | 3,786.5 | 776.0 | 4.88× faster |
| argwhere | 1,024 elements | 3,613.5 | 738.4 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| split | 1,024 elements | 4,910.0 | 1,001.5 | 4.90× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 210.0 | 4.90× faster |
| prod | 1,024 elements | 2,188.5 | 446.0 | 4.91× faster |
| operator.matmul | 1,024 elements | 866.5 | 176.5 | 4.91× faster |
| dot | 3 elements | 377.2 | 76.8 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| inner | 3 elements | 457.0 | 91.5 | 4.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 220.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,510.0 | 500.0 | 5.02× faster |
| linalg.det | 32 × 32 | 6,726.6 | 1,336.4 | 5.03× faster |
| interp | 3 elements | 565.0 | 112.0 | 5.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 2,000.0 | 5.05× faster |
| dot | 1,024 elements | 790.7 | 156.5 | 5.05× faster |
| inner | 1,024 elements | 891.5 | 175.5 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,400.0 | 5.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,910.0 | 375.0 | 5.09× faster |
| split | 3 elements | 4,402.5 | 861.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| amax | 1,024 elements | 1,049.9 | 204.7 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| 2D vector dot product | pre-existing rows | 378.7 | 73.5 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,470.0 | 670.0 | 5.18× faster |
| array | 1,024 elements | 19,399.0 | 3,745.1 | 5.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Array method: mean | 1,024 elements | 1,602.0 | 307.0 | 5.22× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,602.5 | 307.0 | 5.22× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 490.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 320.0 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,025.0 | 1,710.0 | 5.28× faster |
| Output reuse: sum | 8 × 3, float64 | 1,325.0 | 250.0 | 5.30× faster |
| squared length | 1,024 elements | 818.4 | 154.4 | 5.30× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,010.0 | 190.0 | 5.32× faster |
| amin | 1,024 elements | 1,038.6 | 195.3 | 5.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 2,400.0 | 5.33× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| nonzero | 1,024 elements | 2,280.5 | 427.0 | 5.34× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 235.0 | 5.36× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,595.0 | 670.0 | 5.37× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,020.0 | 190.0 | 5.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| hstack | 3 elements | 906.8 | 166.4 | 5.45× faster |
| broadcast to | 1,024 elements | 2,173.0 | 398.0 | 5.46× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 280.0 | 5.46× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,890.0 | 345.0 | 5.48× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,180.0 | 580.0 | 5.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,910.0 | 530.0 | 5.49× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,269.9 | 1,320.0 | 5.51× faster |
| determinant | 32 × 32 | 6,500.0 | 1,179.5 | 5.51× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,020.0 | 185.0 | 5.51× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| squared length | 3 elements | 388.5 | 69.5 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,905.0 | 340.0 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| bincount | 1,024 elements | 1,268.0 | 225.0 | 5.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,550.0 | 800.0 | 5.69× faster |
| 3D vector squared length | pre-existing rows | 400.0 | 69.5 | 5.76× faster |
| 2D vector squared length | pre-existing rows | 407.0 | 70.4 | 5.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 700.0 | 5.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,845.0 | 3,070.0 | 5.81× faster |
| ones | 3 elements | 540.4 | 92.9 | 5.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,375.0 | 1,260.0 | 5.85× faster |
| Arguments: unique options | 512 elements | 16,610.0 | 2,830.0 | 5.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,890.0 | 1,850.0 | 5.89× faster |
| Array method: mean | 3 elements | 1,420.0 | 240.5 | 5.90× faster |
| isclose | 1,024 elements | 10,274.5 | 1,739.0 | 5.91× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| ravel multi index | 1,024 elements | 3,751.0 | 634.5 | 5.91× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 150.0 | 5.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 320.0 | 5.94× faster |
| zeros like | 1,024 elements | 925.7 | 155.8 | 5.94× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,230.0 | 880.0 | 5.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.0 | 1,700.0 | 5.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,065.0 | 515.0 | 5.95× faster |
| diagflat | 32 elements | 2,544.5 | 424.5 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,000.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,140.0 | 190.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,415.0 | 6.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,232.8 | 205.2 | 6.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,120.1 | 1,680.0 | 6.02× faster |
| argmin | 1,024 elements | 1,098.0 | 181.5 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| Output reuse: take | 8 × 3, float64 | 1,150.0 | 190.0 | 6.05× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| flatnonzero | 1,024 elements | 2,935.5 | 480.5 | 6.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,880.0 | 470.0 | 6.13× faster |
| Output reuse: any | 8 × 3, float64 | 1,350.0 | 220.0 | 6.14× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,400.0 | 2,500.0 | 6.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| unique: return index | 8 elements | 2,900.0 | 470.0 | 6.17× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,739.5 | 1,092.0 | 6.17× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,735.0 | 280.0 | 6.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,915.0 | 470.0 | 6.20× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,385.0 | 1,180.0 | 6.26× faster |
| around | 3 elements | 737.0 | 116.5 | 6.33× faster |
| linspace: dtype=int64 | 8 samples | 3,310.0 | 520.0 | 6.37× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,260.0 | 510.0 | 6.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 2,000.0 | 6.40× faster |
| sum | 1,024 elements | 1,121.1 | 173.6 | 6.46× faster |
| linspace: dtype=float64 | 8 samples | 2,860.0 | 440.0 | 6.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,375.0 | 210.0 | 6.55× faster |
| argmax | 3 elements | 771.5 | 117.5 | 6.57× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,720.0 | 1,175.0 | 6.57× faster |
| round | 3 elements | 676.7 | 102.4 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,900.0 | 6.63× faster |
| linspace | 1,024 elements | 3,158.3 | 473.8 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,370.0 | 205.0 | 6.68× faster |
| argmin | 3 elements | 782.0 | 117.0 | 6.68× faster |
| random.uniform | 3 elements | 1,093.0 | 163.5 | 6.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 1,000.0 | 6.75× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 390.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 260.0 | 6.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,800.0 | 6.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| allclose | 1,024 elements | 11,393.0 | 1,634.0 | 6.97× faster |
| searchsorted | 3 elements | 635.5 | 91.0 | 6.98× faster |
| linspace: dtype=bool | 8 samples | 3,095.0 | 440.0 | 7.03× faster |
| ones like | 3 elements | 812.5 | 113.0 | 7.19× faster |
| outer | 3 elements | 1,094.0 | 152.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,370.0 | 190.0 | 7.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,250.0 | 1,000.0 | 7.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| tile | 1,024 elements | 2,237.0 | 308.5 | 7.25× faster |
| zeros like | 3 elements | 678.9 | 93.5 | 7.26× faster |
| Arguments: interp period | 8 elements | 5,905.0 | 810.0 | 7.29× faster |
| argsort | 3 elements, non-monotonic | 915.0 | 125.5 | 7.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 31,680.1 | 4,310.0 | 7.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 31,550.1 | 4,275.0 | 7.38× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 330.0 | 7.39× faster |
| diagflat | 3 elements | 2,315.5 | 313.0 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 150.0 | 7.40× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,850.0 | 1,600.0 | 7.41× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,600.0 | 1,700.0 | 7.41× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 240.0 | 7.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 31,725.0 | 4,275.0 | 7.42× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,560.0 | 470.0 | 7.57× faster |
| ptp | 3 elements | 1,387.0 | 181.5 | 7.64× faster |
| isneginf | 3 elements | 832.5 | 108.5 | 7.67× faster |
| any | 3 elements | 1,212.0 | 154.0 | 7.87× faster |
| cumsum | 3 elements | 1,026.5 | 127.5 | 8.05× faster |
| squared distance | 3 elements | 620.7 | 77.0 | 8.06× faster |
| prod | 3 elements | 981.0 | 121.5 | 8.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 500.0 | 8.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,070.0 | 1,700.0 | 8.28× faster |
| 2D vector squared distance | pre-existing rows | 613.6 | 74.0 | 8.29× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 230.0 | 8.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 900.0 | 8.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,500.0 | 180.0 | 8.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,530.0 | 3,640.0 | 8.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,735.0 | 3,660.0 | 8.40× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 30,600.0 | 3,640.0 | 8.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 30,555.0 | 3,600.0 | 8.49× faster |
| amax | 3 elements | 931.2 | 109.3 | 8.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 31,530.0 | 3,690.0 | 8.54× faster |
| interp.unordered | 1,024 elements | 45,420.0 | 5,315.5 | 8.54× faster |
| 3D vector squared distance | pre-existing rows | 649.3 | 75.8 | 8.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| cumprod | 3 elements | 1,001.8 | 115.5 | 8.67× faster |
| sum | 3 elements | 950.8 | 109.6 | 8.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| indices | 2 × 2 | 1,686.5 | 192.0 | 8.78× faster |
| mean | 1,024 elements | 1,886.0 | 213.0 | 8.85× faster |
| amin | 3 elements | 945.8 | 106.4 | 8.89× faster |
| cross | 1,024 × 3 | 16,882.0 | 1,892.8 | 8.92× faster |
| var | 1,024 elements | 5,601.5 | 627.0 | 8.93× faster |
| std | 1,024 elements | 6,035.5 | 668.5 | 9.03× faster |
| 2D vector length (norm) | pre-existing rows | 759.9 | 83.9 | 9.06× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,995.0 | 220.0 | 9.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| any | 1,024 elements | 1,379.0 | 152.0 | 9.07× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,480.0 | 270.0 | 9.19× faster |
| 3D vector length (norm) | pre-existing rows | 770.1 | 83.8 | 9.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,480.0 | 265.0 | 9.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 520.0 | 9.44× faster |
| roll | 1,024 elements | 4,526.0 | 479.0 | 9.45× faster |
| 2D vector distance | pre-existing rows | 1,039.7 | 109.5 | 9.49× faster |
| sin | 1,024 elements | 3,959.9 | 413.1 | 9.59× faster |
| interp.periodic | 3 elements | 5,638.0 | 587.5 | 9.60× faster |
| Output reuse: mean | 8 × 3, float64 | 2,400.0 | 250.0 | 9.60× faster |
| linalg.norm | 3 elements | 761.6 | 79.2 | 9.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,750.0 | 700.0 | 9.64× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.0 | 180.0 | 9.67× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,845.0 | 190.0 | 9.71× faster |
| clip | 3 elements | 1,379.0 | 141.9 | 9.72× faster |
| isposinf | 3 elements | 1,045.5 | 106.5 | 9.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| 3D vector distance | pre-existing rows | 1,079.9 | 109.3 | 9.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| fabs | 1,024 elements | 2,162.0 | 216.0 | 10.01× faster |
| cos | 1,024 elements | 4,217.8 | 419.8 | 10.05× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,050.0 | 700.0 | 10.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,865.0 | 880.0 | 10.07× faster |
| distance | 3 elements | 1,079.5 | 106.9 | 10.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| tan | 1,024 elements | 4,597.3 | 451.2 | 10.19× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,884.5 | 563.5 | 10.44× faster |
| all | 3 elements | 1,168.2 | 111.6 | 10.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| Output reuse: all | 512 × 3, float64 | 5,040.0 | 480.0 | 10.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,400.0 | 700.0 | 10.57× faster |
| Output reuse: var | 8 × 3, float64 | 5,300.0 | 500.0 | 10.60× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,667.0 | 1,846.0 | 10.65× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,115.0 | 190.0 | 11.13× faster |
| linalg.det | 3 × 3 | 1,463.2 | 131.0 | 11.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,845.0 | 1,130.0 | 11.37× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 270.0 | 11.37× faster |
| mean | 3 elements | 1,707.0 | 147.5 | 11.57× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,790.0 | 240.0 | 11.62× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,335.0 | 1,652.5 | 11.70× faster |
| Output reuse: std | 8 × 3, float64 | 5,910.0 | 500.0 | 11.82× faster |
| determinant | 3 × 3 | 1,568.7 | 130.1 | 12.06× faster |
| linspace | 3 elements | 2,452.2 | 198.8 | 12.34× faster |
| nansum | 1,024 elements, finite/NaN | 4,389.5 | 353.5 | 12.42× faster |
| unique: return counts | 8 elements | 5,300.0 | 420.0 | 12.62× faster |
| Arguments: unique equal nan | 8 elements | 4,970.0 | 390.0 | 12.74× faster |
| normalize | 3 elements | 1,153.3 | 90.0 | 12.81× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,260.1 | 2,270.0 | 12.89× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,425.0 | 420.0 | 12.92× faster |
| 3D vector normalization | pre-existing rows | 1,183.5 | 91.5 | 12.93× faster |
| argwhere | 3 elements | 1,549.9 | 118.5 | 13.08× faster |
| 2D vector normalization | pre-existing rows | 1,242.1 | 93.3 | 13.31× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,235.0 | 2,245.0 | 13.47× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,215.0 | 590.0 | 13.92× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,250.0 | 650.0 | 14.23× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,940.0 | 555.0 | 14.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,740.0 | 400.0 | 14.35× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,900.0 | 2,280.0 | 14.43× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,985.0 | 2,070.0 | 14.49× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,930.0 | 2,060.0 | 14.53× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,625.0 | 2,240.0 | 14.56× faster |
| roll | 3 elements | 4,235.0 | 288.5 | 14.68× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 30,365.0 | 2,045.0 | 14.85× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,425.1 | 2,020.0 | 15.06× faster |
| nanmax | 3 elements, finite/NaN | 1,670.0 | 109.0 | 15.32× faster |
| Arguments: var correction | 8 × 3, float64 | 5,690.0 | 370.0 | 15.38× faster |
| tile | 3 elements | 1,979.5 | 128.5 | 15.40× faster |
| Array protocol: contains | 3 int64 elements | 1,063.1 | 68.0 | 15.63× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,760.0 | 360.0 | 16.00× faster |
| nanmin | 3 elements, finite/NaN | 1,696.0 | 106.0 | 16.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,980.0 | 370.0 | 16.16× faster |
| Arguments: std correction | 8 × 3, float64 | 6,010.0 | 350.0 | 17.17× faster |
| unique | 1,024 elements | 8,149.6 | 470.6 | 17.32× faster |
| Arguments: unique options | 8 elements | 10,630.0 | 590.0 | 18.02× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 28,165.0 | 1,535.0 | 18.35× faster |
| sum method: out | 512 × 4 × 3, float64 | 28,460.0 | 1,540.0 | 18.48× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,170.0 | 870.0 | 18.59× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,705.1 | 1,500.0 | 19.14× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,805.0 | 1,500.0 | 19.20× faster |
| nansum | 3 elements, finite/NaN | 2,373.5 | 108.0 | 21.98× faster |
| unique | 3 elements | 5,000.0 | 223.5 | 22.37× faster |
| random.randint | 3 elements | 4,852.0 | 213.5 | 22.73× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,470.0 | 680.0 | 28.63× faster |
| unique: axis=0, return counts | 512 × 2 | 136,695.1 | 4,570.1 | 29.91× faster |
| unique: axis=0, return index | 8 × 2 | 17,115.1 | 540.0 | 31.69× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,190.0 | 730.0 | 31.77× faster |
| std | 3 elements | 5,240.5 | 156.5 | 33.49× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,270.1 | 4,655.0 | 33.79× faster |
| isclose | 3 elements | 8,411.5 | 242.5 | 34.69× faster |
| unique: axis=0, return counts | 8 × 2 | 19,110.0 | 530.0 | 36.06× faster |
| unique: axis=0, return index | 512 × 2 | 149,725.1 | 4,100.0 | 36.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,414.9 | 5,065.0 | 37.79× faster |
| var | 3 elements | 4,829.0 | 113.5 | 42.55× faster |
| allclose | 3 elements | 9,535.0 | 146.5 | 65.09× faster |
| cross | 3 elements | 10,926.0 | 98.1 | 111.38× faster |
| 3D vector cross product | pre-existing rows | 11,369.5 | 95.0 | 119.68× faster |
| Array protocol: repr | 3 int64 elements | 12,960.5 | 106.4 | 121.81× faster |
| coplanar | 4 points | 21,446.5 | 53.5 | 400.87× faster |
| coplanar | 1,024 points | 695,123.9 | 978.0 | 710.76× faster |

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
