# nvarray full benchmark (aarch64, linux)

**2026-12-16 14:02 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.79× faster** · Average nvarray vs NumPy: **4.30× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 65.5 | 69.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 70.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 68.5 | 1.02× slower |
| Array method: tolist.rows.int **NumPy wins** | 1,024 × 3 int64 | 75,220.0 | 76,469.0 | 1.02× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.5 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| asarray | 3 elements | 67.5 | 67.5 | same speed |
| Array method: tobytes | 1,024 elements | 211.8 | 205.1 | 1.03× faster |
| Array method: tolist | 1,024 elements | 16,202.0 | 15,298.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,893.0 | 84,507.5 | 1.06× faster |
| Array method: tolist | 3 elements | 135.4 | 126.6 | 1.07× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,376.5 | 54,246.0 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,652.5 | 66,320.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.1 | 86.7 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 283.8 | 253.3 | 1.12× faster |
| Array method: reshape | 1,024 elements | 167.5 | 146.6 | 1.14× faster |
| Array method: transpose | 1,024 elements | 191.5 | 167.5 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.5 | 201.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,217.3 | 1,043.8 | 1.17× faster |
| Array method: transpose | 3 elements | 196.5 | 167.5 | 1.17× faster |
| Array method: ravel | 3 elements | 114.1 | 95.7 | 1.19× faster |
| zeros | 1,024 elements | 201.4 | 168.1 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.0 | 116.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,385.7 | 1,116.8 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 640.0 | 1.25× faster |
| empty | 1,024 elements | 141.7 | 112.9 | 1.26× faster |
| Array method: ravel | 1,024 elements | 115.3 | 91.8 | 1.26× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| nvarray | 3 elements | 128.9 | 99.4 | 1.30× faster |
| Array method: reshape | 3 elements | 168.7 | 127.8 | 1.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,985.0 | 9,830.0 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| nvarray | 1,024 elements | 205.1 | 149.7 | 1.37× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 400.0 | 1.38× faster |
| multiply | 1,024 elements | 434.6 | 315.8 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,340.0 | 9,540.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| random.seed | seed value | 1,379.0 | 952.0 | 1.45× faster |
| Arguments: empty like shape | 8 × 3, float64 | 335.0 | 230.0 | 1.46× faster |
| empty | 3 elements | 126.3 | 86.7 | 1.46× faster |
| sqrt | 1,024 elements | 581.0 | 398.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,735.1 | 1,865.1 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 435.0 | 1.47× faster |
| zeros | 3 elements | 136.0 | 92.3 | 1.47× faster |
| radians | 3 elements | 213.8 | 144.7 | 1.48× faster |
| Array method: copy | 1,024 elements | 307.5 | 206.2 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,950.0 | 9,280.0 | 1.50× faster |
| integer equal | 1,024 elements, int64 | 397.6 | 261.5 | 1.52× faster |
| equal | 1,024 elements | 402.1 | 264.2 | 1.52× faster |
| float64 | scalar 1,024 | 130.5 | 85.5 | 1.53× faster |
| less | 1,024 elements | 406.1 | 265.8 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 396.8 | 259.3 | 1.53× faster |
| remainder | 3 elements | 252.1 | 164.7 | 1.53× faster |
| iterable | 3 elements | 111.0 | 72.5 | 1.53× faster |
| integer less | 1,024 elements, int64 | 399.2 | 260.6 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 430.0 | 1.53× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| deg2rad | 3 elements | 224.4 | 145.6 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 400.5 | 259.6 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 420.1 | 271.7 | 1.55× faster |
| random.rand | 1,024 elements | 3,875.0 | 2,505.0 | 1.55× faster |
| float64 | scalar 3 | 131.5 | 85.0 | 1.55× faster |
| array | 3 elements | 232.1 | 149.8 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| integer multiply | 1,024 elements, int64 | 609.0 | 391.7 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| less equal | 1,024 elements | 407.6 | 260.7 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| iterable | 1,024 elements | 113.0 | 72.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,160.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| greater | 1,024 elements | 412.9 | 260.9 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,850.0 | 3,695.0 | 1.58× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 485.9 | 306.4 | 1.59× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 510.0 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,855.0 | 3,680.0 | 1.59× faster |
| arctan | 1,024 elements | 3,444.0 | 2,162.0 | 1.59× faster |
| sqrt out | 512 elements | 510.0 | 320.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 422.3 | 261.1 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.1 | 259.5 | 1.62× faster |
| greater equal | 1,024 elements | 424.2 | 261.8 | 1.62× faster |
| integer operator.less | 1,024 elements, int64 | 420.9 | 259.4 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,833.4 | 2,974.2 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 295.0 | 1.63× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 215.0 | 1.63× faster |
| integer operator.greater | 1,024 elements, int64 | 445.7 | 273.7 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 493.9 | 302.1 | 1.63× faster |
| operator.xor | 1,024 elements | 497.3 | 304.1 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 341.9 | 208.9 | 1.64× faster |
| bitwise and | 1,024 elements | 477.9 | 291.6 | 1.64× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| Array method: all | 1,024 elements | 837.0 | 508.0 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 490.2 | 297.1 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 427.8 | 259.1 | 1.65× faster |
| Array method: flatten | 3 elements | 182.2 | 110.2 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,491.6 | 1,499.8 | 1.66× faster |
| bitwise or | 1,024 elements | 491.6 | 295.9 | 1.66× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 565.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 433.7 | 258.7 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 415.0 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 800.0 | 1.69× faster |
| Array method: copy | 3 elements | 176.9 | 104.7 | 1.69× faster |
| mod | 3 elements | 290.3 | 171.8 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: floor | 512 × 3, float64 | 475.0 | 280.0 | 1.70× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 493.7 | 289.6 | 1.70× faster |
| arcsinh | 1,024 elements | 6,923.5 | 4,047.5 | 1.71× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,390.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| isnan | 1,024 elements | 372.5 | 216.5 | 1.72× faster |
| not equal | 1,024 elements | 446.5 | 259.4 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| bitwise xor | 1,024 elements | 502.5 | 291.0 | 1.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| true divide | 3 elements | 240.5 | 139.0 | 1.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 639.4 | 369.2 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,120.0 | 1.73× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 490.0 | 1.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| trunc | 3 elements | 240.0 | 137.0 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 325.0 | 1.75× faster |
| subtract | 1,024 elements | 438.4 | 249.5 | 1.76× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,850.0 | 5,600.0 | 1.76× faster |
| degrees | 3 elements | 225.9 | 128.4 | 1.76× faster |
| integer add | 3 elements, int64 | 253.4 | 143.8 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| isinf | 1,024 elements | 381.0 | 216.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 5,970.0 | 1.77× faster |
| floor divide | 3 elements | 255.2 | 144.5 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 730.0 | 1.77× faster |
| integer subtract | 3 elements, int64 | 244.0 | 138.0 | 1.77× faster |
| divide | 1,024 elements | 466.9 | 264.0 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.7 | 260.9 | 1.77× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| divide | 3 elements | 237.1 | 132.6 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 390.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,600.0 | 5,900.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,321.5 | 2,403.3 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,300.0 | 720.0 | 1.81× faster |
| exp | 1,024 elements | 3,199.0 | 1,769.5 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 210.0 | 1.81× faster |
| integer multiply | 3 elements, int64 | 238.5 | 131.6 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.1 | 320.0 | 1.81× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 380.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| rad2deg | 3 elements | 219.9 | 120.7 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 431.7 | 236.9 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| ndim | 1,024 elements | 159.0 | 87.0 | 1.83× faster |
| ndim | 3 elements | 160.0 | 87.5 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,520.0 | 1.83× faster |
| fabs | 3 elements | 241.5 | 132.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| minimum | 1,024 elements | 438.5 | 237.9 | 1.84× faster |
| trunc | 1,024 elements | 394.5 | 214.0 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| arctan2 | 3 elements | 273.9 | 148.4 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| logical not | 1,024 elements | 675.9 | 366.1 | 1.85× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Array method: astype | 3 elements | 224.2 | 121.1 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,450.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| logical and | 1,024 elements | 798.2 | 427.7 | 1.87× faster |
| logical or | 3 elements | 250.7 | 134.2 | 1.87× faster |
| integer maximum | 1,024 elements, int64 | 444.2 | 237.6 | 1.87× faster |
| arcsinh | 3 elements | 267.5 | 143.0 | 1.87× faster |
| Arguments: take clip | 512 × 3, float64 | 1,965.0 | 1,050.0 | 1.87× faster |
| logical xor | 3 elements | 243.8 | 130.2 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| sqrt out | 8 elements | 310.0 | 165.0 | 1.88× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 960.0 | 1.89× faster |
| maximum | 1,024 elements | 435.6 | 230.8 | 1.89× faster |
| unique: return counts | 512 elements | 7,155.0 | 3,790.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| concatenate | 1,024 elements | 707.0 | 374.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 3,880.0 | 1.89× faster |
| sinh | 3 elements | 254.5 | 134.5 | 1.89× faster |
| logical or | 1,024 elements | 794.4 | 419.7 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,535.0 | 810.0 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| Array method: max | 1,024 elements | 484.3 | 255.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 220.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 670.0 | 1.91× faster |
| fmin | 1,024 elements | 480.5 | 251.5 | 1.91× faster |
| integer pow | 3 elements, int64 | 246.0 | 128.7 | 1.91× faster |
| random.uniform | 1,024 elements | 4,866.0 | 2,544.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| true divide | 1,024 elements | 495.8 | 258.5 | 1.92× faster |
| add | 1,024 elements | 435.2 | 226.6 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 620.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| bitwise xor | 3 elements | 245.7 | 126.7 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| operator.divmod | 3 elements | 596.9 | 307.5 | 1.94× faster |
| fromiter | 3 elements | 438.0 | 225.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| floor | 1,024 elements | 362.4 | 185.6 | 1.95× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,600.0 | 1.95× faster |
| expm1 | 1,024 elements | 3,855.0 | 1,972.0 | 1.95× faster |
| integer less equal | 3 elements, int64 | 241.0 | 123.2 | 1.96× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| ceil | 1,024 elements | 366.9 | 187.5 | 1.96× faster |
| integer equal | 3 elements, int64 | 241.6 | 123.2 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 260.0 | 1.96× faster |
| empty like | 3 elements | 212.0 | 108.0 | 1.96× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| logical and | 3 elements | 248.6 | 126.2 | 1.97× faster |
| integer negative | 1,024 elements, int64 | 370.6 | 187.8 | 1.97× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 910.0 | 460.0 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 239.1 | 120.8 | 1.98× faster |
| integer maximum | 3 elements, int64 | 238.2 | 120.3 | 1.98× faster |
| square | 1,024 elements | 386.0 | 194.5 | 1.98× faster |
| right shift | 3 elements | 245.9 | 123.5 | 1.99× faster |
| copy | 1,024 elements | 454.5 | 228.0 | 1.99× faster |
| fmax | 1,024 elements | 497.5 | 249.5 | 1.99× faster |
| integer divmod | 3 elements, int64 | 577.3 | 289.5 | 1.99× faster |
| integer power | 3 elements, int64 | 256.7 | 128.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| bitwise or | 3 elements | 252.2 | 126.1 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 185.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| log10 | 3 elements | 247.0 | 123.5 | 2.00× faster |
| rint | 1,024 elements | 370.0 | 184.5 | 2.01× faster |
| arcsin | 3 elements | 245.0 | 122.0 | 2.01× faster |
| integer operator.add | 3 elements, int64 | 277.4 | 138.1 | 2.01× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 905.0 | 450.0 | 2.01× faster |
| integer remainder | 3 elements, int64 | 243.9 | 121.2 | 2.01× faster |
| log1p | 1,024 elements | 4,983.0 | 2,475.5 | 2.01× faster |
| 2D vector component-wise division | pre-existing rows | 273.4 | 135.5 | 2.02× faster |
| fmin.different | 1,024 elements | 443.0 | 219.5 | 2.02× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,150.0 | 5,500.0 | 2.03× faster |
| bitwise and | 3 elements | 242.4 | 119.5 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 4,015.1 | 1,978.0 | 2.03× faster |
| log2 | 3 elements | 238.5 | 117.0 | 2.04× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 396.5 | 194.5 | 2.04× faster |
| greater equal | 3 elements | 253.4 | 124.3 | 2.04× faster |
| hypot | 3 elements | 250.7 | 122.9 | 2.04× faster |
| integer greater equal | 3 elements, int64 | 243.0 | 118.7 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| integer not equal | 3 elements, int64 | 240.4 | 117.2 | 2.05× faster |
| integer operator.power | 3 elements, int64 | 259.5 | 126.5 | 2.05× faster |
| log1p | 3 elements | 252.5 | 123.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,330.0 | 1,135.0 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 269.9 | 131.4 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| integer less | 3 elements, int64 | 244.3 | 118.6 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| sin | 3 elements | 220.7 | 106.9 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,550.0 | 750.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| integer operator.multiply | 3 elements, int64 | 278.2 | 134.3 | 2.07× faster |
| negative | 1,024 elements | 386.6 | 186.6 | 2.07× faster |
| integer greater | 3 elements, int64 | 241.6 | 116.6 | 2.07× faster |
| arctan | 3 elements | 242.5 | 117.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| less | 3 elements | 249.0 | 119.7 | 2.08× faster |
| exp | 3 elements | 241.5 | 116.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| equal | 3 elements | 247.3 | 118.6 | 2.09× faster |
| log | 3 elements | 243.0 | 116.5 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 4,850.0 | 2.09× faster |
| expm1 | 3 elements | 248.5 | 119.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 550.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| tan | 3 elements | 219.2 | 104.8 | 2.09× faster |
| not equal | 3 elements | 261.0 | 124.7 | 2.09× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,630.0 | 2.10× faster |
| integer minimum | 3 elements, int64 | 243.2 | 116.0 | 2.10× faster |
| invert | 3 elements | 215.8 | 102.9 | 2.10× faster |
| integer negative | 3 elements, int64 | 215.2 | 102.6 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| integer operator.subtract | 3 elements, int64 | 266.3 | 126.8 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,780.0 | 2.10× faster |
| left shift | 3 elements | 258.0 | 122.8 | 2.10× faster |
| abs | 1,024 elements | 391.0 | 185.9 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| concatenate | 3 elements | 405.5 | 192.5 | 2.11× faster |
| sign | 1,024 elements | 748.0 | 354.7 | 2.11× faster |
| isscalar | 1,024 elements | 557.0 | 264.0 | 2.11× faster |
| integer mod | 3 elements, int64 | 254.5 | 120.5 | 2.11× faster |
| greater | 3 elements | 248.8 | 117.8 | 2.11× faster |
| right shift | 1,024 elements | 542.9 | 256.9 | 2.11× faster |
| Array method: astype | 1,024 elements | 490.9 | 231.5 | 2.12× faster |
| operator.right shift | 1,024 elements | 566.4 | 266.7 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| operator.xor | 3 elements | 270.1 | 126.7 | 2.13× faster |
| column stack | 1,024 elements | 1,658.5 | 777.5 | 2.13× faster |
| size | 1,024 elements | 196.5 | 92.0 | 2.14× faster |
| absolute | 1,024 elements | 399.9 | 186.9 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| Array method: min | 1,024 elements | 499.8 | 233.5 | 2.14× faster |
| size | 3 elements | 197.0 | 92.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| minimum | 3 elements | 257.2 | 120.0 | 2.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 690.0 | 2.14× faster |
| searchsorted | 1,024 elements | 9,160.5 | 4,269.5 | 2.15× faster |
| arccos | 3 elements | 234.6 | 109.1 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| left shift | 1,024 elements | 520.5 | 241.4 | 2.16× faster |
| integer positive | 3 elements, int64 | 222.2 | 102.6 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 234.5 | 108.0 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 265.4 | 122.0 | 2.18× faster |
| operator.floordiv | 3 elements | 263.1 | 120.9 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.0 | 4,800.0 | 2.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 305.0 | 140.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 490.0 | 2.18× faster |
| maximum | 3 elements | 256.6 | 117.5 | 2.18× faster |
| copy | 3 elements | 298.5 | 136.5 | 2.19× faster |
| frombuffer.writable | 3 elements | 187.0 | 85.5 | 2.19× faster |
| frombuffer.writable | 1,024 elements | 187.0 | 85.5 | 2.19× faster |
| integer operator.negative | 1,024 elements, int64 | 407.9 | 186.4 | 2.19× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 265.0 | 2.19× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,250.0 | 6,500.0 | 2.19× faster |
| logical not | 3 elements | 223.7 | 102.0 | 2.19× faster |
| isfinite | 1,024 elements | 359.5 | 163.5 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: logical not | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 266.7 | 121.1 | 2.20× faster |
| empty like | 1,024 elements | 233.5 | 106.0 | 2.20× faster |
| signbit | 1,024 elements | 334.0 | 151.5 | 2.20× faster |
| cos | 3 elements | 230.9 | 104.7 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,500.0 | 3,400.0 | 2.21× faster |
| positive | 3 elements | 216.7 | 98.2 | 2.21× faster |
| less equal | 3 elements | 261.8 | 118.6 | 2.21× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,050.0 | 5,000.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 479.5 | 216.7 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,350.0 | 1,060.0 | 2.22× faster |
| sign | 3 elements | 221.5 | 99.8 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| operator.right shift | 3 elements | 272.0 | 122.4 | 2.22× faster |
| bitwise not | 3 elements | 217.4 | 97.8 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 4,500.0 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| integer operator.bitwise or | 3 elements, int64 | 282.8 | 126.2 | 2.24× faster |
| integer abs | 3 elements, int64 | 212.7 | 94.9 | 2.24× faster |
| rint | 3 elements | 231.0 | 103.0 | 2.24× faster |
| operator.left shift | 1,024 elements | 528.3 | 235.3 | 2.25× faster |
| bitwise invert | 3 elements | 226.0 | 100.6 | 2.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.0 | 97.9 | 2.25× faster |
| square | 3 elements | 240.5 | 107.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| integer absolute | 3 elements, int64 | 213.0 | 94.6 | 2.25× faster |
| sqrt | 3 elements | 219.2 | 97.3 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,850.0 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 261.9 | 116.2 | 2.25× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,850.0 | 2.26× faster |
| isscalar | 3 elements | 577.0 | 255.5 | 2.26× faster |
| integer operator.not equal | 3 elements, int64 | 264.3 | 116.9 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 455.0 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,010.0 | 445.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| signbit | 3 elements | 236.5 | 104.0 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 266.3 | 117.1 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,200.0 | 2.27× faster |
| operator.left shift | 3 elements | 283.4 | 124.6 | 2.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 262.8 | 115.1 | 2.28× faster |
| atleast 1d | 1,024 elements | 204.5 | 89.5 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 264.7 | 115.7 | 2.29× faster |
| integer operator.add | 1,024 elements, int64 | 511.9 | 223.7 | 2.29× faster |
| copysign | 1,024 elements | 744.5 | 325.0 | 2.29× faster |
| operator.divmod | 1,024 elements | 1,912.9 | 834.3 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| atleast 1d | 3 elements | 204.0 | 88.5 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,270.0 | 550.0 | 2.31× faster |
| isnan | 3 elements | 246.0 | 106.5 | 2.31× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,200.0 | 8,250.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,050.0 | 450.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,015.0 | 4,720.0 | 2.33× faster |
| interp.periodic | 1,024 elements | 25,747.0 | 11,019.0 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 437.0 | 187.0 | 2.34× faster |
| arange | 3 elements | 271.5 | 115.9 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 437.5 | 186.4 | 2.35× faster |
| arcsin | 1,024 elements | 4,236.5 | 1,803.0 | 2.35× faster |
| abs | 3 elements | 229.3 | 97.5 | 2.35× faster |
| isfinite | 3 elements | 250.5 | 106.5 | 2.35× faster |
| power | 1,024 elements | 6,807.1 | 2,893.3 | 2.35× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,630.0 | 2.36× faster |
| absolute | 3 elements | 230.2 | 97.1 | 2.37× faster |
| integer operator.equal | 3 elements, int64 | 280.8 | 118.3 | 2.37× faster |
| floor | 3 elements | 216.9 | 91.0 | 2.38× faster |
| isinf | 3 elements | 251.5 | 105.5 | 2.38× faster |
| ceil | 3 elements | 217.0 | 91.0 | 2.38× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 335.0 | 140.0 | 2.39× faster |
| copysign | 3 elements | 274.0 | 114.5 | 2.39× faster |
| operator.floordiv | 1,024 elements | 1,200.1 | 501.2 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| divmod | 1,024 elements | 5,212.4 | 2,168.4 | 2.40× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 660.0 | 2.41× faster |
| integer positive | 1,024 elements, int64 | 455.9 | 189.2 | 2.41× faster |
| result type | 3 elements | 165.4 | 68.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| fmin | 3 elements | 282.0 | 116.5 | 2.42× faster |
| Array method: max | 3 elements | 366.3 | 151.3 | 2.42× faster |
| pow | 3 elements | 271.0 | 111.9 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 640.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,450.0 | 3,900.0 | 2.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,110.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,080.0 | 1,270.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,950.0 | 4,100.0 | 2.43× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,800.0 | 2.44× faster |
| result type | 1,024 elements | 174.4 | 71.5 | 2.44× faster |
| vstack | 1,024 elements | 1,593.0 | 653.0 | 2.44× faster |
| power | 3 elements | 260.0 | 106.4 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 3D vector absolute value | pre-existing rows | 228.2 | 93.2 | 2.45× faster |
| integer operator.positive | 3 elements, int64 | 250.1 | 102.1 | 2.45× faster |
| fmax | 3 elements | 280.5 | 114.5 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,600.0 | 3,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| Array method: min | 3 elements | 378.0 | 153.8 | 2.46× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 240.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,900.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| negative | 3 elements | 228.1 | 92.5 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| around.decimals | 1,024 elements | 2,161.0 | 876.0 | 2.47× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,140.0 | 2.47× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,140.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,700.0 | 2.47× faster |
| integer divmod | 1,024 elements, int64 | 2,004.1 | 811.8 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,050.0 | 2.48× faster |
| arccos | 1,024 elements | 4,510.3 | 1,821.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.1 | 1,420.0 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 465.4 | 186.4 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 480.0 | 2.50× faster |
| pow | 1,024 elements | 7,208.9 | 2,879.9 | 2.50× faster |
| Array method: prod | 3 elements | 459.5 | 183.5 | 2.50× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,340.0 | 2.50× faster |
| atleast 2d | 1,024 elements | 384.5 | 153.5 | 2.50× faster |
| outer | 1,024 elements | 6,432.0 | 2,566.0 | 2.51× faster |
| column stack | 3 elements | 1,113.0 | 443.5 | 2.51× faster |
| integer floor divide | 1,024 elements, int64 | 1,243.2 | 495.1 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,500.0 | 2.51× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,445.0 | 2,960.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,350.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,035.1 | 410.0 | 2.52× faster |
| add | 3 elements | 242.4 | 96.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 950.0 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 247.3 | 97.8 | 2.53× faster |
| 2D vector absolute value | pre-existing rows | 232.7 | 92.0 | 2.53× faster |
| atleast 2d | 3 elements | 391.0 | 154.5 | 2.53× faster |
| integer operator.invert | 3 elements, int64 | 244.2 | 96.4 | 2.53× faster |
| invert | 1,024 elements | 458.2 | 180.8 | 2.53× faster |
| bitwise invert | 1,024 elements | 456.2 | 180.0 | 2.53× faster |
| reshape | 1,024 elements | 512.0 | 202.0 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 248.3 | 97.9 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,400.0 | 2.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,095.0 | 430.0 | 2.55× faster |
| integer operator.invert | 1,024 elements, int64 | 473.4 | 185.5 | 2.55× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,200.0 | 470.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| bool | scalar 3 | 197.0 | 77.0 | 2.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| log | 1,024 elements | 3,605.5 | 1,408.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.0 | 4,100.0 | 2.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,100.0 | 2.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,165.0 | 845.0 | 2.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 160.0 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 248.6 | 97.0 | 2.56× faster |
| bool | scalar 1,024 | 197.5 | 77.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,235.0 | 480.0 | 2.57× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 310.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| unravel index | 3 elements | 506.5 | 196.0 | 2.58× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| shape | 3 elements | 181.5 | 70.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,200.0 | 2.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,200.0 | 2.60× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,800.0 | 3,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 7,025.0 | 2,695.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 900.0 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,400.0 | 2.61× faster |
| shape | 1,024 elements | 183.0 | 70.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| round.decimals | 1,024 elements | 2,180.5 | 832.0 | 2.62× faster |
| bincount | 3 elements | 246.5 | 94.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 735.0 | 280.0 | 2.62× faster |
| integer operator.positive | 1,024 elements, int64 | 492.3 | 187.5 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,100.0 | 2.63× faster |
| multiply | 3 elements | 244.2 | 92.7 | 2.63× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,135.0 | 2,705.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 249.3 | 94.2 | 2.65× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 820.0 | 2.66× faster |
| 3D vector negation | pre-existing rows | 246.9 | 92.8 | 2.66× faster |
| array equiv | 1,024 elements | 1,278.0 | 480.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,050.0 | 2.67× faster |
| Output reuse: add | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| bitwise not | 1,024 elements | 476.4 | 178.5 | 2.67× faster |
| ones | 1,024 elements | 778.3 | 291.0 | 2.67× faster |
| round.decimals | 3 elements | 1,597.5 | 596.0 | 2.68× faster |
| sinh | 1,024 elements | 6,436.0 | 2,399.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,350.0 | 4,600.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,030.0 | 6,340.0 | 2.69× faster |
| full | 1,024 elements | 718.0 | 267.0 | 2.69× faster |
| subtract | 3 elements | 246.4 | 91.6 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,200.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,850.0 | 4,400.0 | 2.69× faster |
| frombuffer | 1,024 elements | 219.5 | 81.5 | 2.69× faster |
| nonzero | 3 elements | 413.5 | 153.5 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,600.0 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 890.0 | 2.70× faster |
| diag | 32 elements | 970.0 | 359.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 6,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,400.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 840.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,300.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,450.0 | 900.0 | 2.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 670.0 | 2.72× faster |
| sin out | 512 elements | 2,370.0 | 870.0 | 2.72× faster |
| 2D vector negation | pre-existing rows | 249.6 | 91.6 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,440.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,500.0 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| where(condition): 2d | 512 × 2 | 4,350.0 | 1,590.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,555.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 282.5 | 103.0 | 2.74× faster |
| logical xor | 1,024 elements | 860.6 | 313.2 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,010.0 | 730.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,000.0 | 4,700.0 | 2.77× faster |
| log2 | 1,024 elements | 3,911.0 | 1,413.0 | 2.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,650.0 | 4,200.0 | 2.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,950.0 | 4,300.0 | 2.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,800.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,800.0 | 2.79× faster |
| array equal | 1,024 elements | 1,100.5 | 394.5 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| divmod | 3 elements | 578.1 | 207.0 | 2.79× faster |
| reshape | 3 elements | 546.0 | 195.5 | 2.79× faster |
| around.decimals | 3 elements | 1,599.0 | 572.5 | 2.79× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 1,045.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,908.8 | 3,185.3 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| eye | 32 × 32 | 1,012.0 | 361.0 | 2.80× faster |
| Array method: any | 3 elements | 727.5 | 259.5 | 2.80× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 595.0 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,300.0 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| vstack | 3 elements | 1,230.5 | 434.5 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,600.0 | 2.83× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 380.6 | 134.1 | 2.84× faster |
| stack | 1,024 elements | 1,785.7 | 628.8 | 2.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 500.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.0 | 4,100.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 2D vector addition | pre-existing rows | 267.5 | 93.9 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,850.0 | 1,700.0 | 2.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 680.0 | 2.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,100.0 | 2.86× faster |
| full like | 1,024 elements | 852.5 | 297.5 | 2.87× faster |
| frombuffer | 3 elements | 235.0 | 82.0 | 2.87× faster |
| Output reuse: greater equal | 8 × 3, float64 | 445.0 | 155.0 | 2.87× faster |
| count nonzero | 3 elements | 225.5 | 78.5 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,250.0 | 2.88× faster |
| Arguments: interp period | 512 elements | 9,690.0 | 3,360.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 1,300.0 | 2.88× faster |
| diag | 3 elements | 760.5 | 263.5 | 2.89× faster |
| transpose | 16 × 64 | 310.5 | 107.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Array protocol: iter | 3 int64 elements | 442.5 | 152.7 | 2.90× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 155.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| int64 | scalar 1,024 | 225.0 | 77.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| int64 | scalar 3 | 223.0 | 76.0 | 2.93× faster |
| 3D vector addition | pre-existing rows | 279.1 | 95.1 | 2.93× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 850.0 | 2.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.3 | 90.5 | 2.94× faster |
| transpose | 1 × 3 | 312.5 | 106.0 | 2.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 810.0 | 2.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.0 | 1,100.0 | 2.95× faster |
| normalize | 1,024 elements | 1,895.6 | 640.8 | 2.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| Arguments: take clip | 8 × 3, float64 | 770.0 | 260.0 | 2.96× faster |
| array equiv | 3 elements | 1,025.5 | 346.0 | 2.96× faster |
| Output reuse: sum | 512 × 3, float64 | 5,070.0 | 1,710.0 | 2.96× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 505.0 | 170.0 | 2.97× faster |
| fmin.different | 3 elements | 251.5 | 84.5 | 2.98× faster |
| intp | scalar 3 | 227.5 | 76.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,750.0 | 2,250.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| intp | scalar 1,024 | 226.5 | 75.5 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 1,938.5 | 646.0 | 3.00× faster |
| all | 1,024 elements | 1,339.7 | 446.3 | 3.00× faster |
| 2D vector subtraction | pre-existing rows | 268.1 | 89.2 | 3.01× faster |
| nanmax | 1,024 elements, finite/NaN | 1,942.5 | 646.0 | 3.01× faster |
| arange | 1,024 elements | 630.4 | 209.0 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 5,000.0 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 2,000.0 | 3.02× faster |
| integer power | 1,024 elements, int64 | 1,479.0 | 488.8 | 3.03× faster |
| 3D vector subtraction | pre-existing rows | 273.6 | 90.3 | 3.03× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 165.0 | 3.03× faster |
| integer operator.power | 1,024 elements, int64 | 1,505.6 | 496.3 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,000.0 | 3.04× faster |
| Arguments: index range | 8 × 3, float64 | 1,460.0 | 480.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,150.0 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,100.0 | 690.0 | 3.04× faster |
| random.randint | 1,024 elements | 9,228.0 | 3,029.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,000.0 | 3.05× faster |
| diagonal | 1 × 3 | 508.0 | 166.5 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,835.0 | 600.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 5,000.0 | 3.06× faster |
| diagonal | 32 × 32 | 508.0 | 166.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 4,800.0 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.3 | 89.8 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,403.9 | 452.7 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,350.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,350.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 450.0 | 3.11× faster |
| eye | 2 × 2 | 761.5 | 244.5 | 3.11× faster |
| unravel index | 1,024 elements | 2,302.5 | 738.5 | 3.12× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 330.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,900.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 380.0 | 3.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,850.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| integer pow | 1,024 elements, int64 | 1,619.1 | 511.4 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| take | 1,024 elements | 1,386.0 | 436.5 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,260.0 | 710.0 | 3.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| positive | 1,024 elements | 607.6 | 190.4 | 3.19× faster |
| Output reuse: std | 512 × 3, float64 | 15,605.0 | 4,890.0 | 3.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,350.0 | 3.19× faster |
| stack | 3 elements | 1,323.6 | 414.5 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,700.0 | 4,600.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 4,900.0 | 3.20× faster |
| count nonzero | 1,024 elements | 509.5 | 159.0 | 3.20× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 265.0 | 3.21× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,360.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,550.0 | 3.23× faster |
| flip | 1,024 elements | 353.5 | 109.5 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 390.0 | 3.23× faster |
| flip | 3 elements | 355.5 | 110.0 | 3.23× faster |
| matmul | 3 elements | 461.4 | 142.7 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,050.0 | 3.24× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 305.0 | 3.25× faster |
| array equal | 3 elements | 849.0 | 261.5 | 3.25× faster |
| Array method: sum | 1,024 elements | 545.5 | 167.9 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| ix  | 1,024 elements | 1,671.3 | 513.9 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 18,438.0 | 5,648.6 | 3.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 630.0 | 3.27× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,030.0 | 620.0 | 3.27× faster |
| sort | 3 elements, non-monotonic | 573.5 | 175.0 | 3.28× faster |
| isneginf | 1,024 elements | 1,114.5 | 340.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 1,000.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| Array method: prod | 1,024 elements | 1,671.0 | 507.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| integer mod | 1,024 elements, int64 | 1,620.2 | 490.6 | 3.30× faster |
| trace | 32 × 32 | 775.5 | 234.5 | 3.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 620.0 | 3.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 650.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,540.0 | 4,960.0 | 3.33× faster |
| squeeze | 1 × 3 | 232.0 | 69.5 | 3.34× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 260.0 | 3.35× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,775.0 | 4,710.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 1,490.0 | 3.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,085.0 | 2,110.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,641.9 | 1,381.1 | 3.36× faster |
| meshgrid | two 32-element vectors | 7,856.5 | 2,337.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 255.0 | 3.37× faster |
| Array method: any | 1,024 elements | 872.0 | 258.5 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| fromiter | 1,024 elements | 13,491.5 | 3,991.5 | 3.38× faster |
| ix  | 3 elements | 1,648.2 | 486.7 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.2 | 150.8 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 515.8 | 152.1 | 3.39× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 280.0 | 3.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,639.7 | 481.7 | 3.40× faster |
| fliplr | 3 elements | 277.5 | 81.5 | 3.40× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 320.0 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 530.0 | 3.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 530.0 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as left operand | 516.7 | 149.9 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 516.5 | 149.8 | 3.45× faster |
| integer operator.matmul | 3 elements, int64 | 451.0 | 130.8 | 3.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.4 | 149.9 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,150.0 | 1,200.0 | 3.46× faster |
| integer remainder | 1,024 elements, int64 | 1,773.5 | 511.3 | 3.47× faster |
| argmax | 1,024 elements | 1,048.5 | 302.0 | 3.47× faster |
| Array method: sum | 3 elements | 362.9 | 104.3 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 546.9 | 156.3 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,150.0 | 900.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| frombuffer.offset | 1,024 elements | 420.0 | 120.0 | 3.50× faster |
| trace | 1 × 3 | 778.0 | 222.0 | 3.50× faster |
| fliplr | 1,024 elements | 286.0 | 81.5 | 3.51× faster |
| random.rand | 3 elements | 443.0 | 126.0 | 3.52× faster |
| Arguments: std correction | 512 × 3, float64 | 16,550.0 | 4,700.0 | 3.52× faster |
| integer true divide | 3 elements, int64 | 532.9 | 151.1 | 3.53× faster |
| integer divide | 3 elements, int64 | 530.4 | 150.3 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 850.0 | 3.53× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.5 | 149.4 | 3.54× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,300.0 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 533.6 | 150.7 | 3.54× faster |
| mod | 1,024 elements | 4,874.6 | 1,375.7 | 3.54× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 2,065.0 | 3.55× faster |
| remainder | 1,024 elements | 4,886.0 | 1,375.1 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| broadcast arrays | 3 elements | 919.5 | 258.0 | 3.56× faster |
| frombuffer.offset | 3 elements | 427.0 | 119.5 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,120.0 | 590.0 | 3.59× faster |
| flatnonzero | 3 elements | 760.0 | 211.5 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 532.2 | 148.1 | 3.59× faster |
| log10 | 1,024 elements | 5,281.0 | 1,469.5 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,900.0 | 1,640.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 559.2 | 155.4 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| linalg.norm | 1,024 elements | 1,189.3 | 330.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.3 | 149.9 | 3.60× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,875.0 | 520.0 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,810.0 | 500.0 | 3.62× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,100.0 | 580.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 535.3 | 147.2 | 3.64× faster |
| ones like | 1,024 elements | 1,014.0 | 278.0 | 3.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 580.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| Output reuse: mean | 512 × 3, float64 | 6,270.0 | 1,710.0 | 3.67× faster |
| where | 3 elements | 486.3 | 132.4 | 3.67× faster |
| diff | 1,024 elements | 1,644.5 | 446.0 | 3.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,440.0 | 3.69× faster |
| where | 1,024 elements | 1,109.1 | 300.6 | 3.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| broadcast arrays | 1,024 elements | 931.5 | 251.5 | 3.70× faster |
| squared distance | 1,024 elements | 1,291.7 | 347.9 | 3.71× faster |
| 3D vector addition | indexed row, tuple as left operand | 554.7 | 149.4 | 3.71× faster |
| vecdot | 1,024 elements | 872.5 | 234.0 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 3,590.0 | 960.0 | 3.74× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,270.0 | 3.74× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 536.8 | 143.5 | 3.74× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,385.0 | 370.0 | 3.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 160.0 | 3.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.1 | 370.0 | 3.76× faster |
| vecdot | 3 elements | 450.0 | 119.5 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 559.3 | 148.5 | 3.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 450.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 460.0 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 545.6 | 144.2 | 3.78× faster |
| hstack | 1,024 elements | 1,355.1 | 357.7 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,760.0 | 1,250.0 | 3.81× faster |
| moveaxis | 16 × 64 | 2,076.0 | 544.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| integer operator.true divide | 3 elements, int64 | 533.9 | 139.7 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,150.0 | 3.83× faster |
| linspace: dtype=int64 | 512 samples | 3,985.0 | 1,040.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector addition | existing row, tuple as right operand | 449.4 | 117.1 | 3.84× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 433.4 | 112.9 | 3.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 428.3 | 111.2 | 3.85× faster |
| identity | 32 × 32 | 1,438.5 | 373.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector addition | existing row, tuple as left operand | 434.9 | 112.5 | 3.87× faster |
| deg2rad | 1,024 elements | 1,252.9 | 323.9 | 3.87× faster |
| 3D vector addition | existing row, tuple as left operand | 460.1 | 118.8 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,000.0 | 1,805.0 | 3.88× faster |
| matmul | 1,024 elements | 901.3 | 232.4 | 3.88× faster |
| radians | 1,024 elements | 1,249.4 | 321.9 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 456.1 | 117.3 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| broadcast shapes | 3 elements | 891.0 | 228.5 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.4 | 113.8 | 3.91× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| linspace: retstep=True | 512 samples | 3,210.0 | 820.0 | 3.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D vector subtraction | existing row, tuple as right operand | 463.9 | 118.0 | 3.93× faster |
| diff | 3 elements | 1,386.0 | 352.5 | 3.93× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,150.0 | 800.0 | 3.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.0 | 1,000.0 | 3.95× faster |
| ravel multi index | 3 elements | 635.5 | 160.0 | 3.97× faster |
| Output reuse: var | 512 × 3, float64 | 15,205.0 | 3,810.0 | 3.99× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,260.0 | 3.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 890.0 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,040.0 | 1,260.0 | 4.00× faster |
| 2D vector addition | existing row, tuple as right operand | 449.3 | 112.2 | 4.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,060.0 | 1,010.0 | 4.02× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 370.0 | 4.03× faster |
| isposinf | 1,024 elements | 1,377.0 | 341.0 | 4.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 477.4 | 118.2 | 4.04× faster |
| integer divide | 1,024 elements, int64 | 1,223.6 | 302.7 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as left operand | 455.3 | 112.5 | 4.05× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 420.0 | 4.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| broadcast shapes | 1,024 elements | 908.5 | 224.0 | 4.06× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 437.1 | 107.7 | 4.06× faster |
| Array method: all | 3 elements | 648.7 | 159.3 | 4.07× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 457.6 | 112.3 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 479.7 | 117.7 | 4.08× faster |
| rad2deg | 1,024 elements | 1,252.0 | 307.0 | 4.08× faster |
| integer true divide | 1,024 elements, int64 | 1,229.3 | 301.3 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 459.5 | 112.5 | 4.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 950.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| degrees | 1,024 elements | 1,223.7 | 297.4 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,815.0 | 680.0 | 4.14× faster |
| rollaxis | 16 × 64 | 503.0 | 121.5 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,350.0 | 4.15× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 200.0 | 4.15× faster |
| 3D vector subtraction | existing row, tuple as left operand | 469.0 | 113.0 | 4.15× faster |
| take | 3 elements | 712.5 | 171.5 | 4.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,250.0 | 4.16× faster |
| rollaxis | 1 × 3 | 505.0 | 121.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,400.0 | 570.0 | 4.21× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,250.8 | 296.8 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,070.0 | 3,800.0 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,700.0 | 3,000.0 | 4.23× faster |
| repeat | 1,024 elements | 1,875.5 | 443.0 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,000.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,472.0 | 5,305.2 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,360.0 | 6,925.0 | 4.24× faster |
| identity | 2 × 2 | 1,137.5 | 268.0 | 4.24× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,060.0 | 955.0 | 4.25× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,425.0 | 6,910.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,925.0 | 450.0 | 4.28× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 1,300.0 | 4.31× faster |
| zeros like: dtype=int | 8 elements | 820.0 | 190.0 | 4.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,250.0 | 4.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 530.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| hypot | 1,024 elements | 4,252.6 | 980.6 | 4.34× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 550.0 | 4.36× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 190.0 | 4.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,340.0 | 990.0 | 4.38× faster |
| clip | 1,024 elements | 1,637.9 | 372.7 | 4.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,000.0 | 4.40× faster |
| Array protocol: iter | 1,024 int64 elements | 21,709.0 | 4,931.2 | 4.40× faster |
| unique: return index | 512 elements | 8,720.0 | 1,980.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,785.0 | 6,275.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 700.0 | 4.43× faster |
| cumsum | 1,024 elements | 4,472.0 | 1,007.0 | 4.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 900.0 | 4.44× faster |
| Arguments: var correction | 512 × 3, float64 | 15,960.0 | 3,590.0 | 4.45× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 200.0 | 4.45× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 640.0 | 4.45× faster |
| moveaxis | 1 × 3 | 2,436.0 | 545.0 | 4.47× faster |
| indices | 32 × 32 | 2,555.5 | 571.5 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 960.0 | 4.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,250.0 | 4.48× faster |
| full like | 3 elements | 613.5 | 136.5 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| argwhere | 1,024 elements | 3,494.3 | 776.5 | 4.50× faster |
| Output reuse: stack | 512 × 3, float64 | 4,720.0 | 1,040.0 | 4.54× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 330.0 | 4.55× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,275.0 | 280.0 | 4.55× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,180.0 | 3,330.0 | 4.56× faster |
| Output reuse: round | 8 × 3, float64 | 730.0 | 160.0 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,515.0 | 6,235.0 | 4.57× faster |
| ptp | 1,024 elements | 1,614.0 | 351.5 | 4.59× faster |
| expand dims | 1,024 elements | 1,205.5 | 262.5 | 4.59× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,930.0 | 420.0 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| in-place mod | 1,024 elements | 2,300.0 | 500.0 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| around | 1,024 elements | 897.5 | 193.5 | 4.64× faster |
| expand dims | 3 elements | 1,220.0 | 263.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D vector cross product | pre-existing rows | 336.3 | 72.3 | 4.65× faster |
| Output reuse: take | 512 × 3, float64 | 2,005.0 | 430.0 | 4.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,435.0 | 520.0 | 4.68× faster |
| 2D vector dot product | pre-existing rows | 361.3 | 76.9 | 4.70× faster |
| array split | 1,024 elements | 4,382.0 | 929.0 | 4.72× faster |
| 3D vector dot product | pre-existing rows | 366.2 | 77.6 | 4.72× faster |
| operator.matmul | 3 elements | 444.0 | 94.0 | 4.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,800.0 | 380.0 | 4.74× faster |
| distance | 1,024 elements | 1,764.4 | 372.2 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| broadcast to | 3 elements | 1,597.0 | 334.5 | 4.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,050.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| full | 3 elements | 486.0 | 101.5 | 4.79× faster |
| round | 1,024 elements | 850.7 | 177.5 | 4.79× faster |
| interp.unordered | 3 elements | 561.0 | 116.5 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,980.0 | 1,030.0 | 4.83× faster |
| broadcast to | 1,024 elements | 1,641.0 | 339.0 | 4.84× faster |
| interp | 1,024 elements | 3,332.0 | 687.5 | 4.85× faster |
| repeat | 3 elements | 645.5 | 133.0 | 4.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| determinant | 32 × 32 | 6,199.4 | 1,264.1 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,355.0 | 480.0 | 4.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,200.0 | 4.92× faster |
| interp | 3 elements | 561.0 | 114.0 | 4.92× faster |
| dot | 3 elements | 365.1 | 73.9 | 4.94× faster |
| dot | 1,024 elements | 799.0 | 161.4 | 4.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,250.0 | 4.96× faster |
| split | 1,024 elements | 4,925.5 | 992.0 | 4.97× faster |
| meshgrid | two 3-element vectors | 7,220.5 | 1,453.5 | 4.97× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,335.0 | 470.0 | 4.97× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,230.0 | 650.0 | 4.97× faster |
| array split | 3 elements | 3,847.5 | 773.0 | 4.98× faster |
| operator.matmul | 1,024 elements | 880.5 | 176.5 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 1,050.0 | 210.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,800.0 | 5.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| split | 3 elements | 4,364.5 | 863.0 | 5.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 750.0 | 5.07× faster |
| prod | 1,024 elements | 2,231.5 | 440.0 | 5.07× faster |
| Array method: mean | 1,024 elements | 1,596.0 | 314.0 | 5.08× faster |
| inner | 1,024 elements | 891.5 | 175.0 | 5.09× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,580.0 | 700.0 | 5.11× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.0 | 920.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 340.0 | 5.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 190.0 | 5.21× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 490.0 | 5.22× faster |
| linalg.det | 32 × 32 | 6,261.8 | 1,198.1 | 5.23× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,780.0 | 340.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 320.0 | 5.25× faster |
| inner | 3 elements | 469.5 | 89.0 | 5.28× faster |
| array | 1,024 elements | 18,856.0 | 3,569.8 | 5.28× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,800.0 | 530.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| amax | 1,024 elements | 1,040.9 | 196.9 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,400.0 | 5.29× faster |
| amin | 1,024 elements | 1,037.7 | 195.6 | 5.31× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| Output reuse: sum | 8 × 3, float64 | 1,315.0 | 245.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| squared length | 1,024 elements | 829.7 | 154.2 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| hstack | 3 elements | 899.7 | 166.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| nonzero | 1,024 elements | 2,295.0 | 422.5 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 800.0 | 5.44× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| Arguments: unique options | 512 elements | 16,615.0 | 3,020.0 | 5.50× faster |
| bincount | 1,024 elements | 1,244.0 | 225.5 | 5.52× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,105.0 | 925.0 | 5.52× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,185.0 | 575.0 | 5.54× faster |
| Output reuse: prod | 8 × 3, float64 | 1,275.0 | 230.0 | 5.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.0 | 280.0 | 5.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 1,800.0 | 5.61× faster |
| flatnonzero | 1,024 elements | 2,717.0 | 479.0 | 5.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| Output reuse: amax | 8 × 3, float64 | 1,365.0 | 240.0 | 5.69× faster |
| Array method: mean | 3 elements | 1,400.5 | 246.0 | 5.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,790.0 | 2,930.0 | 5.73× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 150.0 | 5.73× faster |
| argmin | 1,024 elements | 1,055.0 | 183.0 | 5.77× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 330.0 | 5.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,970.0 | 510.0 | 5.82× faster |
| 3D vector squared length | pre-existing rows | 405.9 | 69.6 | 5.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,254.9 | 214.7 | 5.84× faster |
| isclose | 1,024 elements | 10,274.5 | 1,757.5 | 5.85× faster |
| ones | 3 elements | 538.7 | 92.1 | 5.85× faster |
| 2D vector squared length | pre-existing rows | 403.1 | 68.9 | 5.85× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,395.0 | 1,260.0 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,310.0 | 1,750.0 | 5.89× faster |
| ravel multi index | 1,024 elements | 3,729.0 | 632.0 | 5.90× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 235.0 | 5.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,080.0 | 1,700.0 | 5.93× faster |
| squared length | 3 elements | 413.3 | 69.7 | 5.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.0 | 1,700.0 | 5.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,875.0 | 480.0 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,740.0 | 290.0 | 6.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 220.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,410.0 | 6.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,845.0 | 470.0 | 6.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 480.0 | 6.08× faster |
| diagflat | 32 elements | 2,572.5 | 420.0 | 6.13× faster |
| zeros like | 1,024 elements | 917.1 | 149.7 | 6.13× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,940.0 | 1,120.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,260.0 | 1,170.0 | 6.21× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| unique: return index | 8 elements | 2,755.0 | 440.0 | 6.26× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,255.0 | 200.0 | 6.28× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,530.0 | 880.0 | 6.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,750.0 | 6.34× faster |
| around | 3 elements | 739.0 | 116.0 | 6.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 2,000.0 | 6.40× faster |
| sum | 1,024 elements | 1,123.8 | 173.4 | 6.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,285.0 | 1,120.0 | 6.50× faster |
| argmax | 3 elements | 772.5 | 118.5 | 6.52× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,505.0 | 2,360.0 | 6.57× faster |
| linspace: dtype=int64 | 8 samples | 3,285.0 | 500.0 | 6.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 430.0 | 6.63× faster |
| argmin | 3 elements | 788.5 | 118.0 | 6.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 190.0 | 6.68× faster |
| random.uniform | 3 elements | 1,114.5 | 164.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| linspace | 1,024 elements | 3,414.9 | 500.4 | 6.82× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,050.0 | 6.95× faster |
| tile | 1,024 elements | 2,222.5 | 319.5 | 6.96× faster |
| ones like | 3 elements | 772.5 | 111.0 | 6.96× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 185.0 | 6.97× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 150.0 | 7.00× faster |
| allclose | 1,024 elements | 11,531.5 | 1,644.0 | 7.01× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 250.0 | 7.04× faster |
| searchsorted | 3 elements | 648.0 | 91.5 | 7.08× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 1,700.0 | 7.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 550.0 | 7.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 550.0 | 7.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 250.0 | 7.12× faster |
| linspace: retstep=True | 8 samples | 2,635.0 | 370.0 | 7.12× faster |
| argsort | 3 elements, non-monotonic | 906.0 | 126.5 | 7.16× faster |
| outer | 3 elements | 1,089.0 | 152.0 | 7.16× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 340.0 | 7.18× faster |
| zeros like | 3 elements | 669.0 | 93.0 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| Arguments: interp period | 8 elements | 5,835.0 | 810.0 | 7.20× faster |
| round | 3 elements | 693.0 | 96.0 | 7.22× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,450.0 | 470.0 | 7.34× faster |
| linspace: dtype=bool | 8 samples | 3,245.0 | 440.0 | 7.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 185.0 | 7.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| diagflat | 3 elements | 2,351.5 | 312.5 | 7.52× faster |
| ptp | 3 elements | 1,381.5 | 182.0 | 7.59× faster |
| any | 3 elements | 1,241.5 | 159.5 | 7.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| isneginf | 3 elements | 823.5 | 104.5 | 7.88× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,710.0 | 3,470.0 | 7.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| prod | 3 elements | 967.5 | 120.5 | 8.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 800.0 | 8.06× faster |
| nansum | 1,024 elements, finite/NaN | 4,399.5 | 545.0 | 8.07× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,240.0 | 3,620.0 | 8.08× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,865.0 | 3,445.0 | 8.09× faster |
| interp.unordered | 1,024 elements | 42,378.0 | 5,229.0 | 8.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,445.0 | 3,500.0 | 8.13× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,410.0 | 3,470.0 | 8.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,275.0 | 1,725.0 | 8.28× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 280.0 | 8.29× faster |
| indices | 2 × 2 | 1,795.5 | 216.5 | 8.29× faster |
| cumsum | 3 elements | 1,057.5 | 127.0 | 8.33× faster |
| cumprod | 3 elements | 1,006.8 | 120.8 | 8.33× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 29,980.1 | 3,595.0 | 8.34× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,835.0 | 220.0 | 8.34× faster |
| amax | 3 elements | 908.9 | 108.9 | 8.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,660.0 | 3,640.0 | 8.42× faster |
| any | 1,024 elements | 1,364.0 | 161.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| amin | 3 elements | 905.9 | 106.5 | 8.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,540.0 | 3,460.0 | 8.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| sum | 3 elements | 941.5 | 109.4 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| squared distance | 3 elements | 630.8 | 72.3 | 8.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 3D vector squared distance | pre-existing rows | 647.0 | 73.2 | 8.84× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,955.0 | 220.0 | 8.89× faster |
| std | 1,024 elements | 6,310.0 | 704.5 | 8.96× faster |
| var | 1,024 elements | 5,906.0 | 653.5 | 9.04× faster |
| cross | 1,024 × 3 | 16,305.0 | 1,799.6 | 9.06× faster |
| 2D vector squared distance | pre-existing rows | 664.0 | 73.1 | 9.08× faster |
| sin | 1,024 elements | 3,933.0 | 432.8 | 9.09× faster |
| 3D vector length (norm) | pre-existing rows | 756.5 | 83.2 | 9.09× faster |
| mean | 1,024 elements | 1,914.5 | 210.5 | 9.10× faster |
| 2D vector length (norm) | pre-existing rows | 764.3 | 83.8 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| clip | 3 elements | 1,372.7 | 150.1 | 9.15× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 180.0 | 9.22× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,800.0 | 195.0 | 9.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| linalg.norm | 3 elements | 750.4 | 79.8 | 9.40× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 520.0 | 9.42× faster |
| roll | 1,024 elements | 4,569.5 | 466.0 | 9.81× faster |
| isposinf | 3 elements | 1,031.5 | 105.0 | 9.82× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 240.0 | 9.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 600.0 | 9.92× faster |
| interp.periodic | 3 elements | 5,708.0 | 575.5 | 9.92× faster |
| 2D vector distance | pre-existing rows | 1,043.1 | 103.4 | 10.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,510.0 | 840.0 | 10.13× faster |
| 3D vector distance | pre-existing rows | 1,047.4 | 103.3 | 10.14× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| fabs | 1,024 elements | 2,194.5 | 215.5 | 10.18× faster |
| distance | 3 elements | 1,048.7 | 102.3 | 10.25× faster |
| all | 3 elements | 1,142.0 | 111.1 | 10.28× faster |
| tan | 1,024 elements | 4,412.6 | 428.0 | 10.31× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,860.0 | 1,883.5 | 10.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,025.0 | 470.0 | 10.69× faster |
| cos | 1,024 elements | 4,608.5 | 428.7 | 10.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,650.0 | 600.0 | 11.08× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,995.0 | 180.0 | 11.08× faster |
| Output reuse: std | 8 × 3, float64 | 5,590.0 | 500.0 | 11.18× faster |
| Output reuse: var | 8 × 3, float64 | 5,330.0 | 475.0 | 11.22× faster |
| nansum | 3 elements, finite/NaN | 2,307.5 | 203.5 | 11.34× faster |
| linalg.det | 3 × 3 | 1,467.3 | 129.1 | 11.37× faster |
| determinant | 3 × 3 | 1,474.4 | 128.8 | 11.45× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,862.0 | 1,643.5 | 11.48× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,765.0 | 240.0 | 11.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 265.0 | 11.62× faster |
| mean | 3 elements | 1,728.5 | 147.5 | 11.72× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,155.0 | 2,270.0 | 12.40× faster |
| linspace | 3 elements | 2,629.1 | 211.0 | 12.46× faster |
| unique: return counts | 8 elements | 5,050.0 | 400.0 | 12.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 16,215.0 | 1,250.0 | 12.97× faster |
| 2D vector normalization | pre-existing rows | 1,196.5 | 91.2 | 13.12× faster |
| Arguments: unique equal nan | 8 elements | 5,030.0 | 380.0 | 13.24× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,750.0 | 2,240.0 | 13.28× faster |
| normalize | 3 elements | 1,209.1 | 90.6 | 13.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,665.0 | 570.0 | 13.45× faster |
| random.randint | 3 elements | 2,724.5 | 202.0 | 13.49× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,860.0 | 2,280.0 | 13.54× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,600.0 | 2,170.0 | 13.64× faster |
| 3D vector normalization | pre-existing rows | 1,251.1 | 91.7 | 13.64× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,605.0 | 2,360.0 | 13.82× faster |
| argwhere | 3 elements | 1,615.8 | 116.3 | 13.89× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,775.0 | 620.0 | 14.15× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,455.0 | 385.0 | 14.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,765.0 | 2,100.0 | 14.17× faster |
| Arguments: var correction | 8 × 3, float64 | 5,390.0 | 380.0 | 14.18× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,950.0 | 560.0 | 14.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 31,770.0 | 2,185.0 | 14.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 31,720.0 | 2,170.0 | 14.62× faster |
| roll | 3 elements | 4,251.5 | 290.5 | 14.64× faster |
| Arguments: unique options | 8 elements | 8,760.0 | 580.0 | 15.10× faster |
| Arguments: std correction | 8 × 3, float64 | 5,660.0 | 370.0 | 15.30× faster |
| tile | 3 elements | 2,028.5 | 132.0 | 15.37× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,725.0 | 370.0 | 15.47× faster |
| nanmax | 3 elements, finite/NaN | 1,802.0 | 116.0 | 15.53× faster |
| nanmin | 3 elements, finite/NaN | 1,778.5 | 114.0 | 15.60× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,655.0 | 340.0 | 16.63× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,370.0 | 320.0 | 16.78× faster |
| Array protocol: contains | 3 int64 elements | 1,099.4 | 65.5 | 16.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 28,105.0 | 1,590.0 | 17.68× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 29,050.0 | 1,580.0 | 18.39× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,755.0 | 1,560.0 | 18.43× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 29,350.0 | 1,590.0 | 18.46× faster |
| unique | 1,024 elements | 8,705.2 | 467.5 | 18.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,190.0 | 810.0 | 19.99× faster |
| unique | 3 elements | 4,700.0 | 223.4 | 21.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,540.0 | 680.0 | 28.74× faster |
| unique: axis=0, return index | 8 × 2 | 15,980.0 | 555.0 | 28.79× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,160.0 | 740.0 | 31.30× faster |
| unique: axis=0, return counts | 512 × 2 | 143,020.1 | 4,525.0 | 31.61× faster |
| isclose | 3 elements | 8,396.0 | 256.0 | 32.80× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 151,815.0 | 4,605.0 | 32.97× faster |
| unique: axis=0, return counts | 8 × 2 | 19,145.0 | 560.0 | 34.19× faster |
| std | 3 elements | 5,595.5 | 162.0 | 34.54× faster |
| unique: axis=0, return index | 512 × 2 | 150,955.0 | 4,060.0 | 37.18× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 199,260.0 | 5,030.0 | 39.61× faster |
| var | 3 elements | 5,069.5 | 120.5 | 42.07× faster |
| allclose | 3 elements | 9,548.0 | 142.5 | 67.00× faster |
| Array protocol: repr | 3 int64 elements | 12,969.0 | 111.8 | 116.00× faster |
| 3D vector cross product | pre-existing rows | 11,064.0 | 94.2 | 117.45× faster |
| cross | 3 elements | 11,019.5 | 93.3 | 118.11× faster |
| coplanar | 4 points | 13,647.0 | 51.5 | 264.99× faster |
| coplanar | 1,024 points | 691,464.2 | 979.5 | 705.94× faster |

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
