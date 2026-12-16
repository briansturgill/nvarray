# nvarray full benchmark (aarch64, linux)

**2026-12-16 13:14 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.79× faster** · Average nvarray vs NumPy: **4.34× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 66.0 | 69.0 | 1.05× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 54.1 | 56.2 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.0 | 56.2 | 1.00× slower |
| Array method: tolist | 3 elements | 133.2 | 132.8 | 1.00× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,289.0 | 73,447.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,487.5 | 83,439.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 223.5 | 205.6 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 76,669.5 | 70,362.5 | 1.09× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,535.0 | 54,162.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 16,963.5 | 15,414.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 281.0 | 254.3 | 1.10× faster |
| Array method: tobytes | 3 elements | 97.9 | 88.4 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 247.5 | 218.5 | 1.13× faster |
| Array method: reshape | 1,024 elements | 182.0 | 158.3 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 3 elements | 193.5 | 166.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 190.0 | 162.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.0 | 125.0 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,305.5 | 1,043.9 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,399.7 | 1,117.5 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 165.0 | 130.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 113.8 | 88.3 | 1.29× faster |
| zeros | 1,024 elements | 217.8 | 168.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 810.0 | 610.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: ravel | 3 elements | 120.1 | 88.4 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,195.0 | 9,630.0 | 1.37× faster |
| Array method: reshape | 3 elements | 188.0 | 135.8 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,195.0 | 9,485.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 1,000.0 | 1.45× faster |
| empty | 1,024 elements | 165.6 | 114.2 | 1.45× faster |
| random.seed | seed value | 1,383.0 | 952.0 | 1.45× faster |
| empty | 3 elements | 138.1 | 94.1 | 1.47× faster |
| nvarray | 1,024 elements | 217.6 | 148.0 | 1.47× faster |
| random.rand | 1,024 elements | 3,739.0 | 2,514.5 | 1.49× faster |
| indices | 32 × 32 | 2,403.0 | 1,615.5 | 1.49× faster |
| nvarray | 3 elements | 152.1 | 102.1 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,165.0 | 9,410.0 | 1.51× faster |
| multiply | 1,024 elements | 474.9 | 314.7 | 1.51× faster |
| sqrt | 1,024 elements | 632.6 | 418.4 | 1.51× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| float64 | scalar 1,024 | 124.0 | 81.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| arctan | 1,024 elements | 3,408.5 | 2,227.5 | 1.53× faster |
| float64 | scalar 3 | 124.0 | 81.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| zeros | 3 elements | 142.8 | 92.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| iterable | 1,024 elements | 117.5 | 75.5 | 1.56× faster |
| iterable | 3 elements | 118.0 | 75.5 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,160.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| remainder | 3 elements | 271.4 | 171.2 | 1.59× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 437.7 | 275.7 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 429.6 | 270.4 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,850.0 | 1.59× faster |
| sqrt out | 512 elements | 510.0 | 320.0 | 1.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,100.0 | 1.62× faster |
| isnan | 1,024 elements | 383.5 | 237.0 | 1.62× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,310.0 | 3,890.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 443.0 | 272.3 | 1.63× faster |
| floor divide | 1,024 elements | 4,861.4 | 2,986.9 | 1.63× faster |
| isinf | 1,024 elements | 386.0 | 237.0 | 1.63× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,325.0 | 3,880.0 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 375.0 | 230.0 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 491.9 | 301.1 | 1.63× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| integer less | 1,024 elements, int64 | 443.8 | 271.1 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| integer less equal | 1,024 elements, int64 | 425.9 | 258.1 | 1.65× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,550.0 | 1.66× faster |
| trunc | 3 elements | 256.5 | 154.5 | 1.66× faster |
| equal | 1,024 elements | 443.8 | 267.3 | 1.66× faster |
| Output reuse: isnan | 512 × 3, float64 | 465.0 | 280.0 | 1.66× faster |
| mod | 3 elements | 272.3 | 163.7 | 1.66× faster |
| less | 1,024 elements | 431.0 | 258.9 | 1.66× faster |
| greater | 1,024 elements | 453.5 | 272.1 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| less equal | 1,024 elements | 431.5 | 258.7 | 1.67× faster |
| Array method: copy | 1,024 elements | 326.1 | 194.8 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,562.8 | 1,524.8 | 1.68× faster |
| Array method: all | 1,024 elements | 827.7 | 491.0 | 1.69× faster |
| integer multiply | 1,024 elements, int64 | 637.7 | 377.8 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| deg2rad | 3 elements | 244.4 | 144.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| radians | 3 elements | 233.8 | 137.1 | 1.71× faster |
| Output reuse: multiply | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,216.3 | 1,878.5 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: add | 512 × 3, float64 | 720.0 | 420.0 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 509.0 | 296.2 | 1.72× faster |
| integer greater equal | 1,024 elements, int64 | 442.4 | 256.9 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 444.6 | 258.1 | 1.72× faster |
| arcsinh | 1,024 elements | 6,898.0 | 4,002.0 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 444.2 | 257.7 | 1.72× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| greater equal | 1,024 elements | 457.0 | 264.3 | 1.73× faster |
| Output reuse: subtract | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| array | 3 elements | 247.4 | 142.8 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 509.3 | 293.6 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 525.7 | 302.4 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,255.0 | 720.0 | 1.74× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 275.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Array method: flatten | 1,024 elements | 339.1 | 193.1 | 1.76× faster |
| Array method: copy | 3 elements | 182.2 | 103.7 | 1.76× faster |
| integer operator.equal | 1,024 elements, int64 | 451.0 | 256.6 | 1.76× faster |
| integer not equal | 1,024 elements, int64 | 476.1 | 270.6 | 1.76× faster |
| bitwise xor | 1,024 elements | 544.0 | 309.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,535.0 | 5,970.0 | 1.76× faster |
| bitwise or | 1,024 elements | 518.2 | 293.0 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 480.0 | 1.77× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| concatenate | 1,024 elements | 698.5 | 392.0 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| bitwise and | 1,024 elements | 529.8 | 296.6 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 668.2 | 373.5 | 1.79× faster |
| ndim | 1,024 elements | 169.5 | 94.5 | 1.79× faster |
| sin out | 8 elements | 350.0 | 195.0 | 1.79× faster |
| logical and | 1,024 elements | 777.2 | 432.6 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| trunc | 1,024 elements | 425.0 | 235.5 | 1.80× faster |
| fabs | 3 elements | 252.0 | 139.5 | 1.81× faster |
| Output reuse: tan | 512 × 3, float64 | 5,830.0 | 3,220.0 | 1.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,130.0 | 1,175.0 | 1.81× faster |
| Array method: flatten | 3 elements | 187.4 | 103.3 | 1.81× faster |
| not equal | 1,024 elements | 473.5 | 260.8 | 1.82× faster |
| rad2deg | 3 elements | 234.1 | 128.9 | 1.82× faster |
| fromiter | 3 elements | 448.0 | 246.5 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| frombuffer.writable | 3 elements | 183.0 | 100.5 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 620.0 | 340.0 | 1.82× faster |
| arcsinh | 3 elements | 256.5 | 140.5 | 1.83× faster |
| ndim | 3 elements | 168.0 | 92.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| operator.xor | 1,024 elements | 538.3 | 293.3 | 1.84× faster |
| sinh | 3 elements | 252.5 | 137.5 | 1.84× faster |
| integer operator.less equal | 1,024 elements, int64 | 480.6 | 261.7 | 1.84× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.0 | 500.0 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| exp | 1,024 elements | 3,197.0 | 1,730.0 | 1.85× faster |
| logical or | 1,024 elements | 818.6 | 442.9 | 1.85× faster |
| frombuffer.writable | 1,024 elements | 183.0 | 99.0 | 1.85× faster |
| integer add | 3 elements, int64 | 267.9 | 144.8 | 1.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 735.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,450.0 | 5,100.0 | 1.85× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| Arguments: bincount weights | 512 elements | 1,010.0 | 545.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,200.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: maximum | 512 × 3, float64 | 930.0 | 500.0 | 1.86× faster |
| Output reuse: degrees | 8 × 3, float64 | 335.0 | 180.0 | 1.86× faster |
| random.uniform | 1,024 elements | 4,776.5 | 2,565.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,351.8 | 2,336.3 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 458.4 | 246.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 2,200.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| arcsin | 3 elements | 243.5 | 130.5 | 1.87× faster |
| Output reuse: negative | 512 × 3, float64 | 505.0 | 270.0 | 1.87× faster |
| empty like | 3 elements | 211.5 | 113.0 | 1.87× faster |
| concatenate | 3 elements | 391.0 | 208.5 | 1.88× faster |
| Output reuse: divide | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 4,630.0 | 2,465.0 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 484.7 | 257.5 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 462.0 | 245.3 | 1.88× faster |
| fmin | 1,024 elements | 454.5 | 241.0 | 1.89× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| divide | 1,024 elements | 504.7 | 266.4 | 1.89× faster |
| divide | 3 elements | 256.5 | 135.3 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 1,840.0 | 970.0 | 1.90× faster |
| floor divide | 3 elements | 274.3 | 144.6 | 1.90× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 645.0 | 340.0 | 1.90× faster |
| exp | 3 elements | 236.5 | 124.5 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| fmax | 1,024 elements | 455.0 | 239.0 | 1.90× faster |
| log1p | 3 elements | 248.5 | 130.5 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 210.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| copy | 1,024 elements | 480.5 | 251.5 | 1.91× faster |
| arctan | 3 elements | 240.0 | 125.5 | 1.91× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Arguments: take clip | 512 × 3, float64 | 1,915.0 | 1,000.0 | 1.91× faster |
| true divide | 1,024 elements | 511.4 | 267.0 | 1.92× faster |
| log10 | 3 elements | 251.0 | 131.0 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 500.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| logical not | 1,024 elements | 714.2 | 371.1 | 1.92× faster |
| degrees | 3 elements | 235.8 | 122.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| expm1 | 3 elements | 247.0 | 128.0 | 1.93× faster |
| unique: return counts | 512 elements | 7,780.0 | 4,020.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,650.0 | 1.94× faster |
| log2 | 3 elements | 240.5 | 124.0 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| true divide | 3 elements | 265.8 | 136.9 | 1.94× faster |
| subtract | 1,024 elements | 473.6 | 243.5 | 1.94× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 780.0 | 400.0 | 1.95× faster |
| rint | 1,024 elements | 373.5 | 191.5 | 1.95× faster |
| logical or | 3 elements | 267.4 | 137.1 | 1.95× faster |
| log | 3 elements | 241.0 | 123.5 | 1.95× faster |
| integer multiply | 3 elements, int64 | 260.6 | 133.5 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 210.0 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,680.0 | 860.0 | 1.95× faster |
| integer subtract | 3 elements, int64 | 272.6 | 138.8 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| Output reuse: greater equal | 512 × 3, float64 | 620.0 | 315.0 | 1.97× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| square | 1,024 elements | 418.5 | 212.5 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 3,700.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,300.0 | 1.98× faster |
| column stack | 1,024 elements | 1,654.5 | 833.0 | 1.99× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,100.0 | 8,100.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 247.5 | 124.5 | 1.99× faster |
| log1p | 1,024 elements | 4,980.0 | 2,496.5 | 1.99× faster |
| Array method: astype | 3 elements | 233.3 | 116.8 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 760.0 | 380.0 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,150.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| fmin.different | 1,024 elements | 423.0 | 211.5 | 2.00× faster |
| 2D vector component-wise division | pre-existing rows | 280.2 | 139.6 | 2.01× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 885.0 | 440.0 | 2.01× faster |
| integer divmod | 3 elements, int64 | 614.2 | 304.8 | 2.02× faster |
| minimum | 1,024 elements | 456.3 | 226.3 | 2.02× faster |
| expm1 | 1,024 elements | 3,908.5 | 1,938.0 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 580.0 | 2.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 530.0 | 2.02× faster |
| Array method: min | 1,024 elements | 515.3 | 254.6 | 2.02× faster |
| arctan2 | 3 elements | 282.2 | 139.0 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,320.0 | 650.0 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 426.5 | 209.5 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,150.0 | 2.04× faster |
| 3D vector component-wise division | pre-existing rows | 283.5 | 138.9 | 2.04× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| sign | 1,024 elements | 746.8 | 365.2 | 2.04× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 430.0 | 2.05× faster |
| add | 1,024 elements | 462.7 | 225.9 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.0 | 290.0 | 2.05× faster |
| bitwise xor | 3 elements | 262.6 | 127.6 | 2.06× faster |
| maximum | 1,024 elements | 458.8 | 222.9 | 2.06× faster |
| right shift | 3 elements | 261.2 | 126.8 | 2.06× faster |
| bitwise and | 3 elements | 263.1 | 127.7 | 2.06× faster |
| isscalar | 3 elements | 532.0 | 258.0 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: logical not | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 266.6 | 129.2 | 2.06× faster |
| integer negative | 1,024 elements, int64 | 408.1 | 197.6 | 2.07× faster |
| integer power | 3 elements, int64 | 256.9 | 124.1 | 2.07× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| logical xor | 3 elements | 274.0 | 132.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| interp.periodic | 1,024 elements | 25,710.5 | 12,332.0 | 2.08× faster |
| logical and | 3 elements | 267.7 | 128.2 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 3,996.2 | 1,911.2 | 2.09× faster |
| signbit | 3 elements | 252.0 | 120.5 | 2.09× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,400.0 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,850.0 | 2,790.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.5 | 2.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 450.0 | 2.11× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| Output reuse: floor divide | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| empty like | 1,024 elements | 237.5 | 112.5 | 2.11× faster |
| signbit | 1,024 elements | 359.0 | 170.0 | 2.11× faster |
| rint | 3 elements | 234.5 | 111.0 | 2.11× faster |
| copy | 3 elements | 327.5 | 155.0 | 2.11× faster |
| operator.divmod | 3 elements | 639.2 | 302.5 | 2.11× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| isfinite | 1,024 elements | 378.5 | 178.5 | 2.12× faster |
| isnan | 3 elements | 258.0 | 121.5 | 2.12× faster |
| bitwise or | 3 elements | 273.3 | 128.7 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 240.0 | 2.12× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 400.0 | 2.12× faster |
| size | 1,024 elements | 209.5 | 98.5 | 2.13× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| integer greater equal | 3 elements, int64 | 263.0 | 123.3 | 2.13× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: sqrt | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: rint | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| square | 3 elements | 254.0 | 119.0 | 2.13× faster |
| Output reuse: sinh | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 288.0 | 134.8 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,850.0 | 3,200.0 | 2.14× faster |
| isinf | 3 elements | 254.0 | 118.5 | 2.14× faster |
| size | 3 elements | 209.0 | 97.5 | 2.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,400.0 | 5,300.0 | 2.15× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| isscalar | 1,024 elements | 535.5 | 248.5 | 2.15× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,490.0 | 690.0 | 2.16× faster |
| integer greater | 3 elements, int64 | 258.9 | 119.7 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| right shift | 1,024 elements | 592.7 | 273.1 | 2.17× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,630.0 | 750.0 | 2.17× faster |
| equal | 3 elements | 268.3 | 123.4 | 2.17× faster |
| ceil | 1,024 elements | 407.3 | 187.1 | 2.18× faster |
| hypot | 3 elements | 271.4 | 124.4 | 2.18× faster |
| integer operator.add | 3 elements, int64 | 287.6 | 131.7 | 2.18× faster |
| integer pow | 3 elements, int64 | 272.2 | 124.6 | 2.18× faster |
| Array method: astype | 1,024 elements | 499.0 | 228.4 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.6 | 105.3 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: negative | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: floor | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: isnan | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| left shift | 1,024 elements | 544.8 | 247.6 | 2.20× faster |
| integer less | 3 elements, int64 | 258.6 | 117.5 | 2.20× faster |
| sin | 3 elements | 252.3 | 114.6 | 2.20× faster |
| isfinite | 3 elements | 262.5 | 119.0 | 2.21× faster |
| integer minimum | 3 elements, int64 | 257.9 | 116.9 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,800.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| negative | 1,024 elements | 414.1 | 187.5 | 2.21× faster |
| Output reuse: power | 512 × 3, float64 | 10,690.0 | 4,840.0 | 2.21× faster |
| Output reuse: expm1 | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| left shift | 3 elements | 275.0 | 124.3 | 2.21× faster |
| copysign | 1,024 elements | 708.0 | 320.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 502.8 | 227.1 | 2.21× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 185.0 | 2.22× faster |
| integer not equal | 3 elements, int64 | 274.7 | 123.9 | 2.22× faster |
| Output reuse: cos | 512 × 3, float64 | 5,530.0 | 2,490.0 | 2.22× faster |
| integer remainder | 3 elements, int64 | 258.2 | 116.2 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: log2 | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| arcsin | 1,024 elements | 4,043.0 | 1,815.5 | 2.23× faster |
| Array method: max | 1,024 elements | 543.4 | 243.8 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| integer maximum | 3 elements, int64 | 261.3 | 117.1 | 2.23× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,095.0 | 490.0 | 2.23× faster |
| floor | 1,024 elements | 401.6 | 179.6 | 2.24× faster |
| integer operator.subtract | 3 elements, int64 | 286.9 | 128.2 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,600.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| Output reuse: remainder | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| copysign | 3 elements | 257.0 | 114.5 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,950.0 | 2.25× faster |
| integer less equal | 3 elements, int64 | 275.6 | 122.2 | 2.26× faster |
| vstack | 1,024 elements | 1,585.0 | 702.0 | 2.26× faster |
| tan | 3 elements | 241.2 | 106.6 | 2.26× faster |
| Output reuse: arccos | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| greater | 3 elements | 279.9 | 123.6 | 2.26× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,310.0 | 1,020.0 | 2.26× faster |
| abs | 1,024 elements | 417.6 | 184.3 | 2.27× faster |
| Output reuse: fabs | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| Output reuse: invert | 512 × 3, int64 | 590.0 | 260.0 | 2.27× faster |
| arccos | 3 elements | 253.4 | 111.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 4,750.0 | 2.27× faster |
| operator.xor | 3 elements | 290.2 | 127.6 | 2.27× faster |
| less equal | 3 elements | 281.9 | 123.9 | 2.28× faster |
| integer equal | 3 elements, int64 | 265.6 | 116.7 | 2.28× faster |
| cos | 3 elements | 240.5 | 105.6 | 2.28× faster |
| bincount | 3 elements | 254.0 | 111.5 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| minimum | 3 elements | 266.5 | 116.5 | 2.29× faster |
| absolute | 1,024 elements | 421.9 | 184.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| integer operator.power | 3 elements, int64 | 280.9 | 122.1 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| integer mod | 3 elements, int64 | 269.0 | 116.4 | 2.31× faster |
| integer operator.negative | 1,024 elements, int64 | 454.6 | 196.7 | 2.31× faster |
| atleast 1d | 1,024 elements | 207.0 | 89.5 | 2.31× faster |
| bitwise not | 3 elements | 247.1 | 106.7 | 2.32× faster |
| operator.divmod | 1,024 elements | 1,933.1 | 834.5 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,950.0 | 3,000.0 | 2.32× faster |
| less | 3 elements | 274.1 | 118.3 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| operator.right shift | 1,024 elements | 593.3 | 255.6 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,550.0 | 2.32× faster |
| atleast 2d | 3 elements | 377.5 | 162.5 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| atleast 2d | 1,024 elements | 379.0 | 162.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,050.0 | 450.0 | 2.33× faster |
| maximum | 3 elements | 266.4 | 114.1 | 2.33× faster |
| fmax | 3 elements | 269.0 | 115.0 | 2.34× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,615.0 | 690.0 | 2.34× faster |
| nonzero | 3 elements | 413.5 | 176.5 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,060.0 | 4,710.0 | 2.35× faster |
| integer negative | 3 elements, int64 | 234.1 | 99.6 | 2.35× faster |
| column stack | 3 elements | 1,148.5 | 488.0 | 2.35× faster |
| integer absolute | 1,024 elements, int64 | 465.2 | 197.6 | 2.35× faster |
| operator.right shift | 3 elements | 288.4 | 122.5 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| greater equal | 3 elements | 280.5 | 119.0 | 2.36× faster |
| array equiv | 1,024 elements | 1,251.5 | 530.0 | 2.36× faster |
| bitwise invert | 3 elements | 246.7 | 104.4 | 2.36× faster |
| integer operator.bitwise or | 3 elements, int64 | 287.4 | 121.6 | 2.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 2,630.0 | 2.37× faster |
| reshape | 1,024 elements | 534.5 | 226.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 4,600.0 | 2.37× faster |
| unravel index | 3 elements | 505.0 | 213.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| fmin | 3 elements | 272.5 | 114.5 | 2.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,310.0 | 550.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 523.8 | 219.4 | 2.39× faster |
| operator.left shift | 3 elements | 292.1 | 122.3 | 2.39× faster |
| logical not | 3 elements | 247.2 | 103.5 | 2.39× faster |
| not equal | 3 elements | 281.0 | 117.6 | 2.39× faster |
| pow | 1,024 elements | 6,836.2 | 2,859.8 | 2.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,460.0 | 2,700.0 | 2.39× faster |
| operator.floordiv | 3 elements | 307.4 | 128.4 | 2.39× faster |
| integer operator.greater | 3 elements, int64 | 298.0 | 124.4 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| invert | 3 elements | 240.8 | 100.2 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,200.0 | 2.40× faster |
| integer operator.bitwise and | 3 elements, int64 | 291.7 | 121.3 | 2.40× faster |
| integer abs | 3 elements, int64 | 233.0 | 96.7 | 2.41× faster |
| operator.left shift | 1,024 elements | 564.2 | 233.6 | 2.42× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.greater equal | 3 elements, int64 | 284.9 | 117.7 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| sqrt | 3 elements | 232.2 | 95.9 | 2.42× faster |
| divmod | 1,024 elements | 5,509.0 | 2,270.8 | 2.43× faster |
| diag | 32 elements | 958.5 | 395.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,200.0 | 2.43× faster |
| atleast 1d | 3 elements | 216.5 | 89.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,645.5 | 3,956.5 | 2.44× faster |
| power | 1,024 elements | 7,209.9 | 2,956.1 | 2.44× faster |
| integer absolute | 3 elements, int64 | 244.4 | 100.2 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 283.1 | 116.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 465.0 | 190.0 | 2.45× faster |
| integer operator.less | 3 elements, int64 | 285.8 | 116.7 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| integer positive | 1,024 elements, int64 | 457.2 | 186.2 | 2.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,273.1 | 517.3 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,400.0 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 290.8 | 118.0 | 2.46× faster |
| integer operator.less equal | 3 elements, int64 | 288.9 | 117.2 | 2.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,110.0 | 1,260.0 | 2.47× faster |
| sign | 3 elements | 253.4 | 102.6 | 2.47× faster |
| bool | scalar 3 | 184.0 | 74.5 | 2.47× faster |
| integer operator.not equal | 3 elements, int64 | 292.0 | 118.1 | 2.47× faster |
| integer abs | 1,024 elements, int64 | 463.9 | 187.5 | 2.47× faster |
| operator.floordiv | 1,024 elements | 1,293.2 | 522.6 | 2.47× faster |
| bool | scalar 1,024 | 184.5 | 74.5 | 2.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,710.0 | 1,090.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,500.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,500.0 | 2.49× faster |
| full | 1,024 elements | 704.5 | 282.5 | 2.49× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 501.5 | 200.4 | 2.50× faster |
| around.decimals | 1,024 elements | 2,141.5 | 854.5 | 2.51× faster |
| negative | 3 elements | 240.7 | 96.0 | 2.51× faster |
| integer positive | 3 elements, int64 | 243.1 | 96.9 | 2.51× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,505.0 | 2,990.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| power | 3 elements | 284.6 | 113.1 | 2.52× faster |
| positive | 3 elements | 241.3 | 95.8 | 2.52× faster |
| diag | 3 elements | 738.5 | 293.0 | 2.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,150.0 | 2.52× faster |
| arccos | 1,024 elements | 4,573.8 | 1,813.2 | 2.52× faster |
| frombuffer | 3 elements | 221.0 | 87.5 | 2.53× faster |
| Array method: prod | 3 elements | 474.5 | 187.5 | 2.53× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 2,090.0 | 2.53× faster |
| integer divmod | 1,024 elements, int64 | 1,937.9 | 765.2 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,300.0 | 2.53× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,300.0 | 2,090.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,580.0 | 1,410.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,650.0 | 3,800.0 | 2.54× faster |
| sinh | 1,024 elements | 6,435.5 | 2,534.0 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 260.4 | 102.5 | 2.54× faster |
| floor | 3 elements | 237.6 | 93.4 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| result type | 3 elements | 175.2 | 68.7 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,800.0 | 2.55× faster |
| absolute | 3 elements | 251.3 | 98.4 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,150.0 | 450.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 3,950.0 | 2.56× faster |
| Array method: max | 3 elements | 403.1 | 157.5 | 2.56× faster |
| Output reuse: power | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| unravel index | 1,024 elements | 1,804.5 | 702.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.positive | 1,024 elements, int64 | 489.8 | 190.4 | 2.57× faster |
| invert | 1,024 elements | 481.6 | 187.1 | 2.57× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 330.0 | 2.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 7,750.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| pow | 3 elements | 277.2 | 107.3 | 2.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,350.0 | 2.59× faster |
| 3D vector unary plus | pre-existing rows | 255.2 | 98.4 | 2.59× faster |
| Output reuse: fmax | 8 × 3, float64 | 480.0 | 185.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,200.0 | 2.60× faster |
| shape | 1,024 elements | 193.5 | 74.5 | 2.60× faster |
| frombuffer | 1,024 elements | 230.0 | 88.5 | 2.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 4,500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| vstack | 3 elements | 1,266.0 | 486.0 | 2.60× faster |
| shape | 3 elements | 191.5 | 73.5 | 2.61× faster |
| round.decimals | 1,024 elements | 2,227.5 | 853.0 | 2.61× faster |
| 2D vector absolute value | pre-existing rows | 247.2 | 94.6 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| bitwise not | 1,024 elements | 491.1 | 187.6 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,175.0 | 1,590.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,230.0 | 2.63× faster |
| integer operator.negative | 3 elements, int64 | 255.4 | 97.1 | 2.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,080.0 | 410.0 | 2.63× faster |
| array equal | 1,024 elements | 1,085.5 | 412.0 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: divide | 8 × 3, float64 | 475.0 | 180.0 | 2.64× faster |
| around.decimals | 3 elements | 1,616.5 | 612.5 | 2.64× faster |
| log | 1,024 elements | 3,669.0 | 1,389.5 | 2.64× faster |
| log2 | 1,024 elements | 3,669.5 | 1,388.5 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 480.0 | 2.65× faster |
| integer operator.absolute | 3 elements, int64 | 252.9 | 95.5 | 2.65× faster |
| result type | 1,024 elements | 181.5 | 68.5 | 2.65× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,670.0 | 630.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,700.0 | 2.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 850.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: add | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Output reuse: hypot | 8 × 3, float64 | 560.0 | 210.0 | 2.67× faster |
| Output reuse: copysign | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| diagonal | 32 × 32 | 500.0 | 187.5 | 2.67× faster |
| Arguments: unique equal nan | 512 elements | 7,185.0 | 2,690.0 | 2.67× faster |
| 2D vector unary plus | pre-existing rows | 255.7 | 95.7 | 2.67× faster |
| 3D vector absolute value | pre-existing rows | 252.0 | 94.3 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,230.0 | 460.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,300.0 | 2.67× faster |
| 2D vector negation | pre-existing rows | 256.4 | 95.7 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 4,700.0 | 2.68× faster |
| abs | 3 elements | 251.8 | 93.7 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| transpose | 1 × 3 | 326.0 | 121.0 | 2.69× faster |
| transpose | 16 × 64 | 326.5 | 121.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,150.0 | 2.70× faster |
| ceil | 3 elements | 249.2 | 92.3 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| eye | 2 × 2 | 749.0 | 276.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,200.0 | 2.71× faster |
| Array method: min | 3 elements | 404.7 | 149.1 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,010.0 | 740.0 | 2.72× faster |
| Array method: any | 3 elements | 714.5 | 263.0 | 2.72× faster |
| 3D vector negation | pre-existing rows | 261.5 | 96.2 | 2.72× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,395.0 | 880.0 | 2.72× faster |
| add | 3 elements | 263.6 | 96.7 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 150.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,850.0 | 4,700.0 | 2.73× faster |
| arange | 3 elements | 319.1 | 116.6 | 2.74× faster |
| full like | 1,024 elements | 846.5 | 309.0 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,000.0 | 730.0 | 2.74× faster |
| reshape | 3 elements | 559.0 | 204.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,560.0 | 2.74× faster |
| round.decimals | 3 elements | 1,716.5 | 626.0 | 2.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,470.0 | 900.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 292.5 | 106.5 | 2.75× faster |
| bitwise invert | 1,024 elements | 491.6 | 178.8 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,440.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,050.0 | 2.76× faster |
| eye | 32 × 32 | 1,020.0 | 369.0 | 2.76× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,555.0 | 2,730.0 | 2.77× faster |
| sin out | 512 elements | 2,380.0 | 860.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: fmin | 8 × 3, float64 | 500.0 | 180.0 | 2.78× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,370.4 | 492.6 | 2.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| Output reuse: sum | 512 × 3, float64 | 4,775.0 | 1,710.0 | 2.79× faster |
| outer | 1,024 elements | 6,376.5 | 2,281.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,100.0 | 2.80× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,235.0 | 440.0 | 2.81× faster |
| arctan2 | 1,024 elements | 8,457.6 | 3,013.2 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 4,450.0 | 2.81× faster |
| subtract | 3 elements | 275.7 | 98.1 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,955.0 | 1,050.0 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| integer operator.invert | 1,024 elements, int64 | 500.6 | 177.6 | 2.82× faster |
| Output reuse: subtract | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Output reuse: multiply | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Output reuse: maximum | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Output reuse: minimum | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,655.0 | 940.0 | 2.82× faster |
| flip | 1,024 elements | 367.5 | 130.0 | 2.83× faster |
| integer operator.positive | 3 elements, int64 | 263.7 | 93.2 | 2.83× faster |
| count nonzero | 3 elements | 236.5 | 83.5 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| Arguments: reshape copy | 8 × 3, float64 | 880.0 | 310.0 | 2.84× faster |
| Arguments: index range | 512 × 3, float64 | 18,010.0 | 6,340.0 | 2.84× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| fmin.different | 3 elements | 238.5 | 83.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| trace | 32 × 32 | 774.0 | 270.5 | 2.86× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 290.0 | 2.86× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,260.0 | 440.0 | 2.86× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,700.0 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,095.0 | 730.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 820.0 | 285.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 490.0 | 170.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 900.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| squeeze | 1 × 3 | 241.0 | 83.0 | 2.90× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,650.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| isneginf | 1,024 elements | 1,148.0 | 395.0 | 2.91× faster |
| all | 1,024 elements | 1,395.7 | 480.1 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 495.0 | 170.0 | 2.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,950.0 | 4,100.0 | 2.91× faster |
| ones | 1,024 elements | 886.9 | 303.9 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,250.0 | 3,500.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,050.0 | 700.0 | 2.93× faster |
| divmod | 3 elements | 588.9 | 200.7 | 2.93× faster |
| logical xor | 1,024 elements | 883.9 | 300.9 | 2.94× faster |
| intp | scalar 3 | 213.0 | 72.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| flip | 3 elements | 365.5 | 124.0 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,100.0 | 4,100.0 | 2.95× faster |
| intp | scalar 1,024 | 214.0 | 72.5 | 2.95× faster |
| nanmin | 1,024 elements, finite/NaN | 1,809.0 | 612.5 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| int64 | scalar 1,024 | 214.5 | 72.5 | 2.96× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,160.0 | 730.0 | 2.96× faster |
| int64 | scalar 3 | 216.0 | 73.0 | 2.96× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 280.0 | 2.96× faster |
| nanmax | 1,024 elements, finite/NaN | 1,812.0 | 611.0 | 2.97× faster |
| multiply | 3 elements | 276.0 | 93.0 | 2.97× faster |
| integer power | 1,024 elements, int64 | 1,503.8 | 506.7 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,100.0 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 4,100.0 | 2.98× faster |
| normalize | 1,024 elements | 2,018.9 | 677.5 | 2.98× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 5,800.0 | 2.98× faster |
| array equiv | 3 elements | 1,089.0 | 364.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 270.0 | 3.00× faster |
| frombuffer.offset | 3 elements | 412.5 | 137.5 | 3.00× faster |
| stack | 1,024 elements | 1,836.5 | 611.7 | 3.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 400.9 | 133.3 | 3.01× faster |
| 2D vector subtraction | pre-existing rows | 291.8 | 96.8 | 3.01× faster |
| Output reuse: clip | 8 × 3, float64 | 1,450.0 | 480.0 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,350.0 | 3.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 770.0 | 3.03× faster |
| Output reuse: left shift | 512 × 3, int64 | 850.0 | 280.0 | 3.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 4,050.0 | 3.04× faster |
| integer pow | 1,024 elements, int64 | 1,529.4 | 502.3 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 1,100.0 | 3.05× faster |
| 3D vector subtraction | pre-existing rows | 292.1 | 95.8 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| Output reuse: stack | 8 × 3, float64 | 1,710.0 | 560.0 | 3.05× faster |
| take | 1,024 elements | 1,374.5 | 450.0 | 3.05× faster |
| Output reuse: equal | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| Output reuse: greater | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 15,035.0 | 4,890.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,150.0 | 4,900.0 | 3.09× faster |
| diagonal | 1 × 3 | 606.0 | 196.0 | 3.09× faster |
| Output reuse: greater equal | 8 × 3, float64 | 495.0 | 160.0 | 3.09× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 320.0 | 3.09× faster |
| array equal | 3 elements | 857.0 | 276.5 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 5,000.0 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| random.randint | 1,024 elements | 8,784.5 | 2,829.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| sort | 3 elements, non-monotonic | 596.0 | 191.5 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,050.5 | 1,300.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 5,000.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,900.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,400.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,400.0 | 3.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,000.0 | 640.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,050.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| trace | 1 × 3 | 762.5 | 243.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: less equal | 8 × 3, float64 | 490.0 | 155.0 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 416.0 | 131.5 | 3.16× faster |
| 2D vector addition | pre-existing rows | 300.9 | 95.1 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,280.0 | 720.0 | 3.17× faster |
| 3D vector addition | pre-existing rows | 304.4 | 96.1 | 3.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,155.1 | 4,780.0 | 3.17× faster |
| integer operator.power | 1,024 elements, int64 | 1,612.1 | 507.6 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Array method: any | 1,024 elements | 866.0 | 272.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 15,955.1 | 5,000.0 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| Array protocol: iter | 3 int64 elements | 466.7 | 145.7 | 3.20× faster |
| count nonzero | 1,024 elements | 541.5 | 169.0 | 3.20× faster |
| fliplr | 1,024 elements | 292.0 | 91.0 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: index range | 8 × 3, float64 | 1,580.0 | 490.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 260.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 4,950.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,700.0 | 3.23× faster |
| fliplr | 3 elements | 296.0 | 91.5 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,650.0 | 2,350.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,100.0 | 3.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 550.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 550.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| Arguments: interp period | 512 elements | 10,410.0 | 3,180.0 | 3.27× faster |
| broadcast arrays | 1,024 elements | 906.0 | 276.5 | 3.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| 2D vector component-wise multiplication | pre-existing rows | 300.8 | 91.4 | 3.29× faster |
| stack | 3 elements | 1,348.0 | 408.6 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,150.0 | 650.0 | 3.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 18,859.0 | 5,684.8 | 3.32× faster |
| random.rand | 3 elements | 433.0 | 130.5 | 3.32× faster |
| positive | 1,024 elements | 631.8 | 189.9 | 3.33× faster |
| Array method: sum | 1,024 elements | 560.3 | 168.2 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,070.0 | 620.0 | 3.34× faster |
| Array method: prod | 1,024 elements | 1,772.0 | 530.5 | 3.34× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,340.0 | 700.0 | 3.34× faster |
| 3D vector component-wise multiplication | pre-existing rows | 305.3 | 91.3 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| arange | 1,024 elements | 689.7 | 205.8 | 3.35× faster |
| vecdot | 3 elements | 399.0 | 119.0 | 3.35× faster |
| ix  | 1,024 elements | 1,803.3 | 537.4 | 3.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,380.0 | 410.0 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| broadcast arrays | 3 elements | 998.5 | 295.5 | 3.38× faster |
| log10 | 1,024 elements | 5,268.5 | 1,558.5 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 310.0 | 3.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 640.0 | 3.39× faster |
| flatnonzero | 3 elements | 770.5 | 227.0 | 3.39× faster |
| argmax | 1,024 elements | 1,122.0 | 330.5 | 3.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| integer mod | 1,024 elements, int64 | 1,679.5 | 493.8 | 3.40× faster |
| integer remainder | 1,024 elements, int64 | 1,643.7 | 482.6 | 3.41× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,120.0 | 4,730.0 | 3.41× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,663.4 | 487.3 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,590.0 | 2,220.0 | 3.42× faster |
| mod | 1,024 elements | 4,959.6 | 1,449.3 | 3.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,750.0 | 800.0 | 3.44× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 550.0 | 160.0 | 3.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,250.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| moveaxis | 16 × 64 | 2,148.0 | 622.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| Output reuse: round | 512 × 3, float64 | 970.0 | 280.0 | 3.46× faster |
| fromiter | 1,024 elements | 13,452.5 | 3,871.0 | 3.48× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,150.0 | 330.0 | 3.48× faster |
| moveaxis | 1 × 3 | 2,174.0 | 622.5 | 3.49× faster |
| diff | 1,024 elements | 1,663.0 | 475.5 | 3.50× faster |
| identity | 32 × 32 | 1,385.5 | 396.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,995.0 | 570.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| ix  | 3 elements | 1,732.8 | 494.2 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 6,010.0 | 1,710.0 | 3.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,475.0 | 2,120.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 950.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,980.0 | 560.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 7,904.5 | 2,233.5 | 3.54× faster |
| linspace: dtype=float64 | 512 samples | 3,610.0 | 1,020.0 | 3.54× faster |
| matmul | 3 elements | 500.0 | 141.2 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| diff | 3 elements | 1,400.5 | 394.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,140.0 | 320.0 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 571.7 | 160.4 | 3.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 600.0 | 3.57× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 350.0 | 3.57× faster |
| ones like | 1,024 elements | 1,017.0 | 284.5 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 578.9 | 161.8 | 3.58× faster |
| Array method: sum | 3 elements | 398.1 | 111.2 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 551.2 | 153.8 | 3.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| ravel multi index | 3 elements | 612.0 | 170.0 | 3.60× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,675.0 | 1,575.0 | 3.60× faster |
| remainder | 1,024 elements | 4,961.7 | 1,377.0 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 562.9 | 156.2 | 3.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| cumprod | 1,024 elements | 5,041.4 | 1,389.1 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,840.0 | 500.0 | 3.68× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,840.0 | 500.0 | 3.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,140.0 | 580.0 | 3.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| Arguments: full like shape | 8 × 3, float64 | 960.0 | 260.0 | 3.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,330.0 | 630.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| hstack | 1,024 elements | 1,373.9 | 369.5 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 562.5 | 151.2 | 3.72× faster |
| identity | 2 × 2 | 1,106.0 | 297.0 | 3.72× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,290.0 | 1,420.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 970.0 | 260.0 | 3.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 564.4 | 150.7 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,090.0 | 290.0 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 602.6 | 160.1 | 3.76× faster |
| squared distance | 1,024 elements | 1,305.3 | 346.4 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 575.2 | 152.4 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| broadcast shapes | 1,024 elements | 899.5 | 238.0 | 3.78× faster |
| broadcast shapes | 3 elements | 893.0 | 236.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,400.0 | 3.79× faster |
| Arguments: ones like shape | 8 × 3, float64 | 985.0 | 260.0 | 3.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 950.0 | 3.79× faster |
| 3D vector addition | indexed row, tuple as left operand | 607.6 | 160.3 | 3.79× faster |
| deg2rad | 1,024 elements | 1,218.2 | 320.6 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 574.1 | 150.9 | 3.80× faster |
| rollaxis | 16 × 64 | 524.5 | 137.5 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| take | 3 elements | 680.0 | 178.0 | 3.82× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,780.0 | 1,250.0 | 3.82× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,820.0 | 1,260.0 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 580.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,880.0 | 490.0 | 3.84× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 585.8 | 152.1 | 3.85× faster |
| Arguments: fromiter count | 512 Python integers | 7,550.0 | 1,960.0 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 582.9 | 151.2 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: argmin | 8 × 3, float64 | 850.0 | 220.0 | 3.86× faster |
| linspace: dtype=bool | 512 samples | 3,750.0 | 970.0 | 3.87× faster |
| rollaxis | 1 × 3 | 532.0 | 137.5 | 3.87× faster |
| where | 3 elements | 521.1 | 134.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,450.0 | 1,400.0 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 550.0 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| linalg.norm | 1,024 elements | 1,224.8 | 313.3 | 3.91× faster |
| integer true divide | 3 elements, int64 | 556.3 | 142.2 | 3.91× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,410.1 | 360.0 | 3.92× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,055.0 | 2,310.0 | 3.92× faster |
| linspace: dtype=int64 | 512 samples | 4,195.0 | 1,070.0 | 3.92× faster |
| where | 1,024 elements | 1,124.0 | 286.5 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.5 | 1,300.0 | 3.92× faster |
| radians | 1,024 elements | 1,211.1 | 308.3 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 598.0 | 151.6 | 3.94× faster |
| ptp | 1,024 elements | 1,572.0 | 398.0 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 602.9 | 152.4 | 3.96× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,130.0 | 1,795.0 | 3.97× faster |
| linspace: retstep=True | 512 samples | 3,260.0 | 820.0 | 3.98× faster |
| integer divide | 3 elements, int64 | 569.4 | 143.2 | 3.98× faster |
| degrees | 1,024 elements | 1,217.5 | 305.7 | 3.98× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| isposinf | 1,024 elements | 1,397.0 | 348.5 | 4.01× faster |
| 3D vector addition | indexed row, tuple as right operand | 609.1 | 151.5 | 4.02× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,410.0 | 350.0 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 491.7 | 122.0 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 484.8 | 120.2 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 602.6 | 149.4 | 4.03× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,695.0 | 420.0 | 4.04× faster |
| integer operator.true divide | 3 elements, int64 | 569.5 | 141.1 | 4.04× faster |
| Output reuse: var | 512 × 3, float64 | 14,500.0 | 3,590.0 | 4.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,400.0 | 4.04× faster |
| Arguments: var correction | 512 × 3, float64 | 15,310.0 | 3,765.0 | 4.07× faster |
| expand dims | 3 elements | 1,236.5 | 304.0 | 4.07× faster |
| Arguments: searchsorted right | 512 elements | 855.0 | 210.0 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,095.0 | 1,250.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,100.0 | 4.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,120.0 | 1,250.0 | 4.10× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,590.0 | 3,560.0 | 4.10× faster |
| expand dims | 1,024 elements | 1,251.0 | 304.5 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,350.0 | 1,300.0 | 4.12× faster |
| full like | 3 elements | 603.0 | 146.5 | 4.12× faster |
| matmul | 1,024 elements | 918.0 | 223.0 | 4.12× faster |
| full | 3 elements | 482.5 | 117.0 | 4.12× faster |
| meshgrid | two 3-element vectors | 7,554.5 | 1,831.5 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| repeat | 1,024 elements | 1,879.0 | 455.5 | 4.13× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.0 | 150.0 | 4.13× faster |
| 2D vector subtraction | existing row, tuple as right operand | 486.1 | 117.2 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,300.0 | 4.15× faster |
| rad2deg | 1,024 elements | 1,272.0 | 305.3 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| integer operator.matmul | 3 elements, int64 | 518.7 | 124.3 | 4.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,600.0 | 2,300.0 | 4.17× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,820.0 | 3,550.0 | 4.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,965.0 | 710.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,640.0 | 390.0 | 4.21× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,810.0 | 430.0 | 4.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 482.1 | 114.2 | 4.22× faster |
| integer true divide | 1,024 elements, int64 | 1,314.2 | 310.9 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,010.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| broadcast to | 1,024 elements | 1,705.0 | 402.0 | 4.24× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 870.0 | 205.0 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| broadcast to | 3 elements | 1,708.5 | 402.0 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 487.3 | 114.4 | 4.26× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 570.0 | 4.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 750.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 471.6 | 110.3 | 4.28× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,342.6 | 313.1 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 487.0 | 113.2 | 4.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,295.0 | 6,740.0 | 4.35× faster |
| array split | 1,024 elements | 4,469.0 | 1,025.5 | 4.36× faster |
| 2D vector addition | existing row, tuple as left operand | 504.2 | 115.6 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,650.0 | 2,900.0 | 4.36× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,915.0 | 7,080.0 | 4.37× faster |
| 2D vector addition | existing row, tuple as right operand | 501.4 | 114.7 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| integer divide | 1,024 elements, int64 | 1,311.5 | 298.9 | 4.39× faster |
| unique: return index | 512 elements | 9,190.0 | 2,090.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,400.0 | 1,000.0 | 4.40× faster |
| 3D vector addition | existing row, tuple as left operand | 506.9 | 115.0 | 4.41× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,940.0 | 440.0 | 4.41× faster |
| cumsum | 1,024 elements | 4,700.0 | 1,064.0 | 4.42× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 190.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,090.0 | 470.0 | 4.45× faster |
| around | 1,024 elements | 927.5 | 208.5 | 4.45× faster |
| split | 1,024 elements | 4,904.0 | 1,099.0 | 4.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 507.5 | 113.6 | 4.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,245.0 | 950.0 | 4.47× faster |
| operator.matmul | 3 elements | 460.0 | 102.5 | 4.49× faster |
| Array method: all | 3 elements | 685.3 | 152.4 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,520.0 | 560.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as right operand | 518.9 | 115.3 | 4.50× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,790.0 | 840.0 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 517.1 | 114.6 | 4.51× faster |
| Output reuse: prod | 512 × 3, float64 | 4,320.0 | 955.0 | 4.52× faster |
| 3D vector subtraction | existing row, tuple as right operand | 523.0 | 115.6 | 4.52× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,350.0 | 960.0 | 4.53× faster |
| repeat | 3 elements | 636.0 | 140.0 | 4.54× faster |
| vecdot | 1,024 elements | 840.5 | 185.0 | 4.54× faster |
| Output reuse: stack | 512 × 3, float64 | 4,755.0 | 1,045.0 | 4.55× faster |
| array split | 3 elements | 3,869.0 | 848.0 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,520.0 | 6,250.0 | 4.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,600.0 | 350.0 | 4.57× faster |
| interp.unordered | 3 elements | 581.0 | 127.0 | 4.57× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 528.2 | 114.7 | 4.61× faster |
| interp | 3 elements | 545.5 | 118.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| clip | 1,024 elements | 1,669.2 | 360.0 | 4.64× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 280.0 | 4.64× faster |
| hypot | 1,024 elements | 4,250.8 | 915.2 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,695.0 | 5,960.0 | 4.65× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,860.0 | 400.0 | 4.65× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 180.0 | 4.67× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 520.0 | 110.8 | 4.69× faster |
| amin | 1,024 elements | 1,067.8 | 226.6 | 4.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| split | 3 elements | 4,455.0 | 936.5 | 4.76× faster |
| linspace: endpoint=False | 512 samples | 3,050.0 | 640.0 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,250.0 | 2,350.0 | 4.79× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,400.0 | 4.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,760.0 | 980.0 | 4.86× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,745.0 | 565.0 | 4.86× faster |
| distance | 1,024 elements | 1,860.6 | 382.2 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,250.0 | 2,300.0 | 4.89× faster |
| operator.matmul | 1,024 elements | 912.5 | 186.5 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| round | 1,024 elements | 921.9 | 187.6 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| inner | 3 elements | 455.0 | 92.5 | 4.92× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 170.0 | 4.94× faster |
| prod | 1,024 elements | 2,201.5 | 444.0 | 4.96× faster |
| Output reuse: take | 512 × 3, float64 | 2,095.0 | 420.0 | 4.99× faster |
| argwhere | 1,024 elements | 3,768.5 | 754.7 | 4.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| inner | 1,024 elements | 887.5 | 177.5 | 5.00× faster |
| interp | 1,024 elements | 3,661.0 | 728.0 | 5.03× faster |
| 2D vector cross product | pre-existing rows | 410.0 | 81.5 | 5.03× faster |
| Array method: mean | 1,024 elements | 1,689.0 | 333.5 | 5.06× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,635.0 | 520.0 | 5.07× faster |
| array | 1,024 elements | 18,555.0 | 3,656.0 | 5.08× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,720.0 | 930.0 | 5.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.0 | 470.0 | 5.11× faster |
| Array protocol: reversed | 1,024 int64 elements | 25,670.0 | 5,026.1 | 5.11× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,560.0 | 500.0 | 5.12× faster |
| Array protocol: iter | 1,024 int64 elements | 25,473.5 | 4,968.7 | 5.13× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 150.0 | 5.13× faster |
| bincount | 1,024 elements | 1,309.0 | 254.5 | 5.14× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,935.0 | 375.0 | 5.16× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,910.0 | 370.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,350.0 | 1,800.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,860.0 | 930.0 | 5.23× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,345.0 | 640.0 | 5.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,150.0 | 220.0 | 5.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 320.0 | 5.28× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 195.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| flatnonzero | 1,024 elements | 2,802.5 | 530.0 | 5.29× faster |
| determinant | 32 × 32 | 6,582.5 | 1,239.8 | 5.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,245.0 | 610.0 | 5.32× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,080.0 | 1,705.0 | 5.33× faster |
| amax | 1,024 elements | 1,060.6 | 198.8 | 5.34× faster |
| Array method: mean | 3 elements | 1,498.0 | 280.0 | 5.35× faster |
| dot | 3 elements | 415.1 | 77.4 | 5.36× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 190.0 | 5.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 250.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| linalg.det | 32 × 32 | 6,383.7 | 1,177.6 | 5.42× faster |
| nonzero | 1,024 elements | 2,389.5 | 438.5 | 5.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| dot | 1,024 elements | 866.4 | 157.5 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| hstack | 3 elements | 945.1 | 169.6 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,060.0 | 1,260.0 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| 3D vector squared length | pre-existing rows | 417.0 | 74.0 | 5.64× faster |
| squared length | 1,024 elements | 880.1 | 156.0 | 5.64× faster |
| argmin | 1,024 elements | 1,119.5 | 197.5 | 5.67× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,830.0 | 670.0 | 5.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,065.0 | 535.0 | 5.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| isclose | 1,024 elements | 10,804.5 | 1,871.0 | 5.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,620.0 | 280.0 | 5.79× faster |
| diagflat | 32 elements | 3,322.0 | 574.0 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,737.5 | 643.0 | 5.81× faster |
| 2D vector dot product | pre-existing rows | 447.3 | 76.6 | 5.84× faster |
| around | 3 elements | 724.0 | 123.5 | 5.86× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,145.0 | 3,090.0 | 5.87× faster |
| Array protocol: contains | 1,024 int64 elements | 1,268.9 | 214.1 | 5.93× faster |
| 2D vector squared length | pre-existing rows | 428.9 | 72.3 | 5.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 150.0 | 5.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,010.0 | 1,840.0 | 5.98× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,420.0 | 5.99× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 1,900.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,190.0 | 1,690.0 | 6.03× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,930.0 | 320.0 | 6.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,195.0 | 1,685.0 | 6.05× faster |
| Output reuse: sum | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| squared length | 3 elements | 446.0 | 73.2 | 6.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 2,000.0 | 6.10× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| Output reuse: prod | 8 × 3, float64 | 1,345.0 | 220.0 | 6.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,940.0 | 480.0 | 6.13× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| Arguments: unique options | 512 elements | 17,720.0 | 2,875.0 | 6.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,975.0 | 1,120.0 | 6.23× faster |
| argmax | 3 elements | 815.5 | 130.5 | 6.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,260.0 | 840.0 | 6.26× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 180.0 | 6.28× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,160.0 | 500.0 | 6.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 1,800.0 | 6.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,790.0 | 440.0 | 6.34× faster |
| ones | 3 elements | 602.2 | 94.8 | 6.35× faster |
| Output reuse: take | 8 × 3, float64 | 1,145.0 | 180.0 | 6.36× faster |
| diagflat | 3 elements | 2,257.5 | 353.5 | 6.39× faster |
| Output reuse: amax | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| zeros like | 1,024 elements | 960.5 | 150.2 | 6.39× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,090.0 | 170.0 | 6.41× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,825.0 | 440.0 | 6.42× faster |
| Output reuse: amin | 8 × 3, float64 | 1,480.0 | 230.0 | 6.43× faster |
| random.uniform | 3 elements | 1,147.5 | 178.0 | 6.45× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,870.0 | 290.0 | 6.45× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 1,900.0 | 6.47× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,395.0 | 1,140.0 | 6.49× faster |
| argmin | 3 elements | 854.5 | 131.5 | 6.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,800.0 | 6.50× faster |
| outer | 3 elements | 1,114.5 | 170.0 | 6.56× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,360.0 | 2,490.0 | 6.57× faster |
| ones like | 3 elements | 777.0 | 118.0 | 6.58× faster |
| Output reuse: all | 8 × 3, float64 | 1,385.0 | 210.0 | 6.60× faster |
| Output reuse: any | 8 × 3, float64 | 1,420.0 | 215.0 | 6.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,000.0 | 4,225.0 | 6.63× faster |
| sum | 1,024 elements | 1,163.1 | 174.6 | 6.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| searchsorted | 3 elements | 684.0 | 102.5 | 6.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,580.0 | 4,130.0 | 6.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| unique: return index | 8 elements | 3,090.0 | 460.0 | 6.72× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,145.0 | 170.0 | 6.74× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.0 | 190.0 | 6.74× faster |
| ptp | 3 elements | 1,375.5 | 203.5 | 6.76× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,420.0 | 210.0 | 6.76× faster |
| linspace | 1,024 elements | 3,348.6 | 488.6 | 6.85× faster |
| tile | 1,024 elements | 2,244.5 | 327.0 | 6.86× faster |
| linspace: dtype=float64 | 8 samples | 3,045.0 | 440.0 | 6.92× faster |
| argsort | 3 elements, non-monotonic | 924.5 | 133.0 | 6.95× faster |
| linspace: dtype=int64 | 8 samples | 3,580.0 | 510.0 | 7.02× faster |
| round | 3 elements | 733.7 | 104.2 | 7.04× faster |
| interp.unordered | 1,024 elements | 44,022.5 | 6,240.5 | 7.05× faster |
| allclose | 1,024 elements | 12,368.0 | 1,744.5 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,960.0 | 1,120.0 | 7.11× faster |
| linspace: dtype=bool | 8 samples | 3,280.0 | 460.0 | 7.13× faster |
| any | 3 elements | 1,193.5 | 166.0 | 7.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,400.0 | 1,700.0 | 7.29× faster |
| isneginf | 3 elements | 861.0 | 117.5 | 7.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,400.0 | 190.0 | 7.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| linspace: retstep=True | 8 samples | 2,820.0 | 380.0 | 7.42× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,785.0 | 3,470.0 | 7.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,870.0 | 3,470.0 | 7.46× faster |
| cumsum | 3 elements | 1,070.0 | 143.5 | 7.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,600.0 | 7.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,830.0 | 240.0 | 7.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,410.0 | 445.0 | 7.66× faster |
| 3D vector dot product | pre-existing rows | 597.0 | 77.5 | 7.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,925.0 | 3,620.0 | 7.71× faster |
| prod | 3 elements | 965.5 | 125.0 | 7.72× faster |
| linspace: endpoint=False | 8 samples | 2,640.0 | 340.0 | 7.76× faster |
| nansum | 1,024 elements, finite/NaN | 4,632.5 | 596.5 | 7.77× faster |
| zeros like | 3 elements | 728.7 | 93.8 | 7.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,595.1 | 3,680.0 | 7.77× faster |
| any | 1,024 elements | 1,361.0 | 174.5 | 7.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,785.0 | 3,650.0 | 7.89× faster |
| indices | 2 × 2 | 1,650.0 | 207.5 | 7.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,840.0 | 230.0 | 8.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,160.0 | 145.0 | 8.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,810.0 | 3,725.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,445.0 | 180.0 | 8.03× faster |
| Arguments: interp period | 8 elements | 6,475.0 | 795.0 | 8.14× faster |
| cumprod | 3 elements | 1,028.3 | 124.8 | 8.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 900.0 | 8.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,720.0 | 1,625.0 | 8.44× faster |
| interp.periodic | 3 elements | 5,953.0 | 703.5 | 8.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 850.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 850.0 | 8.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| amax | 3 elements | 949.2 | 110.3 | 8.61× faster |
| mean | 1,024 elements | 1,877.5 | 218.0 | 8.61× faster |
| 2D vector squared distance | pre-existing rows | 672.7 | 77.2 | 8.71× faster |
| sum | 3 elements | 1,018.3 | 116.8 | 8.72× faster |
| amin | 3 elements | 950.4 | 108.7 | 8.74× faster |
| var | 1,024 elements | 5,683.0 | 644.5 | 8.82× faster |
| roll | 1,024 elements | 4,539.0 | 514.0 | 8.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,070.0 | 230.0 | 9.00× faster |
| std | 1,024 elements | 5,958.0 | 661.5 | 9.01× faster |
| 3D vector squared distance | pre-existing rows | 690.4 | 76.2 | 9.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 700.0 | 9.14× faster |
| cross | 1,024 × 3 | 16,452.0 | 1,797.9 | 9.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,020.0 | 220.0 | 9.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,600.5 | 2,134.0 | 9.18× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,860.0 | 200.0 | 9.30× faster |
| squared distance | 3 elements | 683.3 | 72.7 | 9.40× faster |
| clip | 3 elements | 1,359.2 | 144.5 | 9.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 520.0 | 9.44× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,560.0 | 270.0 | 9.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,590.0 | 270.0 | 9.59× faster |
| isposinf | 3 elements | 1,075.0 | 112.0 | 9.60× faster |
| fabs | 1,024 elements | 2,124.0 | 220.0 | 9.65× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 180.0 | 9.72× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,065.0 | 210.0 | 9.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 650.0 | 9.85× faster |
| linalg.norm | 3 elements | 792.2 | 80.4 | 9.85× faster |
| 3D vector length (norm) | pre-existing rows | 830.0 | 83.8 | 9.90× faster |
| sin | 1,024 elements | 4,184.0 | 420.8 | 9.94× faster |
| 2D vector length (norm) | pre-existing rows | 832.0 | 83.6 | 9.95× faster |
| cos | 1,024 elements | 4,265.7 | 428.1 | 9.96× faster |
| all | 3 elements | 1,219.0 | 119.6 | 10.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,760.0 | 850.0 | 10.31× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,804.0 | 1,908.0 | 10.38× faster |
| 2D vector distance | pre-existing rows | 1,090.3 | 103.6 | 10.52× faster |
| Output reuse: mean | 8 × 3, float64 | 2,540.0 | 240.0 | 10.58× faster |
| tan | 1,024 elements | 4,629.6 | 436.6 | 10.60× faster |
| nansum | 3 elements, finite/NaN | 3,255.0 | 306.5 | 10.62× faster |
| Output reuse: all | 512 × 3, float64 | 5,050.0 | 475.0 | 10.63× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| 3D vector distance | pre-existing rows | 1,129.5 | 103.1 | 10.96× faster |
| distance | 3 elements | 1,130.6 | 103.0 | 10.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,090.0 | 190.0 | 11.00× faster |
| mean | 3 elements | 1,706.5 | 154.0 | 11.08× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,505.0 | 1,080.0 | 11.58× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,000.0 | 600.0 | 11.67× faster |
| linalg.det | 3 × 3 | 1,554.4 | 131.8 | 11.79× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,260.0 | 275.0 | 11.85× faster |
| determinant | 3 × 3 | 1,618.3 | 134.0 | 12.08× faster |
| Output reuse: var | 8 × 3, float64 | 5,500.0 | 450.0 | 12.22× faster |
| Output reuse: std | 8 × 3, float64 | 5,760.0 | 465.0 | 12.39× faster |
| random.randint | 3 elements | 2,818.5 | 227.5 | 12.39× faster |
| normalize | 3 elements | 1,245.4 | 97.7 | 12.75× faster |
| linspace | 3 elements | 2,632.6 | 203.4 | 12.94× faster |
| unique: return counts | 8 elements | 5,570.0 | 430.0 | 12.95× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,190.1 | 2,170.0 | 12.99× faster |
| 2D vector normalization | pre-existing rows | 1,275.5 | 97.2 | 13.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,530.0 | 2,090.0 | 13.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,585.0 | 2,230.0 | 13.27× faster |
| 3D vector normalization | pre-existing rows | 1,303.6 | 97.4 | 13.38× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,115.0 | 2,070.0 | 13.58× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,245.0 | 2,070.0 | 13.64× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,585.1 | 2,240.0 | 13.65× faster |
| Output reuse: nansum | 8 × 3, float64 | 3,030.0 | 220.0 | 13.77× faster |
| argwhere | 3 elements | 1,639.2 | 115.8 | 14.16× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,110.0 | 570.0 | 14.23× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,310.0 | 2,270.0 | 14.23× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,300.0 | 580.0 | 14.31× faster |
| Arguments: unique equal nan | 8 elements | 5,500.0 | 380.0 | 14.47× faster |
| tile | 3 elements | 2,132.5 | 147.0 | 14.51× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,660.0 | 390.0 | 14.51× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,890.0 | 2,125.0 | 14.54× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,675.0 | 660.0 | 14.66× faster |
| roll | 3 elements | 4,696.5 | 316.0 | 14.86× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,975.0 | 400.0 | 14.94× faster |
| nanmax | 3 elements, finite/NaN | 1,684.0 | 110.5 | 15.24× faster |
| Arguments: var correction | 8 × 3, float64 | 5,920.1 | 380.0 | 15.58× faster |
| nanmin | 3 elements, finite/NaN | 1,709.5 | 108.0 | 15.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,485.0 | 1,610.0 | 16.45× faster |
| Arguments: std correction | 8 × 3, float64 | 6,220.0 | 370.0 | 16.81× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,230.0 | 370.0 | 16.84× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,920.0 | 350.0 | 16.91× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,010.0 | 1,590.0 | 16.99× faster |
| Array protocol: contains | 3 int64 elements | 1,097.4 | 64.6 | 16.99× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,225.1 | 1,650.0 | 17.11× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,060.0 | 1,640.0 | 17.11× faster |
| Arguments: unique options | 8 elements | 10,240.0 | 580.0 | 17.66× faster |
| unique | 1,024 elements | 8,352.5 | 456.8 | 18.28× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,235.0 | 810.0 | 20.04× faster |
| unique | 3 elements | 4,900.0 | 223.0 | 21.97× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,350.0 | 680.0 | 29.93× faster |
| isclose | 3 elements | 9,052.5 | 284.5 | 31.82× faster |
| unique: axis=0, return index | 8 × 2 | 17,480.0 | 545.0 | 32.07× faster |
| unique: axis=0, return counts | 512 × 2 | 139,080.0 | 4,300.0 | 32.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,615.0 | 730.0 | 32.35× faster |
| std | 3 elements | 5,261.5 | 156.0 | 33.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,025.1 | 4,590.0 | 34.21× faster |
| unique: axis=0, return counts | 8 × 2 | 18,710.0 | 530.0 | 35.30× faster |
| unique: axis=0, return index | 512 × 2 | 142,935.0 | 3,870.0 | 36.93× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,135.1 | 5,030.0 | 38.40× faster |
| var | 3 elements | 4,885.0 | 119.5 | 40.88× faster |
| allclose | 3 elements | 10,193.0 | 164.0 | 62.15× faster |
| cross | 3 elements | 11,280.5 | 94.6 | 119.24× faster |
| Array protocol: repr | 3 int64 elements | 13,602.0 | 111.7 | 121.77× faster |
| 3D vector cross product | pre-existing rows | 11,881.0 | 95.2 | 124.80× faster |
| coplanar | 4 points | 13,650.5 | 50.0 | 273.01× faster |
| coplanar | 1,024 points | 691,495.8 | 981.5 | 704.53× faster |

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
