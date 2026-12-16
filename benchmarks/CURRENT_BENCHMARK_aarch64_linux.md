# nvarray full benchmark (aarch64, linux)

**2026-12-16 15:54 MST** · **4046 benchmark measurements** · **2023 NumPy comparisons**

nvarray faster than NumPy: **2014/2023**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.38× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| arcsinh **NumPy wins** | 3 elements | 254.5 | 527.0 | 2.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.7 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 56.3 | 56.3 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tobytes | 1,024 elements | 216.7 | 211.7 | 1.02× faster |
| Array method: tolist | 3 elements | 127.6 | 123.4 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,657.0 | 80,841.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,043.0 | 69,566.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,325.5 | 15,455.0 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,322.5 | 64,875.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 96.3 | 86.9 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,557.5 | 50,473.5 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 236.0 | 204.0 | 1.16× faster |
| Array method: reshape | 1,024 elements | 166.7 | 142.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,218.3 | 1,037.1 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 268.8 | 224.4 | 1.20× faster |
| Array method: transpose | 1,024 elements | 190.5 | 158.0 | 1.21× faster |
| Array method: transpose | 3 elements | 202.0 | 166.5 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 116.5 | 1.21× faster |
| zeros | 1,024 elements | 200.2 | 160.5 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 112.0 | 86.2 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,372.9 | 1,054.9 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| Array method: ravel | 3 elements | 113.6 | 86.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: reshape | 3 elements | 174.0 | 128.9 | 1.35× faster |
| empty | 1,024 elements | 141.7 | 103.8 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,970.0 | 9,425.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,200.0 | 9,520.0 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,725.0 | 9,855.0 | 1.39× faster |
| sqrt | 1,024 elements | 577.7 | 414.8 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| random.seed | seed value | 1,379.0 | 952.5 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,820.7 | 1,926.3 | 1.46× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,673.5 | 7,848.5 | 1.49× faster |
| nvarray | 1,024 elements | 214.5 | 144.2 | 1.49× faster |
| nvarray | 3 elements | 135.5 | 90.7 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| multiply | 1,024 elements | 434.7 | 286.4 | 1.52× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,598.5 | 1,050.5 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| integer subtract | 1,024 elements, int64 | 465.7 | 305.4 | 1.52× faster |
| empty | 3 elements | 125.1 | 82.0 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| greater equal | 1,024 elements | 408.0 | 265.1 | 1.54× faster |
| Array method: all | 1,024 elements | 781.1 | 507.3 | 1.54× faster |
| integer less | 1,024 elements, int64 | 401.1 | 260.2 | 1.54× faster |
| sqrt out | 512 elements | 480.0 | 310.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| less | 1,024 elements | 405.4 | 259.4 | 1.56× faster |
| iterable | 1,024 elements | 111.0 | 71.0 | 1.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,110.0 | 3,890.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 350.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| arctan | 1,024 elements | 3,434.5 | 2,181.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,150.0 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,120.0 | 3,870.0 | 1.58× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 600.0 | 1.58× faster |
| floor divide | 1,024 elements | 4,949.9 | 3,102.7 | 1.60× faster |
| zeros | 3 elements | 134.7 | 84.4 | 1.60× faster |
| iterable | 3 elements | 111.0 | 69.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 400.0 | 1.60× faster |
| equal | 1,024 elements | 404.3 | 252.4 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 399.7 | 248.9 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 634.3 | 394.3 | 1.61× faster |
| greater | 1,024 elements | 404.3 | 251.3 | 1.61× faster |
| integer less equal | 1,024 elements, int64 | 398.8 | 247.8 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 411.7 | 255.6 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 420.6 | 261.0 | 1.61× faster |
| isnan | 1,024 elements | 361.0 | 224.0 | 1.61× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 575.0 | 1.62× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,047.0 | 3,738.5 | 1.62× faster |
| Array method: flatten | 1,024 elements | 321.7 | 198.4 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 9,600.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| less equal | 1,024 elements | 402.3 | 247.5 | 1.63× faster |
| isinf | 1,024 elements | 363.0 | 223.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: multiply | 512 × 3, float64 | 655.0 | 400.0 | 1.64× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,600.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,486.9 | 1,496.9 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 415.8 | 249.5 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 503.9 | 301.4 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 415.0 | 248.2 | 1.67× faster |
| Array method: copy | 1,024 elements | 321.3 | 192.0 | 1.67× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,717.0 | 6,998.5 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 285.0 | 1.68× faster |
| array | 3 elements | 217.0 | 128.7 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 420.9 | 249.5 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| random.rand | 1,024 elements | 4,208.5 | 2,484.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.7 | 260.2 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| logical and | 1,024 elements | 749.3 | 438.8 | 1.71× faster |
| operator.xor | 1,024 elements | 480.7 | 281.4 | 1.71× faster |
| trunc | 3 elements | 246.0 | 144.0 | 1.71× faster |
| deg2rad | 3 elements | 230.7 | 134.8 | 1.71× faster |
| arcsinh | 1,024 elements | 6,867.5 | 4,012.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 490.0 | 1.71× faster |
| fabs | 3 elements | 237.5 | 138.0 | 1.72× faster |
| Output reuse: floor | 512 × 3, float64 | 465.0 | 270.0 | 1.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 550.0 | 1.73× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 220.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 629.0 | 360.7 | 1.74× faster |
| radians | 3 elements | 223.9 | 128.0 | 1.75× faster |
| Array method: copy | 3 elements | 167.6 | 95.8 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 320.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 410.0 | 1.76× faster |
| Output reuse: ceil | 512 × 3, float64 | 475.0 | 270.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 460.0 | 1.76× faster |
| integer not equal | 1,024 elements, int64 | 437.1 | 248.1 | 1.76× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| trunc | 1,024 elements | 390.5 | 221.5 | 1.76× faster |
| remainder | 3 elements | 264.8 | 149.9 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,960.0 | 1.77× faster |
| concatenate | 1,024 elements | 697.5 | 394.5 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 650.0 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 700.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| not equal | 1,024 elements | 441.1 | 248.7 | 1.77× faster |
| bitwise and | 1,024 elements | 495.4 | 279.2 | 1.77× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 494.3 | 278.5 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,370.0 | 770.0 | 1.78× faster |
| fromiter | 3 elements | 431.0 | 242.0 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 185.0 | 1.78× faster |
| mod | 3 elements | 257.0 | 143.7 | 1.79× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 521.0 | 291.1 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,140.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| integer operator.less | 1,024 elements, int64 | 447.8 | 248.5 | 1.80× faster |
| Array method: flatten | 3 elements | 181.5 | 100.6 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,220.0 | 1.80× faster |
| sinh | 3 elements | 251.0 | 139.0 | 1.81× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| subtract | 1,024 elements | 444.6 | 245.7 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| logical or | 1,024 elements | 745.4 | 409.8 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,329.2 | 2,375.4 | 1.82× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| copy | 1,024 elements | 459.0 | 251.5 | 1.83× faster |
| true divide | 1,024 elements | 463.8 | 254.1 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 2,530.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| exp | 1,024 elements | 3,162.5 | 1,724.5 | 1.83× faster |
| bitwise or | 1,024 elements | 509.6 | 277.2 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.8 | 247.9 | 1.84× faster |
| empty like | 3 elements | 205.5 | 111.5 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,150.0 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,700.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 5,450.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| divide | 1,024 elements | 461.9 | 248.6 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,600.0 | 860.0 | 1.86× faster |
| fmax | 1,024 elements | 452.5 | 243.0 | 1.86× faster |
| bitwise xor | 1,024 elements | 516.8 | 277.3 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 422.8 | 226.6 | 1.87× faster |
| logical not | 1,024 elements | 672.2 | 360.2 | 1.87× faster |
| fmin | 1,024 elements | 452.5 | 242.0 | 1.87× faster |
| rad2deg | 3 elements | 225.8 | 120.7 | 1.87× faster |
| true divide | 3 elements | 237.6 | 126.9 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| in-place bitwise xor | 3 elements | 750.0 | 400.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| ndim | 1,024 elements | 160.5 | 85.5 | 1.88× faster |
| Arguments: take clip | 512 × 3, float64 | 1,955.0 | 1,040.0 | 1.88× faster |
| ndim | 3 elements | 159.0 | 84.5 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| integer maximum | 1,024 elements, int64 | 436.2 | 230.8 | 1.89× faster |
| Output reuse: less equal | 512 × 3, float64 | 605.0 | 320.0 | 1.89× faster |
| degrees | 3 elements | 227.2 | 120.0 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 495.0 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,928.0 | 2,593.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 210.0 | 1.90× faster |
| minimum | 1,024 elements | 431.3 | 226.3 | 1.91× faster |
| frombuffer.writable | 3 elements | 183.0 | 96.0 | 1.91× faster |
| log1p | 3 elements | 247.0 | 129.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.0 | 2,800.0 | 1.91× faster |
| arcsin | 3 elements | 247.5 | 129.5 | 1.91× faster |
| divide | 3 elements | 240.8 | 125.8 | 1.91× faster |
| unique: return counts | 512 elements | 7,620.0 | 3,980.0 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 183.0 | 95.5 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| square | 1,024 elements | 396.0 | 206.0 | 1.92× faster |
| log10 | 3 elements | 248.0 | 129.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: expm1 | 8 × 3, float64 | 385.0 | 200.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| expm1 | 3 elements | 245.0 | 127.0 | 1.93× faster |
| Output reuse: sign | 512 × 3, float64 | 965.0 | 500.0 | 1.93× faster |
| Arguments: transpose axes | 8 × 3, float64 | 425.0 | 220.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| add | 1,024 elements | 453.3 | 231.8 | 1.96× faster |
| expm1 | 1,024 elements | 3,808.0 | 1,943.5 | 1.96× faster |
| concatenate | 3 elements | 413.5 | 211.0 | 1.96× faster |
| integer subtract | 3 elements, int64 | 242.0 | 123.2 | 1.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| arctan2 | 3 elements | 266.7 | 135.7 | 1.97× faster |
| integer add | 3 elements, int64 | 253.6 | 128.7 | 1.97× faster |
| floor divide | 3 elements | 251.9 | 127.6 | 1.97× faster |
| Output reuse: arccos | 8 × 3, float64 | 395.0 | 200.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,100.0 | 1.98× faster |
| arctan | 3 elements | 248.0 | 125.5 | 1.98× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 420.0 | 1.98× faster |
| fmin.different | 1,024 elements | 421.0 | 213.0 | 1.98× faster |
| logical xor | 3 elements | 249.4 | 125.8 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 575.0 | 1.98× faster |
| integer divmod | 3 elements, int64 | 540.5 | 272.6 | 1.98× faster |
| exp | 3 elements | 242.0 | 122.0 | 1.98× faster |
| log1p | 1,024 elements | 4,976.0 | 2,506.0 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,690.0 | 1.99× faster |
| log2 | 3 elements | 245.5 | 123.5 | 1.99× faster |
| column stack | 1,024 elements | 1,662.5 | 835.5 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 237.5 | 119.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 450.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.0 | 410.0 | 2.00× faster |
| operator.divmod | 3 elements | 596.4 | 297.9 | 2.00× faster |
| log | 3 elements | 245.0 | 122.0 | 2.01× faster |
| Output reuse: greater | 512 × 3, float64 | 625.0 | 310.0 | 2.02× faster |
| integer multiply | 3 elements, int64 | 251.7 | 124.8 | 2.02× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 360.0 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 377.3 | 185.8 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| Output reuse: trunc | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| Output reuse: invert | 8 × 3, int64 | 305.0 | 150.0 | 2.03× faster |
| Output reuse: power | 512 × 3, float64 | 10,115.0 | 4,970.0 | 2.04× faster |
| maximum | 1,024 elements | 438.5 | 215.4 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,700.0 | 2.04× faster |
| Output reuse: clip | 512 × 3, float64 | 1,920.0 | 940.0 | 2.04× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.0 | 185.0 | 2.04× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| sin | 3 elements | 219.0 | 106.8 | 2.05× faster |
| floor | 1,024 elements | 374.1 | 182.3 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| empty like | 1,024 elements | 232.5 | 113.0 | 2.06× faster |
| Array method: min | 1,024 elements | 457.0 | 222.1 | 2.06× faster |
| integer operator.add | 3 elements, int64 | 277.1 | 134.6 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: logical not | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| rint | 1,024 elements | 380.0 | 184.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Array method: max | 1,024 elements | 461.8 | 223.3 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| ceil | 1,024 elements | 376.8 | 181.8 | 2.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,450.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 4,136.0 | 1,991.4 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| signbit | 1,024 elements | 334.0 | 160.5 | 2.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,800.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| right shift | 3 elements | 245.2 | 117.6 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,800.0 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 384.0 | 183.7 | 2.09× faster |
| integer add | 1,024 elements, int64 | 481.9 | 230.0 | 2.10× faster |
| isfinite | 1,024 elements | 356.5 | 170.0 | 2.10× faster |
| sign | 1,024 elements | 701.8 | 334.6 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 681.5 | 324.5 | 2.10× faster |
| Array method: astype | 3 elements | 228.1 | 108.6 | 2.10× faster |
| isnan | 3 elements | 240.5 | 114.5 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,090.0 | 2.10× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 580.0 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 258.6 | 122.5 | 2.11× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,050.0 | 2.12× faster |
| rint | 3 elements | 231.0 | 109.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 241.6 | 114.0 | 2.12× faster |
| left shift | 3 elements | 255.7 | 120.6 | 2.12× faster |
| signbit | 3 elements | 236.5 | 111.5 | 2.12× faster |
| 2D vector component-wise division | pre-existing rows | 259.5 | 122.2 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.0 | 715.0 | 2.13× faster |
| negative | 1,024 elements | 367.4 | 172.8 | 2.13× faster |
| Output reuse: isinf | 8 × 3, float64 | 330.0 | 155.0 | 2.13× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: signbit | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| integer power | 3 elements, int64 | 243.4 | 114.0 | 2.14× faster |
| integer less | 3 elements, int64 | 249.9 | 117.0 | 2.14× faster |
| arccos | 3 elements | 222.5 | 103.9 | 2.14× faster |
| logical or | 3 elements | 259.3 | 120.9 | 2.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 680.0 | 2.15× faster |
| square | 3 elements | 238.5 | 111.0 | 2.15× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| greater equal | 3 elements | 248.4 | 115.3 | 2.15× faster |
| tan | 3 elements | 226.3 | 105.0 | 2.16× faster |
| isscalar | 1,024 elements | 534.0 | 247.5 | 2.16× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| copy | 3 elements | 313.5 | 145.0 | 2.16× faster |
| isscalar | 3 elements | 536.5 | 248.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.5 | 102.1 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 245.1 | 112.9 | 2.17× faster |
| bitwise xor | 3 elements | 253.4 | 116.7 | 2.17× faster |
| hypot | 3 elements | 247.7 | 114.0 | 2.17× faster |
| integer operator.multiply | 3 elements, int64 | 265.0 | 121.9 | 2.17× faster |
| operator.right shift | 1,024 elements | 560.3 | 257.5 | 2.18× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 280.0 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 220.0 | 2.18× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| integer operator.subtract | 3 elements, int64 | 275.5 | 125.6 | 2.19× faster |
| isinf | 3 elements | 246.0 | 112.0 | 2.20× faster |
| left shift | 1,024 elements | 503.1 | 228.9 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| absolute | 1,024 elements | 378.9 | 172.1 | 2.20× faster |
| cos | 3 elements | 220.1 | 99.7 | 2.21× faster |
| integer maximum | 3 elements, int64 | 239.1 | 108.3 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,500.0 | 2.21× faster |
| isfinite | 3 elements | 248.5 | 112.5 | 2.21× faster |
| integer minimum | 3 elements, int64 | 240.5 | 108.8 | 2.21× faster |
| integer not equal | 3 elements, int64 | 244.8 | 110.6 | 2.21× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 24,676.0 | 11,136.0 | 2.22× faster |
| Array method: astype | 1,024 elements | 463.6 | 208.9 | 2.22× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,000.0 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 450.0 | 2.22× faster |
| logical and | 3 elements | 246.7 | 110.9 | 2.22× faster |
| integer greater | 3 elements, int64 | 243.9 | 109.6 | 2.23× faster |
| size | 3 elements | 197.0 | 88.5 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 480.0 | 2.23× faster |
| copysign | 1,024 elements | 712.5 | 319.5 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| arcsin | 1,024 elements | 4,051.5 | 1,815.5 | 2.23× faster |
| integer less equal | 3 elements, int64 | 246.8 | 110.2 | 2.24× faster |
| abs | 1,024 elements | 385.9 | 172.3 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| vstack | 1,024 elements | 1,609.5 | 718.5 | 2.24× faster |
| size | 1,024 elements | 199.5 | 89.0 | 2.24× faster |
| minimum | 3 elements | 258.7 | 115.3 | 2.24× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,121.0 | 943.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 240.0 | 2.25× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,840.0 | 1,260.0 | 2.25× faster |
| invert | 3 elements | 214.0 | 94.9 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 249.7 | 110.7 | 2.26× faster |
| bitwise or | 3 elements | 251.3 | 111.2 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,150.0 | 9,800.0 | 2.26× faster |
| bitwise not | 3 elements | 213.3 | 94.3 | 2.26× faster |
| maximum | 3 elements | 245.7 | 108.6 | 2.26× faster |
| bitwise and | 3 elements | 254.5 | 112.4 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 4,900.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.0 | 4,700.0 | 2.27× faster |
| integer remainder | 3 elements, int64 | 243.6 | 107.4 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| not equal | 3 elements | 248.1 | 109.1 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,200.0 | 2.27× faster |
| integer negative | 3 elements, int64 | 226.9 | 99.6 | 2.28× faster |
| right shift | 1,024 elements | 571.7 | 250.7 | 2.28× faster |
| bincount | 3 elements | 242.0 | 106.0 | 2.28× faster |
| bitwise invert | 3 elements | 225.8 | 98.9 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place floor divide | 3 elements | 800.0 | 350.0 | 2.29× faster |
| in-place bitwise or | 3 elements | 800.0 | 350.0 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 269.4 | 117.8 | 2.29× faster |
| equal | 3 elements | 247.1 | 107.9 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,450.0 | 2.29× faster |
| sign | 3 elements | 231.6 | 101.0 | 2.29× faster |
| atleast 1d | 1,024 elements | 204.5 | 89.0 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 441.3 | 191.9 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.5 | 500.0 | 2.30× faster |
| integer equal | 3 elements, int64 | 255.0 | 110.8 | 2.30× faster |
| greater | 3 elements | 249.3 | 108.2 | 2.30× faster |
| copysign | 3 elements | 257.0 | 111.5 | 2.30× faster |
| column stack | 3 elements | 1,124.0 | 487.5 | 2.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,800.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| operator.left shift | 1,024 elements | 523.3 | 226.6 | 2.31× faster |
| atleast 1d | 3 elements | 205.0 | 88.5 | 2.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,090.0 | 470.0 | 2.32× faster |
| integer absolute | 3 elements, int64 | 214.1 | 92.3 | 2.32× faster |
| result type | 1,024 elements | 169.2 | 72.6 | 2.33× faster |
| less equal | 3 elements | 251.1 | 107.7 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| atleast 2d | 3 elements | 380.5 | 163.0 | 2.33× faster |
| integer abs | 3 elements, int64 | 227.0 | 97.2 | 2.34× faster |
| fmin | 3 elements | 267.5 | 114.5 | 2.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 4,710.0 | 2.34× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,640.0 | 2.35× faster |
| positive | 3 elements | 222.3 | 94.6 | 2.35× faster |
| operator.right shift | 3 elements | 264.4 | 112.5 | 2.35× faster |
| less | 3 elements | 254.1 | 108.1 | 2.35× faster |
| integer mod | 3 elements, int64 | 252.7 | 107.5 | 2.35× faster |
| integer operator.equal | 3 elements, int64 | 266.6 | 113.3 | 2.35× faster |
| atleast 2d | 1,024 elements | 383.0 | 162.5 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.power | 3 elements, int64 | 275.2 | 116.7 | 2.36× faster |
| unravel index | 3 elements | 503.5 | 213.5 | 2.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 195.0 | 2.36× faster |
| reshape | 1,024 elements | 505.0 | 214.0 | 2.36× faster |
| diag | 32 elements | 914.0 | 387.0 | 2.36× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 442.6 | 186.6 | 2.37× faster |
| fmax | 3 elements | 267.0 | 112.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| integer operator.less | 3 elements, int64 | 266.9 | 112.2 | 2.38× faster |
| nanmax | 1,024 elements, finite/NaN | 1,769.0 | 743.5 | 2.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,194.2 | 501.8 | 2.38× faster |
| result type | 3 elements | 165.7 | 69.6 | 2.38× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 430.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,700.0 | 2.39× faster |
| integer operator.greater | 3 elements, int64 | 264.2 | 110.6 | 2.39× faster |
| pow | 1,024 elements | 6,797.6 | 2,845.6 | 2.39× faster |
| integer positive | 3 elements, int64 | 215.5 | 90.2 | 2.39× faster |
| power | 1,024 elements | 6,827.9 | 2,854.4 | 2.39× faster |
| operator.divmod | 1,024 elements | 1,931.5 | 805.5 | 2.40× faster |
| arccos | 1,024 elements | 4,367.3 | 1,821.0 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| Array method: prod | 3 elements | 465.0 | 193.5 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| logical not | 3 elements | 218.1 | 90.4 | 2.41× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 650.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.4 | 111.0 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| operator.xor | 3 elements | 266.8 | 109.5 | 2.44× faster |
| searchsorted | 1,024 elements | 9,150.0 | 3,755.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,750.0 | 4,000.0 | 2.44× faster |
| 3D vector absolute value | pre-existing rows | 217.0 | 89.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 8,200.0 | 2.44× faster |
| operator.floordiv | 3 elements | 273.8 | 112.2 | 2.44× faster |
| integer abs | 1,024 elements, int64 | 442.0 | 181.1 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,595.0 | 1,470.0 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 457.9 | 186.7 | 2.45× faster |
| operator.left shift | 3 elements | 280.5 | 114.3 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 330.0 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 274.9 | 111.8 | 2.46× faster |
| Output reuse: power | 8 × 3, float64 | 615.0 | 250.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| negative | 3 elements | 230.2 | 93.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| nanmin | 1,024 elements, finite/NaN | 1,784.0 | 723.0 | 2.47× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 757.0 | 306.5 | 2.47× faster |
| integer operator.add | 1,024 elements, int64 | 509.6 | 206.2 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,200.0 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,050.0 | 2.48× faster |
| Output reuse: hypot | 8 × 3, float64 | 520.0 | 210.0 | 2.48× faster |
| absolute | 3 elements | 218.9 | 88.3 | 2.48× faster |
| divmod | 1,024 elements | 5,453.8 | 2,196.5 | 2.48× faster |
| vstack | 3 elements | 1,232.0 | 496.0 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 278.3 | 112.0 | 2.48× faster |
| 2D vector absolute value | pre-existing rows | 219.2 | 88.1 | 2.49× faster |
| sqrt | 3 elements | 222.3 | 89.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,250.0 | 4,100.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| integer operator.greater equal | 3 elements, int64 | 280.6 | 112.2 | 2.50× faster |
| floor | 3 elements | 218.9 | 87.3 | 2.51× faster |
| around.decimals | 1,024 elements | 2,151.5 | 858.0 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 610.0 | 2.51× faster |
| frombuffer | 3 elements | 219.5 | 87.5 | 2.51× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,380.0 | 550.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 310.0 | 2.52× faster |
| reshape | 3 elements | 497.0 | 197.5 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 2,900.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| log2 | 1,024 elements | 3,606.5 | 1,429.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,085.0 | 2.53× faster |
| Array method: max | 3 elements | 371.8 | 146.8 | 2.53× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,833.0 | 4,669.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 4,200.0 | 2.54× faster |
| operator.floordiv | 1,024 elements | 1,209.8 | 477.1 | 2.54× faster |
| frombuffer | 1,024 elements | 222.0 | 87.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 233.6 | 92.0 | 2.54× faster |
| power | 3 elements | 258.5 | 101.8 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| diag | 3 elements | 741.0 | 291.5 | 2.54× faster |
| integer operator.bitwise or | 3 elements, int64 | 280.5 | 110.3 | 2.54× faster |
| unravel index | 1,024 elements | 1,790.0 | 703.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| bitwise not | 1,024 elements | 446.5 | 175.4 | 2.55× faster |
| round.decimals | 1,024 elements | 2,184.0 | 857.0 | 2.55× faster |
| bool | scalar 3 | 183.5 | 72.0 | 2.55× faster |
| pow | 3 elements | 260.7 | 102.2 | 2.55× faster |
| integer divmod | 1,024 elements, int64 | 1,938.1 | 759.4 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| arange | 3 elements | 273.2 | 106.8 | 2.56× faster |
| log | 1,024 elements | 3,661.0 | 1,429.5 | 2.56× faster |
| Array method: min | 3 elements | 355.1 | 138.6 | 2.56× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,060.0 | 2.57× faster |
| full | 1,024 elements | 720.5 | 280.5 | 2.57× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,865.1 | 3,060.0 | 2.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,830.0 | 1,100.0 | 2.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,055.0 | 410.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 6,960.0 | 2,690.0 | 2.59× faster |
| bitwise invert | 1,024 elements | 448.0 | 173.1 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 246.9 | 95.3 | 2.59× faster |
| nonzero | 3 elements | 434.5 | 167.5 | 2.59× faster |
| array equiv | 1,024 elements | 1,314.0 | 506.5 | 2.59× faster |
| bool | scalar 1,024 | 185.5 | 71.5 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| round.decimals | 3 elements | 1,586.0 | 609.5 | 2.60× faster |
| arctan2 | 1,024 elements | 8,386.0 | 3,217.4 | 2.61× faster |
| invert | 1,024 elements | 453.0 | 173.7 | 2.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,150.0 | 2.61× faster |
| ceil | 3 elements | 226.7 | 86.9 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| integer operator.absolute | 1,024 elements, int64 | 463.8 | 177.4 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| add | 3 elements | 243.5 | 92.9 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,050.0 | 400.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,150.0 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 235.6 | 89.7 | 2.63× faster |
| abs | 3 elements | 230.9 | 87.9 | 2.63× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 175.0 | 2.63× faster |
| shape | 3 elements | 181.5 | 69.0 | 2.63× faster |
| shape | 1,024 elements | 181.5 | 69.0 | 2.63× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 285.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,100.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,220.0 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| Array method: any | 3 elements | 721.0 | 272.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,900.0 | 2.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 4,150.0 | 1,560.0 | 2.66× faster |
| transpose | 16 × 64 | 311.5 | 117.0 | 2.66× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,748.5 | 4,412.0 | 2.66× faster |
| sinh | 1,024 elements | 6,406.5 | 2,404.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,800.0 | 4,800.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,485.0 | 930.0 | 2.67× faster |
| 3D vector unary plus | pre-existing rows | 235.5 | 88.0 | 2.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,800.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 4,400.0 | 2.68× faster |
| transpose | 1 × 3 | 312.5 | 116.5 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 4,100.0 | 2.68× faster |
| around.decimals | 3 elements | 1,623.5 | 604.5 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,750.0 | 4,000.0 | 2.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 800.0 | 2.69× faster |
| integer operator.positive | 3 elements, int64 | 233.4 | 86.8 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,350.0 | 500.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,350.0 | 500.0 | 2.70× faster |
| diagonal | 1 × 3 | 503.0 | 186.0 | 2.70× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,150.0 | 2,640.0 | 2.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 284.5 | 105.0 | 2.71× faster |
| multiply | 3 elements | 245.0 | 90.4 | 2.71× faster |
| sin out | 512 elements | 2,250.0 | 830.0 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,980.0 | 730.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,950.0 | 4,400.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| eye | 2 × 2 | 745.5 | 273.5 | 2.73× faster |
| subtract | 3 elements | 242.9 | 89.1 | 2.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 150.0 | 2.73× faster |
| integer operator.invert | 1,024 elements, int64 | 482.0 | 176.3 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,560.0 | 2.74× faster |
| diagonal | 32 × 32 | 507.0 | 185.0 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,180.0 | 430.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D vector unary plus | pre-existing rows | 239.4 | 87.0 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.0 | 690.0 | 2.75× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 450.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,350.0 | 2.76× faster |
| array equal | 1,024 elements | 1,131.5 | 410.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 820.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 780.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| Output reuse: greater | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| outer | 1,024 elements | 6,355.5 | 2,277.5 | 2.79× faster |
| eye | 32 × 32 | 1,012.5 | 362.0 | 2.80× faster |
| full like | 1,024 elements | 858.0 | 306.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 295.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 3,600.0 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 4,350.0 | 2.83× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,160.0 | 410.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 1,030.0 | 2.83× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 155.0 | 2.84× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,195.0 | 420.0 | 2.85× faster |
| 3D vector negation | pre-existing rows | 246.4 | 86.6 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| Arguments: index range | 512 × 3, float64 | 18,005.0 | 6,320.0 | 2.85× faster |
| fmin.different | 3 elements | 238.0 | 83.5 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 4,350.0 | 2.85× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 740.0 | 2.85× faster |
| 2D vector negation | pre-existing rows | 245.8 | 86.2 | 2.85× faster |
| count nonzero | 3 elements | 221.0 | 77.5 | 2.85× faster |
| array equiv | 3 elements | 1,047.0 | 367.0 | 2.85× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,170.0 | 410.0 | 2.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| normalize | 1,024 elements | 1,847.3 | 645.6 | 2.86× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 290.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 835.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| ones | 1,024 elements | 791.3 | 275.7 | 2.87× faster |
| 3D vector addition | pre-existing rows | 266.4 | 92.7 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,150.0 | 400.0 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 4,100.0 | 2.88× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,400.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D vector addition | pre-existing rows | 265.7 | 91.7 | 2.90× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,407.0 | 485.2 | 2.90× faster |
| Output reuse: not equal | 8 × 3, float64 | 465.0 | 160.0 | 2.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,500.0 | 3,950.0 | 2.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,140.0 | 1,420.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| take | 1,024 elements | 1,324.0 | 453.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 280.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,300.0 | 2.93× faster |
| Arguments: interp period | 512 elements | 9,605.0 | 3,270.0 | 2.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,350.0 | 4,200.0 | 2.94× faster |
| all | 1,024 elements | 1,333.5 | 453.1 | 2.94× faster |
| flip | 3 elements | 347.5 | 118.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,450.0 | 2.96× faster |
| logical xor | 1,024 elements | 854.8 | 286.7 | 2.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.0 | 660.0 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,950.5 | 4,000.0 | 2.99× faster |
| flip | 1,024 elements | 350.0 | 117.0 | 2.99× faster |
| divmod | 3 elements | 541.9 | 181.1 | 2.99× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 3,500.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,300.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| intp | scalar 1,024 | 210.0 | 70.0 | 3.00× faster |
| 3D vector subtraction | pre-existing rows | 266.4 | 88.2 | 3.02× faster |
| squeeze | 1 × 3 | 228.5 | 75.5 | 3.03× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,500.0 | 3.03× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.6 | 87.6 | 3.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 383.2 | 126.2 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,000.0 | 5,250.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 5,250.0 | 3.05× faster |
| int64 | scalar 3 | 215.0 | 70.5 | 3.05× faster |
| 2D vector subtraction | pre-existing rows | 266.3 | 87.3 | 3.05× faster |
| trace | 32 × 32 | 835.5 | 273.5 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 690.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 460.0 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,250.0 | 3.07× faster |
| frombuffer.offset | 1,024 elements | 413.0 | 134.5 | 3.07× faster |
| int64 | scalar 1,024 | 215.0 | 70.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| Output reuse: right shift | 8 × 3, int64 | 495.0 | 160.0 | 3.09× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.9 | 85.6 | 3.09× faster |
| frombuffer.offset | 3 elements | 414.0 | 133.5 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| intp | scalar 3 | 218.0 | 70.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 5,100.0 | 3.12× faster |
| random.randint | 1,024 elements | 8,922.5 | 2,858.5 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| sort | 3 elements, non-monotonic | 590.0 | 188.0 | 3.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 750.0 | 3.14× faster |
| array equal | 3 elements | 859.0 | 273.5 | 3.14× faster |
| in-place mod | 1,024 elements | 2,200.0 | 700.0 | 3.14× faster |
| fliplr | 3 elements | 278.5 | 88.5 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,250.0 | 1,350.0 | 3.15× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 530.0 | 3.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 505.0 | 160.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,150.5 | 4,800.0 | 3.16× faster |
| arange | 1,024 elements | 629.4 | 199.1 | 3.16× faster |
| trace | 1 × 3 | 751.0 | 237.5 | 3.16× faster |
| Array method: sum | 1,024 elements | 532.5 | 168.4 | 3.16× faster |
| stack | 1,024 elements | 1,905.7 | 602.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,050.0 | 3.17× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,849.0 | 583.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| fliplr | 1,024 elements | 278.0 | 87.5 | 3.18× faster |
| positive | 1,024 elements | 636.2 | 199.8 | 3.18× faster |
| Output reuse: sum | 512 × 3, float64 | 5,460.0 | 1,710.0 | 3.19× faster |
| integer pow | 1,024 elements, int64 | 1,486.1 | 465.4 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 5,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| count nonzero | 1,024 elements | 511.5 | 159.5 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,750.0 | 2,100.0 | 3.21× faster |
| isneginf | 1,024 elements | 1,122.5 | 349.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,600.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 400.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,940.0 | 600.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,700.0 | 3.23× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 745.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| integer power | 1,024 elements, int64 | 1,495.7 | 459.7 | 3.25× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,280.0 | 700.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| Array protocol: iter | 3 int64 elements | 441.0 | 134.5 | 3.28× faster |
| matmul | 3 elements | 453.3 | 138.2 | 3.28× faster |
| random.rand | 3 elements | 456.0 | 139.0 | 3.28× faster |
| flatnonzero | 3 elements | 768.5 | 233.5 | 3.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,420.0 | 4,980.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,950.0 | 1,500.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| Array method: any | 1,024 elements | 890.0 | 269.0 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| integer operator.power | 1,024 elements, int64 | 1,582.6 | 476.6 | 3.32× faster |
| cumprod | 1,024 elements | 4,379.0 | 1,318.7 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,300.0 | 4,900.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| diff | 1,024 elements | 1,568.0 | 470.0 | 3.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,090.0 | 2,110.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| broadcast arrays | 1,024 elements | 925.5 | 275.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| Array method: sum | 3 elements | 352.4 | 104.6 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| meshgrid | two 32-element vectors | 7,788.0 | 2,300.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,050.0 | 3.39× faster |
| integer mod | 1,024 elements, int64 | 1,633.8 | 481.6 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| broadcast arrays | 3 elements | 937.0 | 275.0 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,220.0 | 3.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,105.0 | 4,720.0 | 3.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 290.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,815.5 | 529.0 | 3.43× faster |
| argmax | 1,024 elements | 1,048.5 | 305.0 | 3.44× faster |
| Array protocol: repr | 1,024 int64 elements | 18,553.0 | 5,395.5 | 3.44× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 950.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| integer remainder | 1,024 elements, int64 | 1,634.6 | 473.2 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 440.0 | 3.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 625.0 | 3.46× faster |
| remainder | 1,024 elements | 4,923.1 | 1,423.9 | 3.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,150.0 | 1,200.0 | 3.46× faster |
| diff | 3 elements | 1,355.0 | 391.0 | 3.47× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 550.0 | 3.47× faster |
| moveaxis | 1 × 3 | 2,034.5 | 585.5 | 3.47× faster |
| log10 | 1,024 elements | 5,256.5 | 1,507.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 280.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 220.0 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 640.0 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,100.0 | 2,300.0 | 3.52× faster |
| Arguments: std correction | 512 × 3, float64 | 16,610.0 | 4,715.0 | 3.52× faster |
| ix  | 1,024 elements | 1,663.2 | 471.8 | 3.53× faster |
| Output reuse: std | 512 × 3, float64 | 17,195.0 | 4,875.0 | 3.53× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,696.0 | 478.8 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,200.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 310.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 1,000.0 | 3.55× faster |
| stack | 3 elements | 1,362.9 | 383.4 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| fromiter | 1,024 elements | 13,519.0 | 3,793.5 | 3.56× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 1,400.0 | 3.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,150.0 | 3.57× faster |
| moveaxis | 16 × 64 | 2,082.5 | 584.0 | 3.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 530.0 | 3.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 530.0 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.3 | 142.8 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,850.0 | 3.57× faster |
| identity | 32 × 32 | 1,427.5 | 400.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.1 | 220.0 | 3.59× faster |
| mod | 1,024 elements | 4,893.8 | 1,359.7 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| Output reuse: round | 512 × 3, float64 | 1,010.0 | 280.0 | 3.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| ones like | 1,024 elements | 1,030.5 | 283.5 | 3.63× faster |
| ravel multi index | 3 elements | 623.5 | 171.5 | 3.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 560.0 | 3.64× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 350.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 900.0 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 512.3 | 139.1 | 3.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 950.0 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 499.8 | 135.5 | 3.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 200.0 | 3.70× faster |
| vecdot | 3 elements | 404.5 | 109.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 505.0 | 136.0 | 3.71× faster |
| 2D vector addition | indexed row, tuple as left operand | 506.9 | 136.3 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.5 | 136.3 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 536.0 | 143.9 | 3.72× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,658.0 | 1,250.5 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 509.3 | 136.7 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 550.0 | 3.73× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 295.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,150.0 | 3.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,910.0 | 1,580.0 | 3.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 240.0 | 3.75× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 480.0 | 3.75× faster |
| take | 3 elements | 672.0 | 179.0 | 3.75× faster |
| Arguments: ones like shape | 8 × 3, float64 | 920.0 | 245.0 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.2 | 132.7 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.8 | 138.7 | 3.76× faster |
| where | 3 elements | 505.9 | 134.3 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 450.0 | 3.78× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.5 | 135.0 | 3.78× faster |
| ix  | 3 elements | 1,687.2 | 445.2 | 3.79× faster |
| rollaxis | 16 × 64 | 493.5 | 130.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| linspace: retstep=True | 512 samples | 3,040.1 | 800.0 | 3.80× faster |
| broadcast shapes | 1,024 elements | 896.0 | 235.5 | 3.80× faster |
| identity | 2 × 2 | 1,137.0 | 298.5 | 3.81× faster |
| 3D vector addition | indexed row, tuple as right operand | 520.6 | 136.6 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 521.4 | 136.7 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 522.3 | 136.9 | 3.82× faster |
| integer operator.matmul | 3 elements, int64 | 450.2 | 117.6 | 3.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,230.0 | 580.0 | 3.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| Array method: mean | 3 elements | 1,475.0 | 383.5 | 3.85× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.6 | 137.6 | 3.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 450.0 | 3.87× faster |
| rollaxis | 1 × 3 | 499.0 | 129.0 | 3.87× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,520.0 | 2,460.0 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.4 | 133.9 | 3.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,570.0 | 920.0 | 3.88× faster |
| where | 1,024 elements | 1,115.0 | 287.0 | 3.89× faster |
| radians | 1,024 elements | 1,184.4 | 304.7 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 540.0 | 3.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 585.0 | 150.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,200.0 | 3.92× faster |
| broadcast shapes | 3 elements | 913.5 | 233.0 | 3.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| linspace: dtype=bool | 512 samples | 3,615.0 | 920.0 | 3.93× faster |
| linalg.norm | 1,024 elements | 1,240.6 | 315.4 | 3.93× faster |
| squared distance | 1,024 elements | 1,311.8 | 331.9 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,000.0 | 1,770.0 | 3.95× faster |
| isposinf | 1,024 elements | 1,383.0 | 349.5 | 3.96× faster |
| Output reuse: mean | 512 × 3, float64 | 6,770.0 | 1,710.0 | 3.96× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 390.0 | 3.97× faster |
| broadcast to | 1,024 elements | 1,576.0 | 396.5 | 3.97× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 425.0 | 3.98× faster |
| hstack | 1,024 elements | 1,366.0 | 343.5 | 3.98× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.6 | 105.0 | 3.98× faster |
| array split | 1,024 elements | 4,428.5 | 1,111.0 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| linspace: dtype=int64 | 512 samples | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,255.0 | 7,285.0 | 4.02× faster |
| deg2rad | 1,024 elements | 1,239.9 | 308.3 | 4.02× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,228.0 | 3,016.0 | 4.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 430.7 | 106.0 | 4.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,550.0 | 870.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,240.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,060.1 | 1,240.0 | 4.08× faster |
| expand dims | 1,024 elements | 1,176.0 | 287.0 | 4.10× faster |
| broadcast to | 3 elements | 1,584.0 | 386.5 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,300.0 | 3,000.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.1 | 104.9 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 950.0 | 4.11× faster |
| repeat | 1,024 elements | 1,872.0 | 455.5 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 436.0 | 105.8 | 4.12× faster |
| integer divide | 1,024 elements, int64 | 1,211.2 | 293.9 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| ptp | 1,024 elements | 1,545.5 | 374.0 | 4.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 750.0 | 4.13× faster |
| Array protocol: iter | 1,024 int64 elements | 21,727.0 | 5,245.1 | 4.14× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,877.5 | 453.0 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 439.2 | 105.7 | 4.16× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,187.5 | 14,686.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,500.0 | 3,000.0 | 4.17× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 427.7 | 102.5 | 4.17× faster |
| degrees | 1,024 elements | 1,190.3 | 285.2 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| 3D vector addition | existing row, tuple as right operand | 447.5 | 106.9 | 4.19× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,200.0 | 6,970.0 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 445.2 | 106.1 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| expand dims | 3 elements | 1,205.5 | 286.0 | 4.22× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 310.0 | 4.23× faster |
| integer divide | 3 elements, int64 | 545.9 | 129.1 | 4.23× faster |
| rad2deg | 1,024 elements | 1,249.2 | 295.2 | 4.23× faster |
| integer true divide | 3 elements, int64 | 549.9 | 129.5 | 4.25× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,347.0 | 5,260.6 | 4.25× faster |
| Array method: all | 3 elements | 643.0 | 151.3 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 452.8 | 106.5 | 4.25× faster |
| full like | 3 elements | 604.5 | 142.0 | 4.26× faster |
| Output reuse: amax | 512 × 3, float64 | 8,525.0 | 2,000.0 | 4.26× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.4 | 105.8 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.4 | 106.2 | 4.27× faster |
| integer true divide | 1,024 elements, int64 | 1,214.4 | 284.1 | 4.27× faster |
| 3D vector addition | existing row, tuple as left operand | 455.2 | 106.4 | 4.28× faster |
| integer operator.true divide | 3 elements, int64 | 564.0 | 131.6 | 4.29× faster |
| unique: return index | 512 elements | 9,010.0 | 2,100.0 | 4.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,995.0 | 930.0 | 4.30× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,000.0 | 930.0 | 4.30× faster |
| matmul | 1,024 elements | 934.6 | 216.9 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as right operand | 455.6 | 105.5 | 4.32× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.8 | 102.5 | 4.32× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,860.0 | 430.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| cumsum | 1,024 elements | 4,429.5 | 1,017.5 | 4.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| full | 3 elements | 495.0 | 112.5 | 4.40× faster |
| 2D vector addition | existing row, tuple as left operand | 463.7 | 105.3 | 4.40× faster |
| indices | 32 × 32 | 2,407.0 | 546.5 | 4.40× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.0 | 390.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| meshgrid | two 3-element vectors | 7,213.5 | 1,628.0 | 4.43× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| array split | 3 elements | 3,835.0 | 861.0 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as left operand | 471.7 | 105.8 | 4.46× faster |
| split | 1,024 elements | 4,909.5 | 1,098.0 | 4.47× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 630.0 | 4.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| around | 1,024 elements | 909.5 | 201.5 | 4.51× faster |
| 3D vector dot product | pre-existing rows | 350.1 | 77.5 | 4.52× faster |
| operator.matmul | 3 elements | 436.5 | 96.5 | 4.52× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,271.6 | 280.0 | 4.54× faster |
| repeat | 3 elements | 634.0 | 139.5 | 4.54× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,005.0 | 660.0 | 4.55× faster |
| interp.unordered | 3 elements | 576.0 | 126.5 | 4.55× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,270.0 | 3,570.0 | 4.56× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 390.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 420.0 | 4.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 850.0 | 4.59× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 170.0 | 4.59× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 170.0 | 4.59× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 180.0 | 4.61× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,160.0 | 5,890.0 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,190.0 | 5,650.0 | 4.64× faster |
| Output reuse: stack | 512 × 3, float64 | 5,015.0 | 1,080.0 | 4.64× faster |
| clip | 1,024 elements | 1,710.9 | 367.9 | 4.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,470.0 | 530.0 | 4.66× faster |
| hypot | 1,024 elements | 4,208.0 | 902.1 | 4.66× faster |
| 2D vector cross product | pre-existing rows | 337.5 | 72.3 | 4.67× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,580.0 | 980.0 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 335.0 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| split | 3 elements | 4,421.0 | 942.5 | 4.69× faster |
| vecdot | 1,024 elements | 845.0 | 180.0 | 4.69× faster |
| interp | 1,024 elements | 3,436.5 | 731.0 | 4.70× faster |
| 2D vector dot product | pre-existing rows | 359.8 | 76.4 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| dot | 3 elements | 361.3 | 76.6 | 4.72× faster |
| Output reuse: take | 512 × 3, float64 | 2,100.0 | 445.0 | 4.72× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,556.0 | 328.5 | 4.74× faster |
| Output reuse: prod | 512 × 3, float64 | 4,525.0 | 955.0 | 4.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: var | 512 × 3, float64 | 16,650.0 | 3,490.0 | 4.77× faster |
| Arguments: var correction | 512 × 3, float64 | 16,135.0 | 3,355.1 | 4.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 800.0 | 4.81× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,130.0 | 3,340.0 | 4.83× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,490.0 | 1,130.0 | 4.86× faster |
| distance | 1,024 elements | 1,722.3 | 353.7 | 4.87× faster |
| argwhere | 1,024 elements | 3,595.0 | 736.9 | 4.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,050.0 | 1,030.0 | 4.90× faster |
| round | 1,024 elements | 890.1 | 181.5 | 4.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 1,900.0 | 4.92× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,350.0 | 2,300.0 | 4.93× faster |
| Output reuse: round | 8 × 3, float64 | 745.0 | 150.0 | 4.97× faster |
| operator.matmul | 1,024 elements | 870.0 | 175.0 | 4.97× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,950.0 | 2,200.0 | 4.98× faster |
| inner | 3 elements | 455.5 | 91.5 | 4.98× faster |
| interp | 3 elements | 599.0 | 120.0 | 4.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 190.0 | 5.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 470.0 | 5.02× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,910.0 | 380.0 | 5.03× faster |
| prod | 1,024 elements | 2,235.5 | 444.0 | 5.03× faster |
| inner | 1,024 elements | 886.5 | 176.0 | 5.04× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 220.0 | 5.05× faster |
| array | 1,024 elements | 18,510.0 | 3,643.0 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,400.0 | 5.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 500.0 | 5.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 1,400.0 | 5.14× faster |
| nonzero | 1,024 elements | 2,258.0 | 439.0 | 5.14× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 450.0 | 5.16× faster |
| squared length | 1,024 elements | 814.7 | 158.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 190.0 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,200.0 | 5.17× faster |
| bincount | 1,024 elements | 1,241.0 | 239.0 | 5.19× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,990.0 | 960.0 | 5.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,775.0 | 340.0 | 5.22× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,050.0 | 2,300.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| dot | 1,024 elements | 818.4 | 155.8 | 5.25× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,630.0 | 500.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,005.0 | 1,710.0 | 5.27× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,060.0 | 960.0 | 5.27× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,810.0 | 1,480.0 | 5.28× faster |
| flatnonzero | 1,024 elements | 2,632.0 | 498.5 | 5.28× faster |
| determinant | 32 × 32 | 6,232.9 | 1,174.7 | 5.31× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,275.0 | 240.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| amax | 1,024 elements | 1,020.0 | 188.3 | 5.42× faster |
| squared length | 3 elements | 393.1 | 72.5 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 800.0 | 5.44× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,855.0 | 340.0 | 5.46× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 340.0 | 5.47× faster |
| Output reuse: sum | 8 × 3, float64 | 1,315.0 | 240.0 | 5.48× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,693.0 | 1,221.5 | 5.48× faster |
| 3D vector squared length | pre-existing rows | 381.9 | 69.6 | 5.49× faster |
| amin | 1,024 elements | 1,032.2 | 186.6 | 5.53× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,155.0 | 570.0 | 5.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 590.0 | 5.54× faster |
| linalg.det | 32 × 32 | 6,473.7 | 1,167.8 | 5.54× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| 2D vector squared length | pre-existing rows | 382.1 | 68.7 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 290.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,620.0 | 465.0 | 5.63× faster |
| diagflat | 32 elements | 2,495.0 | 442.5 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 1,700.0 | 5.65× faster |
| Arguments: unique options | 512 elements | 16,505.0 | 2,920.0 | 5.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,890.0 | 510.0 | 5.67× faster |
| Array protocol: contains | 1,024 int64 elements | 1,176.6 | 207.0 | 5.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 500.0 | 5.70× faster |
| Output reuse: prod | 8 × 3, float64 | 1,255.0 | 220.0 | 5.70× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 175.0 | 5.71× faster |
| Array method: mean | 1,024 elements | 2,057.5 | 357.5 | 5.76× faster |
| argmin | 1,024 elements | 1,062.0 | 184.5 | 5.76× faster |
| ravel multi index | 1,024 elements | 3,720.5 | 643.0 | 5.79× faster |
| isclose | 1,024 elements | 10,251.5 | 1,768.5 | 5.80× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 180.0 | 5.83× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,550.0 | 5,055.5 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,640.0 | 3,015.0 | 5.85× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,295.0 | 220.0 | 5.89× faster |
| around | 3 elements | 720.5 | 121.5 | 5.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 870.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,265.0 | 1,695.0 | 6.06× faster |
| Output reuse: amax | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,025.0 | 1,640.0 | 6.11× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,030.0 | 1,640.0 | 6.12× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,350.0 | 220.0 | 6.14× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 140.0 | 6.14× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.1 | 175.0 | 6.17× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 220.0 | 6.18× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,055.0 | 170.0 | 6.21× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,910.0 | 1,110.0 | 6.23× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,995.0 | 320.0 | 6.23× faster |
| argmax | 3 elements | 756.0 | 121.0 | 6.25× faster |
| Output reuse: all | 8 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| hstack | 3 elements | 940.3 | 149.3 | 6.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,800.0 | 6.33× faster |
| Output reuse: amin | 512 × 3, float64 | 8,960.0 | 1,410.0 | 6.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 450.0 | 6.36× faster |
| random.uniform | 3 elements | 1,121.5 | 176.0 | 6.37× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.0 | 210.0 | 6.38× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 220.0 | 6.41× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,925.0 | 455.0 | 6.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 210.0 | 6.43× faster |
| diagflat | 3 elements | 2,265.5 | 352.0 | 6.44× faster |
| argmin | 3 elements | 774.5 | 119.5 | 6.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,800.0 | 6.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,245.0 | 190.0 | 6.55× faster |
| ones | 3 elements | 568.4 | 86.7 | 6.56× faster |
| sum | 1,024 elements | 1,116.5 | 169.8 | 6.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 1,900.0 | 6.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,250.0 | 1,100.0 | 6.59× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,900.0 | 440.0 | 6.59× faster |
| ones like | 3 elements | 788.5 | 118.5 | 6.65× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,800.0 | 270.0 | 6.67× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,340.0 | 1,100.0 | 6.67× faster |
| zeros like | 1,024 elements | 926.2 | 138.8 | 6.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,870.0 | 430.0 | 6.67× faster |
| unique: return index | 8 elements | 2,890.0 | 430.0 | 6.72× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 550.0 | 6.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,800.0 | 6.78× faster |
| searchsorted | 3 elements | 655.0 | 96.5 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| outer | 3 elements | 1,126.5 | 165.5 | 6.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,800.0 | 6.83× faster |
| linspace | 1,024 elements | 3,168.7 | 462.4 | 6.85× faster |
| argsort | 3 elements, non-monotonic | 899.0 | 130.5 | 6.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 550.0 | 6.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 550.0 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,650.0 | 1,100.0 | 6.95× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,700.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| allclose | 1,024 elements | 11,522.0 | 1,644.5 | 7.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,205.0 | 2,310.0 | 7.02× faster |
| ptp | 3 elements | 1,379.5 | 196.0 | 7.04× faster |
| tile | 1,024 elements | 2,233.0 | 317.0 | 7.04× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 150.0 | 7.07× faster |
| linspace: dtype=float64 | 8 samples | 2,840.0 | 400.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 190.0 | 7.11× faster |
| linspace: dtype=bool | 8 samples | 3,060.0 | 430.0 | 7.12× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,910.0 | 1,110.0 | 7.13× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,714.0 | 240.5 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,150.0 | 1,000.0 | 7.15× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,720.0 | 240.0 | 7.17× faster |
| round | 3 elements | 695.5 | 96.6 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,240.1 | 3,905.0 | 7.23× faster |
| cumsum | 3 elements | 1,035.0 | 142.5 | 7.26× faster |
| interp.unordered | 1,024 elements | 45,762.5 | 6,272.0 | 7.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: dtype=int64 | 8 samples | 3,295.0 | 450.0 | 7.32× faster |
| isneginf | 3 elements | 835.5 | 113.0 | 7.39× faster |
| any | 3 elements | 1,206.0 | 163.0 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 355.0 | 7.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 320.0 | 7.69× faster |
| prod | 3 elements | 938.5 | 122.0 | 7.69× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,385.0 | 180.0 | 7.69× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,790.0 | 230.0 | 7.78× faster |
| Arguments: interp period | 8 elements | 5,850.0 | 750.0 | 7.80× faster |
| indices | 2 × 2 | 1,659.5 | 212.5 | 7.81× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,500.0 | 7.93× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,510.0 | 440.0 | 7.98× faster |
| squared distance | 3 elements | 615.0 | 77.0 | 7.99× faster |
| zeros like | 3 elements | 715.0 | 88.4 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D vector squared distance | pre-existing rows | 602.6 | 74.1 | 8.13× faster |
| 3D vector squared distance | pre-existing rows | 602.9 | 74.1 | 8.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 900.0 | 8.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 220.0 | 8.23× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,310.0 | 3,425.0 | 8.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,760.1 | 3,410.0 | 8.43× faster |
| cumprod | 3 elements | 955.2 | 112.6 | 8.48× faster |
| interp.periodic | 3 elements | 5,579.0 | 657.0 | 8.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,950.0 | 3,380.0 | 8.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,390.0 | 1,560.0 | 8.58× faster |
| mean | 1,024 elements | 1,873.0 | 218.0 | 8.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 750.0 | 8.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 31,405.1 | 3,650.0 | 8.60× faster |
| any | 1,024 elements | 1,392.0 | 161.5 | 8.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 31,300.0 | 3,610.0 | 8.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| amax | 3 elements | 918.7 | 105.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| sum | 3 elements | 944.2 | 107.7 | 8.77× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,945.1 | 3,400.0 | 8.81× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 31,990.0 | 3,620.0 | 8.84× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,493.5 | 168.5 | 8.86× faster |
| amin | 3 elements | 917.8 | 103.4 | 8.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 750.0 | 8.93× faster |
| var | 1,024 elements | 5,670.5 | 634.5 | 8.94× faster |
| 2D vector length (norm) | pre-existing rows | 744.4 | 82.3 | 9.04× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,900.0 | 210.0 | 9.05× faster |
| linalg.norm | 3 elements | 771.9 | 85.0 | 9.08× faster |
| isposinf | 3 elements | 1,037.0 | 114.0 | 9.10× faster |
| std | 1,024 elements | 5,991.5 | 658.5 | 9.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,460.0 | 270.0 | 9.11× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,465.0 | 270.0 | 9.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector length (norm) | pre-existing rows | 744.3 | 80.8 | 9.21× faster |
| clip | 3 elements | 1,332.5 | 144.6 | 9.22× faster |
| cross | 1,024 × 3 | 17,714.0 | 1,907.6 | 9.29× faster |
| 2D vector distance | pre-existing rows | 1,010.3 | 108.3 | 9.33× faster |
| 3D vector distance | pre-existing rows | 1,016.3 | 108.4 | 9.38× faster |
| fabs | 1,024 elements | 2,136.5 | 225.0 | 9.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,650.0 | 700.0 | 9.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 510.0 | 9.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 170.0 | 9.65× faster |
| roll | 1,024 elements | 5,062.0 | 521.0 | 9.72× faster |
| sin | 1,024 elements | 3,922.6 | 402.0 | 9.76× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,637.0 | 167.0 | 9.80× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,838.5 | 590.5 | 9.89× faster |
| distance | 3 elements | 1,081.2 | 108.5 | 9.96× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,925.0 | 190.0 | 10.13× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 230.0 | 10.26× faster |
| all | 3 elements | 1,205.1 | 115.1 | 10.47× faster |
| tan | 1,024 elements | 4,463.2 | 418.9 | 10.65× faster |
| mean | 3 elements | 1,646.0 | 154.0 | 10.69× faster |
| Output reuse: all | 512 × 3, float64 | 5,040.0 | 470.0 | 10.72× faster |
| cos | 1,024 elements | 4,402.9 | 406.0 | 10.84× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,319.5 | 1,963.5 | 10.86× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,730.5 | 158.5 | 10.92× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,100.0 | 190.0 | 11.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,400.1 | 760.0 | 11.05× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 270.0 | 11.41× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 600.0 | 11.58× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,195.0 | 1,030.0 | 11.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.0 | 230.0 | 12.04× faster |
| random.randint | 3 elements | 2,742.0 | 227.5 | 12.05× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,999.0 | 1,655.5 | 12.08× faster |
| nansum | 1,024 elements, finite/NaN | 4,382.5 | 352.0 | 12.45× faster |
| Output reuse: var | 8 × 3, float64 | 5,285.0 | 420.0 | 12.58× faster |
| Output reuse: std | 8 × 3, float64 | 5,575.0 | 440.0 | 12.67× faster |
| determinant | 3 × 3 | 1,480.3 | 116.6 | 12.70× faster |
| linalg.det | 3 × 3 | 1,557.1 | 122.2 | 12.74× faster |
| normalize | 3 elements | 1,141.2 | 87.6 | 13.03× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,040.0 | 2,130.0 | 13.16× faster |
| 3D vector normalization | pre-existing rows | 1,168.5 | 88.7 | 13.17× faster |
| 2D vector normalization | pre-existing rows | 1,166.1 | 88.0 | 13.25× faster |
| Arguments: unique equal nan | 8 elements | 4,950.0 | 370.0 | 13.38× faster |
| linspace | 3 elements | 2,443.3 | 181.7 | 13.45× faster |
| unique: return counts | 8 elements | 5,325.0 | 390.0 | 13.65× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,470.0 | 400.0 | 13.67× faster |
| roll | 3 elements | 4,393.5 | 318.5 | 13.79× faster |
| argwhere | 3 elements | 1,539.9 | 111.0 | 13.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,050.0 | 2,090.0 | 13.90× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,355.1 | 2,020.0 | 14.04× faster |
| tile | 3 elements | 1,949.0 | 137.5 | 14.17× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,235.0 | 2,115.0 | 14.30× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,765.0 | 2,020.0 | 14.74× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,615.0 | 2,210.0 | 14.76× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,570.0 | 3,797.0 | 14.90× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,035.0 | 535.0 | 15.02× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,840.0 | 520.0 | 15.08× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 30,035.0 | 1,990.0 | 15.09× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 116,972.0 | 7,735.0 | 15.12× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,750.0 | 380.0 | 15.13× faster |
| Array protocol: contains | 3 int64 elements | 1,001.1 | 64.6 | 15.50× faster |
| Arguments: var correction | 8 × 3, float64 | 5,660.0 | 365.0 | 15.51× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,570.1 | 1,900.0 | 15.56× faster |
| Arguments: unique options | 8 elements | 8,750.0 | 560.0 | 15.62× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,235.0 | 590.0 | 15.65× faster |
| nanmax | 3 elements, finite/NaN | 1,688.5 | 105.0 | 16.08× faster |
| nanmin | 3 elements, finite/NaN | 1,769.5 | 109.0 | 16.23× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,625.0 | 345.0 | 16.30× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,375.0 | 325.0 | 16.54× faster |
| Arguments: std correction | 8 × 3, float64 | 5,985.0 | 360.0 | 16.62× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,890.5 | 164.5 | 17.57× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,290.0 | 1,420.0 | 18.51× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,160.0 | 870.0 | 18.57× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,885.0 | 1,440.0 | 18.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,080.0 | 1,390.0 | 19.48× faster |
| unique | 1,024 elements | 8,160.5 | 418.2 | 19.51× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,180.1 | 1,390.0 | 19.55× faster |
| nansum | 3 elements, finite/NaN | 2,356.0 | 108.0 | 21.81× faster |
| unique | 3 elements | 4,800.0 | 213.8 | 22.45× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,330.0 | 660.0 | 29.29× faster |
| unique: axis=0, return counts | 512 × 2 | 137,715.1 | 4,470.0 | 30.81× faster |
| isclose | 3 elements | 8,413.5 | 265.0 | 31.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,910.1 | 4,560.0 | 32.66× faster |
| std | 3 elements | 5,176.5 | 154.0 | 33.61× faster |
| unique: axis=0, return index | 8 × 2 | 16,835.0 | 500.0 | 33.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,925.0 | 630.0 | 34.80× faster |
| unique: axis=0, return index | 512 × 2 | 140,910.1 | 3,860.0 | 36.51× faster |
| unique: axis=0, return counts | 8 × 2 | 18,125.0 | 480.0 | 37.76× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 198,855.1 | 4,980.0 | 39.93× faster |
| var | 3 elements | 5,052.5 | 119.5 | 42.28× faster |
| allclose | 3 elements | 9,539.5 | 148.5 | 64.24× faster |
| 3D vector cross product | pre-existing rows | 11,135.0 | 95.1 | 117.09× faster |
| cross | 3 elements | 11,152.0 | 90.7 | 122.95× faster |
| Array protocol: repr | 3 int64 elements | 13,681.0 | 109.5 | 124.94× faster |
| coplanar | 4 points | 13,554.0 | 50.5 | 268.40× faster |
| coplanar | 1,024 points | 705,489.3 | 978.5 | 720.99× faster |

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
