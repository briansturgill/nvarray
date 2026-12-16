# nvarray full benchmark (aarch64, linux)

**2026-12-16 08:22 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.32× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: transpose **NumPy wins** | 1,024 elements | 184.0 | 276.0 | 1.50× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 56.6 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| Array method: tolist **NumPy wins** | 3 elements | 128.1 | 130.2 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.5 | 68.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 56.2 | 56.2 | same speed |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,895.5 | 86,387.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 211.5 | 203.8 | 1.04× faster |
| Array method: tolist | 1,024 elements | 17,225.5 | 16,355.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 96.9 | 87.4 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,545.0 | 65,247.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,412.5 | 69,496.0 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,235.0 | 52,173.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,282.9 | 1,124.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 236.0 | 206.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,471.0 | 1,282.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 3 elements | 182.5 | 157.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 282.3 | 239.8 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 155.0 | 131.5 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 167.9 | 139.8 | 1.20× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 113.5 | 86.0 | 1.32× faster |
| Array method: ravel | 3 elements | 113.6 | 86.0 | 1.32× faster |
| Array method: reshape | 3 elements | 170.1 | 128.5 | 1.32× faster |
| zeros | 1,024 elements | 200.6 | 150.5 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 950.0 | 1.37× faster |
| arcsin | 1,024 elements | 4,052.5 | 2,958.5 | 1.37× faster |
| sqrt | 1,024 elements | 574.6 | 416.0 | 1.38× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,075.0 | 9,405.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| random.seed | seed value | 1,336.5 | 952.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,270.0 | 9,375.0 | 1.42× faster |
| arctan | 1,024 elements | 3,576.5 | 2,526.5 | 1.42× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| empty | 1,024 elements | 148.4 | 102.2 | 1.45× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,905.0 | 1.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 430.0 | 1.47× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 435.0 | 1.47× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,940.0 | 9,455.0 | 1.47× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 270.0 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| empty | 3 elements | 124.2 | 83.5 | 1.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,330.0 | 1.49× faster |
| nvarray | 3 elements | 129.0 | 86.1 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,330.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Array protocol: unpickle | 3 int64 elements | 2,429.1 | 1,607.0 | 1.51× faster |
| multiply | 1,024 elements | 435.0 | 284.5 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,729.3 | 1,782.0 | 1.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,790.0 | 3,760.0 | 1.54× faster |
| float64 | scalar 3 | 124.0 | 80.5 | 1.54× faster |
| float64 | scalar 1,024 | 123.5 | 80.0 | 1.54× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 550.0 | 1.55× faster |
| zeros | 3 elements | 129.3 | 83.6 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 2,100.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 3,980.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,950.0 | 1.56× faster |
| iterable | 1,024 elements | 110.0 | 70.5 | 1.56× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 440.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: degrees | 8 × 3, float64 | 315.0 | 200.0 | 1.58× faster |
| equal | 1,024 elements | 406.6 | 258.0 | 1.58× faster |
| random.rand | 1,024 elements | 3,840.0 | 2,432.0 | 1.58× faster |
| iterable | 3 elements | 112.0 | 70.5 | 1.59× faster |
| less | 1,024 elements | 406.0 | 255.0 | 1.59× faster |
| indices | 32 × 32 | 2,311.5 | 1,451.0 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 417.1 | 261.2 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 250.0 | 1.60× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 467.6 | 291.3 | 1.61× faster |
| greater equal | 1,024 elements | 400.2 | 248.8 | 1.61× faster |
| Array method: copy | 1,024 elements | 311.1 | 193.3 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,620.0 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,450.0 | 900.0 | 1.61× faster |
| less equal | 1,024 elements | 417.4 | 258.9 | 1.61× faster |
| floor divide | 1,024 elements | 4,870.6 | 3,019.8 | 1.61× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 520.0 | 1.62× faster |
| arcsinh | 1,024 elements | 7,239.0 | 4,478.5 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 407.0 | 250.1 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 424.1 | 260.4 | 1.63× faster |
| array | 3 elements | 215.8 | 132.1 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 580.0 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 405.4 | 247.3 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| greater | 1,024 elements | 409.4 | 247.7 | 1.65× faster |
| nvarray | 1,024 elements | 224.0 | 135.3 | 1.66× faster |
| bitwise xor | 1,024 elements | 470.2 | 283.7 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 295.0 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 419.2 | 252.2 | 1.66× faster |
| bincount | 3 elements | 240.5 | 144.5 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 480.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 323.7 | 193.8 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 486.3 | 290.9 | 1.67× faster |
| Array method: copy | 3 elements | 169.2 | 101.2 | 1.67× faster |
| bitwise or | 1,024 elements | 474.3 | 283.6 | 1.67× faster |
| radians | 3 elements | 222.8 | 133.2 | 1.67× faster |
| fmin | 1,024 elements | 453.0 | 270.5 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,850.0 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| integer less | 1,024 elements, int64 | 414.5 | 246.9 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 439.1 | 261.4 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 555.0 | 330.0 | 1.68× faster |
| isnan | 1,024 elements | 361.0 | 214.5 | 1.68× faster |
| deg2rad | 3 elements | 219.2 | 130.2 | 1.68× faster |
| fmax | 1,024 elements | 446.5 | 265.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,800.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| integer less equal | 1,024 elements, int64 | 417.6 | 246.6 | 1.69× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 424.7 | 249.9 | 1.70× faster |
| isinf | 1,024 elements | 363.0 | 213.5 | 1.70× faster |
| Array method: all | 1,024 elements | 819.9 | 482.0 | 1.70× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,800.0 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 640.4 | 374.5 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| bitwise and | 1,024 elements | 486.5 | 283.4 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,300.0 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 428.6 | 249.1 | 1.72× faster |
| remainder | 3 elements | 251.6 | 145.6 | 1.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 631.7 | 365.3 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 740.0 | 1.73× faster |
| mod | 3 elements | 250.7 | 144.9 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| operator.xor | 1,024 elements | 485.8 | 279.7 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| concatenate | 1,024 elements | 684.5 | 390.0 | 1.76× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 710.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| fabs | 3 elements | 237.5 | 134.5 | 1.77× faster |
| Array method: flatten | 3 elements | 187.4 | 106.1 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,950.0 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 499.6 | 282.1 | 1.77× faster |
| take | 1,024 elements | 1,511.0 | 852.5 | 1.77× faster |
| integer negative | 3 elements, int64 | 223.2 | 125.6 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Arguments: tobytes order | 8 × 3, float64 | 285.0 | 160.0 | 1.78× faster |
| divide | 1,024 elements | 462.9 | 259.0 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 511.8 | 286.0 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,240.0 | 1.79× faster |
| not equal | 1,024 elements | 449.7 | 250.4 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 460.0 | 1.80× faster |
| logical and | 1,024 elements | 751.9 | 415.7 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 530.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,345.8 | 2,397.7 | 1.81× faster |
| Output reuse: abs | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 215.0 | 1.81× faster |
| exp | 1,024 elements | 3,212.5 | 1,770.5 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| divide | 3 elements | 238.4 | 131.3 | 1.82× faster |
| logical or | 1,024 elements | 748.1 | 411.8 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| fmin.different | 1,024 elements | 423.0 | 232.5 | 1.82× faster |
| arcsinh | 3 elements | 262.0 | 144.0 | 1.82× faster |
| sinh | 3 elements | 260.5 | 143.0 | 1.82× faster |
| true divide | 1,024 elements | 453.2 | 248.6 | 1.82× faster |
| isfinite | 1,024 elements | 351.0 | 192.5 | 1.82× faster |
| true divide | 3 elements | 237.6 | 130.2 | 1.82× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,520.0 | 1.83× faster |
| signbit | 1,024 elements | 329.5 | 180.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| fromiter | 3 elements | 413.5 | 225.5 | 1.83× faster |
| integer not equal | 1,024 elements, int64 | 458.5 | 249.7 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,500.0 | 1.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,070.0 | 1,125.0 | 1.84× faster |
| log10 | 3 elements | 239.5 | 130.0 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.3 | 249.5 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.0 | 390.0 | 1.85× faster |
| add | 1,024 elements | 433.9 | 234.9 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,700.0 | 1.85× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 820.0 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| fmax | 3 elements | 269.0 | 144.5 | 1.86× faster |
| integer add | 3 elements, int64 | 240.7 | 129.1 | 1.86× faster |
| integer multiply | 3 elements, int64 | 239.7 | 128.2 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| degrees | 3 elements | 218.6 | 116.8 | 1.87× faster |
| empty like | 3 elements | 205.0 | 109.5 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 315.0 | 1.87× faster |
| fmin | 3 elements | 268.0 | 143.0 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: take clip | 512 × 3, float64 | 1,875.0 | 1,000.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| trunc | 1,024 elements | 393.0 | 209.5 | 1.88× faster |
| Output reuse: clip | 512 × 3, float64 | 1,820.0 | 970.0 | 1.88× faster |
| ndim | 1,024 elements | 159.5 | 85.0 | 1.88× faster |
| ndim | 3 elements | 160.5 | 85.5 | 1.88× faster |
| rad2deg | 3 elements | 220.4 | 117.4 | 1.88× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 420.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| integer true divide | 1,024 elements, int64 | 1,202.5 | 635.6 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,100.0 | 1.89× faster |
| trunc | 3 elements | 255.0 | 134.5 | 1.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 235.4 | 124.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,050.5 | 2,650.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| subtract | 1,024 elements | 436.5 | 228.2 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| integer minimum | 1,024 elements, int64 | 465.8 | 243.4 | 1.91× faster |
| unique: return counts | 512 elements | 7,235.0 | 3,780.0 | 1.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| Output reuse: log | 8 × 3, float64 | 365.0 | 190.0 | 1.92× faster |
| Array method: astype | 3 elements | 214.8 | 111.8 | 1.92× faster |
| Array protocol: pickle | 3 int64 elements | 3,821.8 | 1,989.1 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: not equal | 512 × 3, float64 | 655.0 | 340.0 | 1.93× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 675.0 | 350.0 | 1.93× faster |
| Array method: max | 1,024 elements | 460.4 | 238.7 | 1.93× faster |
| random.uniform | 1,024 elements | 4,798.5 | 2,486.0 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| integer subtract | 3 elements, int64 | 253.9 | 131.3 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 310.0 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,100.0 | 8,300.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,228.4 | 630.9 | 1.95× faster |
| logical xor | 3 elements | 249.5 | 127.7 | 1.95× faster |
| integer maximum | 1,024 elements, int64 | 445.8 | 227.1 | 1.96× faster |
| logical not | 1,024 elements | 678.2 | 344.9 | 1.97× faster |
| operator.divmod | 3 elements | 593.4 | 301.6 | 1.97× faster |
| integer divide | 1,024 elements, int64 | 1,252.4 | 636.1 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| arcsin | 3 elements | 243.5 | 123.5 | 1.97× faster |
| log | 3 elements | 235.0 | 119.0 | 1.97× faster |
| arctan2 | 3 elements | 264.8 | 133.8 | 1.98× faster |
| maximum | 1,024 elements | 434.2 | 219.2 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,320.0 | 3,695.0 | 1.98× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,105.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 570.0 | 1.98× faster |
| log1p | 3 elements | 247.5 | 124.5 | 1.99× faster |
| log1p | 1,024 elements | 4,977.0 | 2,500.0 | 1.99× faster |
| log2 | 3 elements | 253.0 | 127.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| floor divide | 3 elements | 263.6 | 131.7 | 2.00× faster |
| expm1 | 3 elements | 243.5 | 121.5 | 2.00× faster |
| integer power | 3 elements, int64 | 239.1 | 119.3 | 2.00× faster |
| copy | 1,024 elements | 463.5 | 231.0 | 2.01× faster |
| square | 1,024 elements | 388.0 | 193.0 | 2.01× faster |
| minimum | 1,024 elements | 436.1 | 216.9 | 2.01× faster |
| integer floor divide | 3 elements, int64 | 241.3 | 120.0 | 2.01× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,600.0 | 2.02× faster |
| integer negative | 1,024 elements, int64 | 401.2 | 198.8 | 2.02× faster |
| absolute | 1,024 elements | 369.6 | 183.1 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,850.0 | 10,800.0 | 2.02× faster |
| integer divmod | 3 elements, int64 | 577.9 | 285.6 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 380.1 | 187.8 | 2.02× faster |
| exp | 3 elements | 238.0 | 117.5 | 2.03× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| Array method: min | 1,024 elements | 455.1 | 224.6 | 2.03× faster |
| negative | 1,024 elements | 375.9 | 185.1 | 2.03× faster |
| rint | 3 elements | 258.0 | 127.0 | 2.03× faster |
| integer pow | 3 elements, int64 | 240.1 | 117.9 | 2.04× faster |
| expm1 | 1,024 elements | 3,901.0 | 1,914.0 | 2.04× faster |
| logical or | 3 elements | 248.6 | 121.8 | 2.04× faster |
| arctan | 3 elements | 256.5 | 125.5 | 2.04× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 273.6 | 133.5 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 200.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 200.0 | 2.05× faster |
| abs | 1,024 elements | 383.5 | 187.0 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| integer less | 3 elements, int64 | 255.0 | 123.8 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| integer remainder | 3 elements, int64 | 239.4 | 115.7 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 377.0 | 182.0 | 2.07× faster |
| concatenate | 3 elements | 390.0 | 188.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,800.0 | 2.09× faster |
| bitwise or | 3 elements | 245.7 | 117.7 | 2.09× faster |
| sign | 1,024 elements | 725.8 | 347.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| fmin.different | 3 elements | 238.5 | 114.0 | 2.09× faster |
| column stack | 1,024 elements | 1,654.0 | 790.0 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 400.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.add | 3 elements, int64 | 282.5 | 133.4 | 2.12× faster |
| integer maximum | 3 elements, int64 | 247.6 | 116.8 | 2.12× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 400.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| bitwise and | 3 elements | 256.3 | 120.4 | 2.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,000.0 | 6,100.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| floor | 1,024 elements | 368.1 | 172.6 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 275.5 | 129.1 | 2.13× faster |
| integer operator.multiply | 3 elements, int64 | 265.1 | 124.2 | 2.13× faster |
| frombuffer.writable | 3 elements | 185.0 | 86.5 | 2.14× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 86.5 | 2.14× faster |
| integer mod | 3 elements, int64 | 239.3 | 111.8 | 2.14× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,355.0 | 1,100.0 | 2.14× faster |
| bitwise xor | 3 elements | 246.3 | 115.0 | 2.14× faster |
| integer not equal | 3 elements, int64 | 242.3 | 113.1 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| rint | 1,024 elements | 468.0 | 218.0 | 2.15× faster |
| integer add | 1,024 elements, int64 | 475.5 | 221.4 | 2.15× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 108.5 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| hypot | 3 elements | 258.2 | 119.8 | 2.16× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| empty like | 1,024 elements | 229.0 | 106.0 | 2.16× faster |
| right shift | 3 elements | 257.1 | 118.9 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Array method: astype | 1,024 elements | 454.8 | 209.9 | 2.17× faster |
| square | 3 elements | 236.5 | 109.0 | 2.17× faster |
| integer greater equal | 3 elements, int64 | 245.2 | 112.9 | 2.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| integer less equal | 3 elements, int64 | 252.0 | 115.8 | 2.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,045.0 | 480.0 | 2.18× faster |
| right shift | 1,024 elements | 540.4 | 248.1 | 2.18× faster |
| sin | 3 elements | 238.1 | 109.2 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 220.0 | 2.18× faster |
| isscalar | 1,024 elements | 533.5 | 244.5 | 2.18× faster |
| copy | 3 elements | 311.0 | 142.5 | 2.18× faster |
| signbit | 3 elements | 239.0 | 109.5 | 2.18× faster |
| isscalar | 3 elements | 538.5 | 246.0 | 2.19× faster |
| greater equal | 3 elements | 254.2 | 116.1 | 2.19× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| cos | 3 elements | 220.9 | 100.8 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| integer equal | 3 elements, int64 | 241.0 | 109.9 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,250.0 | 4,650.0 | 2.20× faster |
| Output reuse: cos | 512 × 3, float64 | 5,515.0 | 2,500.0 | 2.21× faster |
| integer operator.subtract | 3 elements, int64 | 267.6 | 121.1 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,210.0 | 1,000.0 | 2.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| bitwise invert | 3 elements | 220.9 | 99.9 | 2.21× faster |
| integer greater | 3 elements, int64 | 242.3 | 109.3 | 2.22× faster |
| integer operator.power | 3 elements, int64 | 263.0 | 118.6 | 2.22× faster |
| logical and | 3 elements | 259.0 | 116.6 | 2.22× faster |
| ceil | 1,024 elements | 390.5 | 175.8 | 2.22× faster |
| size | 3 elements | 200.0 | 90.0 | 2.22× faster |
| size | 1,024 elements | 200.0 | 90.0 | 2.22× faster |
| tan | 3 elements | 226.9 | 101.9 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| left shift | 3 elements | 273.9 | 122.6 | 2.23× faster |
| integer positive | 3 elements, int64 | 224.4 | 100.3 | 2.24× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 420.0 | 2.24× faster |
| copysign | 1,024 elements | 701.0 | 313.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| less equal | 3 elements | 250.2 | 111.5 | 2.24× faster |
| arccos | 3 elements | 223.8 | 99.6 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| maximum | 3 elements | 252.5 | 112.0 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,250.0 | 2.26× faster |
| isfinite | 3 elements | 245.0 | 108.5 | 2.26× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 270.0 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| minimum | 3 elements | 249.9 | 110.4 | 2.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 750.0 | 2.27× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,565.0 | 690.0 | 2.27× faster |
| integer operator.add | 1,024 elements, int64 | 483.9 | 213.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| isnan | 3 elements | 243.5 | 107.0 | 2.28× faster |
| not equal | 3 elements | 254.9 | 112.0 | 2.28× faster |
| isinf | 3 elements | 245.0 | 107.5 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 3,200.0 | 2.28× faster |
| greater | 3 elements | 251.3 | 110.0 | 2.28× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| operator.right shift | 1,024 elements | 588.4 | 257.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| sign | 3 elements | 222.2 | 96.9 | 2.29× faster |
| interp.periodic | 1,024 elements | 25,401.5 | 11,069.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,400.0 | 2.30× faster |
| less | 3 elements | 256.9 | 111.8 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 670.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| power | 1,024 elements | 6,818.0 | 2,958.4 | 2.30× faster |
| copysign | 3 elements | 257.0 | 111.5 | 2.30× faster |
| positive | 3 elements | 232.6 | 100.9 | 2.31× faster |
| left shift | 1,024 elements | 539.1 | 233.8 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| equal | 3 elements | 254.1 | 110.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| operator.right shift | 3 elements | 270.4 | 116.6 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,550.0 | 2.32× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| arccos | 1,024 elements | 4,272.2 | 1,837.5 | 2.33× faster |
| atleast 1d | 1,024 elements | 207.0 | 89.0 | 2.33× faster |
| operator.left shift | 3 elements | 272.8 | 117.2 | 2.33× faster |
| invert | 3 elements | 222.6 | 95.6 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 219.7 | 94.1 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,025.0 | 4,720.0 | 2.34× faster |
| bitwise not | 3 elements | 222.2 | 94.9 | 2.34× faster |
| integer operator.less equal | 3 elements, int64 | 272.8 | 116.5 | 2.34× faster |
| integer minimum | 3 elements, int64 | 273.8 | 116.9 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 8,700.0 | 2.34× faster |
| operator.floordiv | 3 elements | 266.5 | 113.4 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,050.0 | 4,700.0 | 2.35× faster |
| integer abs | 3 elements, int64 | 218.9 | 93.0 | 2.35× faster |
| integer absolute | 3 elements, int64 | 219.4 | 93.2 | 2.35× faster |
| logical not | 3 elements | 225.3 | 95.7 | 2.35× faster |
| operator.left shift | 1,024 elements | 531.7 | 225.7 | 2.36× faster |
| 2D vector absolute value | pre-existing rows | 217.9 | 92.4 | 2.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.9 | 114.4 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| hypot | 1,024 elements | 4,281.9 | 1,808.0 | 2.37× faster |
| sqrt | 3 elements | 213.9 | 90.3 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| ceil | 3 elements | 218.3 | 91.9 | 2.38× faster |
| operator.xor | 3 elements | 270.2 | 113.5 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,700.0 | 2.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 340.0 | 2.38× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 260.0 | 2.38× faster |
| vstack | 1,024 elements | 1,583.0 | 662.5 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 441.6 | 184.5 | 2.39× faster |
| atleast 1d | 3 elements | 212.0 | 88.5 | 2.40× faster |
| result type | 3 elements | 164.7 | 68.7 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| negative | 3 elements | 220.2 | 91.6 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,100.0 | 2.41× faster |
| integer operator.greater | 3 elements, int64 | 268.7 | 111.5 | 2.41× faster |
| integer operator.equal | 3 elements, int64 | 267.5 | 110.9 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| pow | 1,024 elements | 7,166.2 | 2,963.2 | 2.42× faster |
| result type | 1,024 elements | 166.4 | 68.7 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,500.0 | 2.42× faster |
| integer operator.less | 3 elements, int64 | 269.0 | 111.0 | 2.42× faster |
| integer operator.bitwise or | 3 elements, int64 | 276.7 | 114.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 263.4 | 108.3 | 2.43× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,340.0 | 550.0 | 2.44× faster |
| bitwise invert | 1,024 elements | 451.0 | 185.0 | 2.44× faster |
| integer operator.greater equal | 3 elements, int64 | 270.9 | 111.1 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| sinh | 1,024 elements | 6,765.5 | 2,766.5 | 2.45× faster |
| integer abs | 1,024 elements, int64 | 454.6 | 185.8 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 461.1 | 187.9 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.3 | 184.5 | 2.46× faster |
| absolute | 3 elements | 219.5 | 89.3 | 2.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,915.0 | 1,185.0 | 2.46× faster |
| atleast 2d | 1,024 elements | 379.0 | 154.0 | 2.46× faster |
| operator.divmod | 1,024 elements | 1,905.7 | 773.9 | 2.46× faster |
| 3D vector addition | indexed row, tuple as right operand | 551.4 | 223.7 | 2.46× faster |
| searchsorted | 1,024 elements | 9,257.5 | 3,754.0 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,400.0 | 3,000.0 | 2.47× faster |
| divmod | 1,024 elements | 5,233.3 | 2,118.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,184.5 | 478.6 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,400.0 | 2.48× faster |
| abs | 3 elements | 231.0 | 93.2 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 278.5 | 112.3 | 2.48× faster |
| reshape | 1,024 elements | 501.0 | 202.0 | 2.48× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,100.0 | 2.48× faster |
| integer positive | 1,024 elements, int64 | 468.3 | 188.7 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,900.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| integer operator.positive | 3 elements, int64 | 238.6 | 95.8 | 2.49× faster |
| power | 3 elements | 258.2 | 103.6 | 2.49× faster |
| pow | 3 elements | 259.0 | 103.9 | 2.49× faster |
| atleast 2d | 3 elements | 384.0 | 154.0 | 2.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,600.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,050.0 | 420.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,100.0 | 440.0 | 2.50× faster |
| diag | 32 elements | 950.0 | 380.0 | 2.50× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,100.0 | 2.51× faster |
| Output reuse: log | 512 × 3, float64 | 5,285.0 | 2,100.0 | 2.52× faster |
| floor | 3 elements | 220.5 | 87.6 | 2.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,420.0 | 2,940.0 | 2.52× faster |
| log | 1,024 elements | 3,609.0 | 1,426.5 | 2.53× faster |
| integer divmod | 1,024 elements, int64 | 1,897.7 | 749.3 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| arange | 3 elements | 272.8 | 107.4 | 2.54× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 185.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 3D vector unary plus | pre-existing rows | 246.7 | 96.9 | 2.55× faster |
| operator.floordiv | 1,024 elements | 1,220.3 | 479.3 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,250.0 | 4,400.0 | 2.56× faster |
| bool | scalar 3 | 182.0 | 71.0 | 2.56× faster |
| subtract | 3 elements | 243.5 | 94.9 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 458.0 | 178.2 | 2.57× faster |
| Array method: max | 3 elements | 368.4 | 143.3 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| invert | 1,024 elements | 453.5 | 176.1 | 2.58× faster |
| integer operator.negative | 3 elements, int64 | 253.0 | 98.2 | 2.58× faster |
| bitwise not | 1,024 elements | 452.0 | 175.1 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Array method: prod | 3 elements | 440.0 | 170.0 | 2.59× faster |
| unravel index | 3 elements | 539.0 | 208.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.0 | 3,800.0 | 2.59× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,260.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,800.0 | 4,550.0 | 2.59× faster |
| around.decimals | 1,024 elements | 2,204.5 | 848.5 | 2.60× faster |
| bool | scalar 1,024 | 184.5 | 71.0 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 233.7 | 89.9 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| around.decimals | 3 elements | 1,607.0 | 618.0 | 2.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,740.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,800.0 | 2.61× faster |
| round.decimals | 1,024 elements | 2,190.5 | 840.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,130.0 | 1,580.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 237.8 | 90.9 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,050.0 | 2.62× faster |
| column stack | 3 elements | 1,125.0 | 428.0 | 2.63× faster |
| add | 3 elements | 260.3 | 99.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,800.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,800.0 | 4,100.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,900.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,250.0 | 4,250.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,920.5 | 724.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,750.0 | 1,410.0 | 2.66× faster |
| shape | 3 elements | 182.5 | 68.5 | 2.66× faster |
| shape | 1,024 elements | 182.5 | 68.5 | 2.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 450.0 | 2.67× faster |
| 3D vector negation | pre-existing rows | 236.1 | 88.4 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,800.0 | 2.68× faster |
| array equiv | 1,024 elements | 1,304.0 | 486.5 | 2.68× faster |
| 2D vector unary plus | pre-existing rows | 243.7 | 90.8 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,395.0 | 890.0 | 2.69× faster |
| round.decimals | 3 elements | 1,655.0 | 615.0 | 2.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,300.0 | 2.70× faster |
| Array method: min | 3 elements | 385.5 | 142.7 | 2.70× faster |
| full | 1,024 elements | 727.0 | 269.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| sin out | 512 elements | 2,250.0 | 830.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,500.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,500.0 | 2.73× faster |
| Arguments: reshape copy | 8 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,650.0 | 1,700.0 | 2.74× faster |
| array equal | 1,024 elements | 1,087.5 | 397.5 | 2.74× faster |
| arctan2 | 1,024 elements | 8,398.8 | 3,069.7 | 2.74× faster |
| multiply | 3 elements | 244.6 | 89.1 | 2.75× faster |
| nonzero | 3 elements | 441.0 | 160.5 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,979.9 | 720.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,440.0 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 410.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,050.0 | 2.76× faster |
| frombuffer | 1,024 elements | 222.5 | 80.5 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 340.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| Arguments: unique equal nan | 512 elements | 7,365.0 | 2,660.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,670.0 | 600.0 | 2.78× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,615.0 | 580.0 | 2.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 445.0 | 2.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.5 | 103.5 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 660.0 | 2.79× faster |
| Output reuse: sum | 512 × 3, float64 | 5,030.0 | 1,800.0 | 2.79× faster |
| frombuffer | 3 elements | 225.0 | 80.5 | 2.80× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 830.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 750.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 660.0 | 2.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 990.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| ones | 1,024 elements | 776.2 | 274.6 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,384.9 | 840.0 | 2.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 760.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| outer | 1,024 elements | 6,471.0 | 2,269.0 | 2.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,850.0 | 4,150.0 | 2.86× faster |
| vstack | 3 elements | 1,266.5 | 443.5 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| full like | 1,024 elements | 850.5 | 297.0 | 2.86× faster |
| 2D vector negation | pre-existing rows | 248.0 | 86.5 | 2.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,250.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,800.0 | 4,100.0 | 2.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,780.5 | 618.5 | 2.88× faster |
| diag | 3 elements | 747.0 | 259.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,550.0 | 4,350.0 | 2.89× faster |
| log10 | 1,024 elements | 5,272.5 | 1,827.0 | 2.89× faster |
| reshape | 3 elements | 535.5 | 185.5 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| transpose | 1 × 3 | 311.5 | 107.5 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 6,000.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| array equiv | 3 elements | 1,028.5 | 353.0 | 2.91× faster |
| Arguments: index range | 512 × 3, float64 | 18,540.1 | 6,350.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 270.0 | 2.93× faster |
| count nonzero | 3 elements | 224.0 | 76.5 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| normalize | 1,024 elements | 1,838.9 | 627.9 | 2.93× faster |
| transpose | 16 × 64 | 316.0 | 107.5 | 2.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| all | 1,024 elements | 1,304.7 | 442.7 | 2.95× faster |
| eye | 2 × 2 | 741.0 | 250.5 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 480.0 | 2.96× faster |
| integer pow | 1,024 elements, int64 | 1,495.5 | 505.3 | 2.96× faster |
| eye | 32 × 32 | 1,001.5 | 338.0 | 2.96× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 280.0 | 2.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,827.5 | 615.5 | 2.97× faster |
| 2D vector addition | pre-existing rows | 272.9 | 91.9 | 2.97× faster |
| logical xor | 1,024 elements | 898.9 | 302.2 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.0 | 2,100.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.0 | 560.0 | 3.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 735.0 | 3.02× faster |
| 2D vector addition | indexed row, tuple as right operand | 537.3 | 177.8 | 3.02× faster |
| log2 | 1,024 elements | 4,290.5 | 1,418.5 | 3.02× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 165.0 | 3.03× faster |
| Array method: sum | 1,024 elements | 512.8 | 169.0 | 3.03× faster |
| arange | 1,024 elements | 621.6 | 204.3 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 14,760.0 | 4,850.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| Arguments: interp period | 512 elements | 9,535.0 | 3,125.1 | 3.05× faster |
| intp | scalar 1,024 | 214.0 | 70.0 | 3.06× faster |
| 3D vector addition | pre-existing rows | 278.1 | 90.7 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.0 | 4,900.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 195.0 | 3.08× faster |
| stack | 1,024 elements | 1,771.3 | 575.3 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 402.2 | 130.4 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Array method: any | 3 elements | 757.0 | 244.5 | 3.10× faster |
| intp | scalar 3 | 215.5 | 69.5 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| int64 | scalar 1,024 | 217.5 | 70.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: std correction | 512 × 3, float64 | 14,810.1 | 4,750.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,800.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| diagonal | 1 × 3 | 570.5 | 182.0 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,550.0 | 4,950.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D vector subtraction | pre-existing rows | 286.0 | 90.8 | 3.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 260.0 | 3.15× faster |
| integer power | 1,024 elements, int64 | 1,488.0 | 471.2 | 3.16× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,060.0 | 2,235.0 | 3.16× faster |
| flip | 3 elements | 349.5 | 110.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D vector component-wise multiplication | pre-existing rows | 270.7 | 85.3 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,000.0 | 3.17× faster |
| diagonal | 32 × 32 | 577.0 | 181.5 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,950.0 | 4,700.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| divmod | 3 elements | 595.3 | 187.0 | 3.18× faster |
| int64 | scalar 3 | 221.5 | 69.5 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,075.0 | 4,700.0 | 3.21× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,391.5 | 433.0 | 3.21× faster |
| 3D vector component-wise multiplication | pre-existing rows | 281.1 | 87.3 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 18,492.0 | 5,740.4 | 3.22× faster |
| 3D vector subtraction | pre-existing rows | 280.3 | 87.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 4,600.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| flip | 1,024 elements | 355.5 | 110.0 | 3.23× faster |
| Array protocol: iter | 3 int64 elements | 440.8 | 136.3 | 3.23× faster |
| random.rand | 3 elements | 408.0 | 126.0 | 3.24× faster |
| array equal | 3 elements | 848.0 | 261.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| count nonzero | 1,024 elements | 511.5 | 157.0 | 3.26× faster |
| isneginf | 1,024 elements | 1,109.5 | 340.5 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,100.0 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,100.0 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,050.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 660.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,655.1 | 4,750.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 4,700.0 | 3.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,650.0 | 500.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 650.0 | 3.31× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 380.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 970.0 | 3.36× faster |
| positive | 1,024 elements | 634.5 | 188.7 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,250.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| moveaxis | 16 × 64 | 2,025.5 | 600.0 | 3.38× faster |
| integer operator.power | 1,024 elements, int64 | 1,589.7 | 470.8 | 3.38× faster |
| Array method: sum | 3 elements | 356.6 | 105.6 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 535.7 | 158.1 | 3.39× faster |
| ravel multi index | 3 elements | 646.0 | 190.5 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,150.0 | 3.39× faster |
| matmul | 3 elements | 457.3 | 134.7 | 3.39× faster |
| Array method: prod | 1,024 elements | 1,662.0 | 489.5 | 3.40× faster |
| squeeze | 1 × 3 | 236.0 | 69.5 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,245.0 | 660.0 | 3.40× faster |
| argmax | 1,024 elements | 1,056.0 | 310.0 | 3.41× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,295.0 | 380.0 | 3.41× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,648.4 | 483.3 | 3.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 280.0 | 3.43× faster |
| frombuffer.offset | 3 elements | 410.0 | 119.5 | 3.43× faster |
| frombuffer.offset | 1,024 elements | 412.0 | 120.0 | 3.43× faster |
| random.randint | 1,024 elements | 9,583.5 | 2,790.0 | 3.43× faster |
| remainder | 1,024 elements | 4,904.3 | 1,427.3 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 420.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| fliplr | 3 elements | 280.0 | 81.0 | 3.46× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 560.0 | 3.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 645.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,055.0 | 590.0 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 6,290.0 | 1,800.0 | 3.49× faster |
| sort | 3 elements, non-monotonic | 655.5 | 187.5 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| ix  | 1,024 elements | 1,655.1 | 471.0 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.5 | 144.0 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| Array method: any | 1,024 elements | 861.0 | 243.5 | 3.54× faster |
| integer mod | 1,024 elements, int64 | 1,718.0 | 485.8 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| mod | 1,024 elements | 4,908.5 | 1,371.1 | 3.58× faster |
| trace | 32 × 32 | 883.0 | 246.5 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.1 | 1,940.0 | 3.59× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 290.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| fliplr | 1,024 elements | 294.0 | 81.5 | 3.61× faster |
| cumprod | 1,024 elements | 4,751.1 | 1,314.0 | 3.62× faster |
| ones like | 1,024 elements | 1,011.5 | 279.5 | 3.62× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,050.0 | 290.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,000.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| integer remainder | 1,024 elements, int64 | 1,709.2 | 471.2 | 3.63× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 270.0 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 550.0 | 3.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 4,700.0 | 3.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 560.0 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 850.0 | 3.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 460.0 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 501.3 | 137.2 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 513.4 | 140.4 | 3.66× faster |
| broadcast arrays | 1,024 elements | 920.0 | 251.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| flatnonzero | 3 elements | 765.0 | 208.0 | 3.68× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,135.0 | 580.0 | 3.68× faster |
| where | 3 elements | 486.8 | 132.2 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.0 | 137.9 | 3.68× faster |
| moveaxis | 1 × 3 | 2,052.5 | 557.0 | 3.68× faster |
| diff | 1,024 elements | 1,615.0 | 437.5 | 3.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,510.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| integer divide | 3 elements, int64 | 518.3 | 139.9 | 3.70× faster |
| meshgrid | two 32-element vectors | 7,764.0 | 2,094.5 | 3.71× faster |
| vecdot | 3 elements | 413.5 | 111.5 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| linalg.norm | 1,024 elements | 1,166.3 | 313.7 | 3.72× faster |
| ix  | 3 elements | 1,671.4 | 449.2 | 3.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.0 | 136.6 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 556.5 | 149.3 | 3.73× faster |
| identity | 32 × 32 | 1,370.0 | 367.5 | 3.73× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,045.0 | 280.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 498.8 | 133.4 | 3.74× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| Arguments: ones like shape | 8 × 3, float64 | 865.0 | 230.0 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 519.1 | 137.9 | 3.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,845.0 | 490.0 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 519.8 | 137.8 | 3.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,150.0 | 1,100.0 | 3.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 525.3 | 139.0 | 3.78× faster |
| stack | 3 elements | 1,362.7 | 360.5 | 3.78× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| fromiter | 1,024 elements | 13,439.0 | 3,541.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,050.0 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.0 | 138.8 | 3.81× faster |
| broadcast arrays | 3 elements | 952.0 | 249.5 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 800.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 503.9 | 131.7 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| linspace: dtype=bool | 512 samples | 3,570.0 | 930.0 | 3.84× faster |
| diff | 3 elements | 1,373.5 | 356.5 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 419.6 | 108.8 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 515.8 | 133.2 | 3.87× faster |
| squared distance | 1,024 elements | 1,232.4 | 317.4 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 380.0 | 3.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,220.0 | 570.0 | 3.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,464.9 | 2,425.0 | 3.90× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,885.0 | 1,250.0 | 3.91× faster |
| where | 1,024 elements | 1,071.0 | 274.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,900.0 | 1,250.0 | 3.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,765.0 | 450.0 | 3.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 540.0 | 3.93× faster |
| integer true divide | 3 elements, int64 | 519.3 | 132.1 | 3.93× faster |
| linspace: dtype=int64 | 512 samples | 3,975.0 | 1,010.0 | 3.94× faster |
| broadcast shapes | 1,024 elements | 893.5 | 226.5 | 3.94× faster |
| integer operator.matmul | 3 elements, int64 | 485.2 | 122.9 | 3.95× faster |
| deg2rad | 1,024 elements | 1,182.5 | 298.8 | 3.96× faster |
| 2D vector subtraction | existing row, tuple as left operand | 432.3 | 108.8 | 3.97× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 440.0 | 3.98× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.8 | 110.9 | 4.01× faster |
| broadcast shapes | 3 elements | 919.0 | 229.0 | 4.01× faster |
| 3D vector addition | existing row, tuple as left operand | 446.8 | 111.2 | 4.02× faster |
| Output reuse: var | 512 × 3, float64 | 14,160.0 | 3,510.0 | 4.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,100.0 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 1,000.0 | 4.05× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,385.0 | 7,495.0 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 448.3 | 110.5 | 4.06× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,450.0 | 4.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 449.1 | 110.3 | 4.07× faster |
| 2D vector addition | existing row, tuple as right operand | 427.5 | 104.9 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| matmul | 1,024 elements | 890.0 | 218.2 | 4.08× faster |
| radians | 1,024 elements | 1,261.8 | 309.2 | 4.08× faster |
| isposinf | 1,024 elements | 1,390.5 | 340.0 | 4.09× faster |
| 2D vector addition | existing row, tuple as left operand | 431.3 | 105.4 | 4.09× faster |
| rollaxis | 16 × 64 | 503.5 | 123.0 | 4.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 190.0 | 4.11× faster |
| rollaxis | 1 × 3 | 505.0 | 123.0 | 4.11× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,220.0 | 295.0 | 4.14× faster |
| unique: return index | 512 elements | 8,575.0 | 2,070.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| Arguments: var correction | 512 × 3, float64 | 14,260.1 | 3,430.0 | 4.16× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,777.0 | 5,237.5 | 4.16× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,160.0 | 1,240.0 | 4.16× faster |
| rad2deg | 1,024 elements | 1,218.7 | 292.6 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| degrees | 1,024 elements | 1,188.0 | 285.1 | 4.17× faster |
| Array method: all | 3 elements | 607.3 | 145.7 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,470.0 | 7,050.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 424.8 | 101.3 | 4.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| repeat | 1,024 elements | 1,858.0 | 442.0 | 4.20× faster |
| hstack | 1,024 elements | 1,457.0 | 345.9 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| take | 3 elements | 754.5 | 178.5 | 4.23× faster |
| identity | 2 × 2 | 1,133.5 | 267.5 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 444.8 | 104.9 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,390.0 | 3,380.0 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as left operand | 449.6 | 105.4 | 4.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 185.0 | 4.27× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,250.0 | 2,400.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.4 | 104.6 | 4.30× faster |
| integer operator.true divide | 3 elements, int64 | 543.2 | 125.8 | 4.32× faster |
| around | 1,024 elements | 898.5 | 208.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,385.0 | 6,090.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.0 | 102.3 | 4.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,480.0 | 340.0 | 4.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,620.0 | 830.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 477.7 | 109.2 | 4.37× faster |
| ptp | 1,024 elements | 1,557.0 | 355.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| cumsum | 1,024 elements | 4,425.0 | 1,008.0 | 4.39× faster |
| expand dims | 3 elements | 1,172.0 | 266.5 | 4.40× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,455.0 | 1,240.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector dot product | pre-existing rows | 347.1 | 78.8 | 4.40× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 440.0 | 4.41× faster |
| clip | 1,024 elements | 1,638.3 | 370.6 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,730.0 | 390.0 | 4.44× faster |
| Array protocol: iter | 1,024 int64 elements | 23,146.0 | 5,215.1 | 4.44× faster |
| expand dims | 1,024 elements | 1,188.5 | 267.0 | 4.45× faster |
| 3D vector addition | existing row, tuple as right operand | 471.9 | 105.9 | 4.46× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 410.0 | 4.46× faster |
| round | 1,024 elements | 831.6 | 186.0 | 4.47× faster |
| Output reuse: amax | 512 × 3, float64 | 8,945.0 | 2,000.0 | 4.47× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,130.0 | 3,380.0 | 4.48× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,555.0 | 570.0 | 4.48× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,200.0 | 6,050.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,050.0 | 900.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,970.0 | 660.0 | 4.50× faster |
| operator.matmul | 3 elements | 437.0 | 97.0 | 4.51× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 8,015.0 | 1,770.0 | 4.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 1,200.0 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,000.0 | 880.0 | 4.55× faster |
| full like | 3 elements | 602.0 | 132.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 500.0 | 4.58× faster |
| broadcast to | 1,024 elements | 1,595.0 | 347.0 | 4.60× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 620.0 | 4.60× faster |
| bincount | 1,024 elements | 1,248.5 | 271.5 | 4.60× faster |
| 3D vector subtraction | existing row, tuple as right operand | 482.9 | 105.0 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,565.0 | 340.0 | 4.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 650.0 | 4.62× faster |
| ravel multi index | 1,024 elements | 3,990.5 | 864.5 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 160.0 | 4.62× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 170.0 | 4.65× faster |
| broadcast to | 3 elements | 1,606.0 | 345.5 | 4.65× faster |
| dot | 3 elements | 346.2 | 74.4 | 4.65× faster |
| argwhere | 1,024 elements | 3,419.0 | 730.4 | 4.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 360.0 | 4.69× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,610.0 | 980.0 | 4.70× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| 2D vector cross product | pre-existing rows | 359.0 | 76.1 | 4.72× faster |
| array split | 1,024 elements | 4,405.0 | 933.0 | 4.72× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,205.0 | 890.0 | 4.72× faster |
| interp | 3 elements | 579.0 | 122.5 | 4.73× faster |
| 2D vector dot product | pre-existing rows | 350.1 | 73.9 | 4.74× faster |
| vecdot | 1,024 elements | 865.0 | 182.5 | 4.74× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 310.0 | 4.74× faster |
| full | 3 elements | 488.5 | 103.0 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=bool | 512 elements | 855.0 | 180.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| meshgrid | two 3-element vectors | 7,267.0 | 1,521.5 | 4.78× faster |
| interp.unordered | 3 elements | 557.0 | 116.5 | 4.78× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 970.0 | 4.85× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,875.0 | 385.0 | 4.87× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 195.0 | 4.87× faster |
| interp | 1,024 elements | 3,334.5 | 684.0 | 4.88× faster |
| distance | 1,024 elements | 1,696.6 | 347.7 | 4.88× faster |
| operator.matmul | 1,024 elements | 879.5 | 180.0 | 4.89× faster |
| Output reuse: stack | 512 × 3, float64 | 5,140.0 | 1,050.0 | 4.90× faster |
| split | 1,024 elements | 4,977.0 | 1,014.5 | 4.91× faster |
| Output reuse: take | 512 × 3, float64 | 2,110.0 | 430.0 | 4.91× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,300.0 | 2,300.0 | 4.91× faster |
| Output reuse: logical and | 8 × 3, float64 | 935.0 | 190.0 | 4.92× faster |
| Output reuse: logical xor | 8 × 3, float64 | 935.0 | 190.0 | 4.92× faster |
| array split | 3 elements | 3,817.0 | 775.0 | 4.93× faster |
| repeat | 3 elements | 648.5 | 131.5 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| dot | 1,024 elements | 783.1 | 158.0 | 4.96× faster |
| array | 1,024 elements | 18,481.0 | 3,697.8 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,460.0 | 490.0 | 5.02× faster |
| prod | 1,024 elements | 2,258.5 | 448.0 | 5.04× faster |
| squared length | 1,024 elements | 816.3 | 161.8 | 5.05× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 190.0 | 5.05× faster |
| Array method: mean | 1,024 elements | 1,552.0 | 305.5 | 5.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,550.0 | 500.0 | 5.10× faster |
| inner | 3 elements | 485.0 | 95.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 2,400.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 300.0 | 5.20× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,300.0 | 2,350.0 | 5.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 995.0 | 190.0 | 5.24× faster |
| Output reuse: isneginf | 8 × 3, float64 | 840.0 | 160.0 | 5.25× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,470.0 | 470.0 | 5.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| determinant | 32 × 32 | 6,288.0 | 1,189.8 | 5.28× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 500.0 | 5.30× faster |
| flatnonzero | 1,024 elements | 2,671.5 | 504.0 | 5.30× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 245.0 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 500.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| inner | 1,024 elements | 1,008.0 | 186.5 | 5.40× faster |
| linalg.det | 32 × 32 | 6,669.7 | 1,231.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| amax | 1,024 elements | 1,020.3 | 187.4 | 5.44× faster |
| 3D vector squared length | pre-existing rows | 381.8 | 70.0 | 5.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 750.0 | 5.47× faster |
| 2D vector squared length | pre-existing rows | 377.8 | 69.1 | 5.47× faster |
| nonzero | 1,024 elements | 2,380.5 | 434.5 | 5.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,850.0 | 700.0 | 5.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 590.0 | 5.51× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,100.0 | 925.0 | 5.51× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 250.0 | 5.52× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,930.0 | 530.0 | 5.53× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,470.0 | 1,710.0 | 5.54× faster |
| unique with inverse indices | 512 elements, int64, reversed | 12,800.0 | 2,300.0 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,695.0 | 660.0 | 5.60× faster |
| squared length | 3 elements | 387.1 | 69.1 | 5.60× faster |
| split | 3 elements | 4,880.0 | 867.5 | 5.63× faster |
| isclose | 1,024 elements | 10,294.0 | 1,818.5 | 5.66× faster |
| argmin | 1,024 elements | 1,061.5 | 187.5 | 5.66× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| amin | 1,024 elements | 1,073.4 | 186.6 | 5.75× faster |
| trace | 1 × 3 | 1,396.0 | 242.0 | 5.77× faster |
| Arguments: unique options | 512 elements | 16,530.0 | 2,850.0 | 5.80× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 320.0 | 5.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,258.2 | 215.8 | 5.83× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,340.0 | 1,255.0 | 5.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 800.0 | 5.88× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,880.0 | 320.0 | 5.88× faster |
| diagflat | 32 elements | 2,574.0 | 438.0 | 5.88× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,030.0 | 2,840.0 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| Output reuse: prod | 512 × 3, float64 | 5,750.0 | 955.0 | 6.02× faster |
| hstack | 3 elements | 944.3 | 156.8 | 6.02× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,690.0 | 445.0 | 6.04× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,325.0 | 1,700.0 | 6.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,130.0 | 1,660.0 | 6.10× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,125.0 | 1,655.0 | 6.12× faster |
| Array method: mean | 3 elements | 1,491.5 | 242.5 | 6.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 220.0 | 6.18× faster |
| ones | 3 elements | 542.0 | 87.4 | 6.20× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,305.0 | 210.0 | 6.21× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,850.0 | 1,900.0 | 6.24× faster |
| around | 3 elements | 743.0 | 119.0 | 6.24× faster |
| argmax | 3 elements | 772.5 | 122.0 | 6.33× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 1,800.0 | 6.33× faster |
| Output reuse: amin | 512 × 3, float64 | 8,950.0 | 1,410.0 | 6.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,020.0 | 475.0 | 6.36× faster |
| argmin | 3 elements | 780.0 | 121.0 | 6.45× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,815.0 | 900.0 | 6.46× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,045.0 | 470.0 | 6.48× faster |
| sum | 1,024 elements | 1,101.7 | 169.7 | 6.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 420.0 | 6.55× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,340.0 | 2,340.0 | 6.56× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,280.0 | 1,110.0 | 6.56× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 260.0 | 6.58× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 410.0 | 6.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| ones like | 3 elements | 772.0 | 116.5 | 6.63× faster |
| allclose | 1,024 elements | 11,448.5 | 1,725.0 | 6.64× faster |
| zeros like | 1,024 elements | 916.0 | 137.7 | 6.65× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| unique: return index | 8 elements | 2,780.0 | 410.0 | 6.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| random.uniform | 3 elements | 1,141.5 | 167.0 | 6.84× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,300.0 | 190.0 | 6.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,095.0 | 160.0 | 6.84× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,675.0 | 1,120.0 | 6.85× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,735.0 | 250.0 | 6.94× faster |
| searchsorted | 3 elements | 647.5 | 92.5 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,205.0 | 4,250.0 | 7.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| linspace | 1,024 elements | 3,317.8 | 465.3 | 7.13× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 1,700.0 | 7.15× faster |
| argsort | 3 elements, non-monotonic | 949.5 | 132.5 | 7.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| tile | 1,024 elements | 2,251.5 | 312.5 | 7.20× faster |
| round | 3 elements | 700.8 | 96.8 | 7.24× faster |
| diagflat | 3 elements | 2,500.0 | 345.0 | 7.25× faster |
| linspace: dtype=int64 | 8 samples | 3,270.0 | 450.0 | 7.27× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 240.0 | 7.29× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 390.0 | 7.31× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,335.0 | 3,420.0 | 7.41× faster |
| outer | 3 elements | 1,107.5 | 149.5 | 7.41× faster |
| ptp | 3 elements | 1,388.0 | 186.5 | 7.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,720.0 | 3,450.0 | 7.46× faster |
| linspace: dtype=bool | 8 samples | 3,060.0 | 410.0 | 7.46× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,320.0 | 1,110.0 | 7.50× faster |
| std | 1,024 elements | 6,668.0 | 881.0 | 7.57× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 6,325.0 | 830.0 | 7.62× faster |
| any | 3 elements | 1,203.5 | 157.0 | 7.67× faster |
| zeros like | 3 elements | 667.2 | 86.6 | 7.70× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,350.0 | 1,600.0 | 7.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,610.0 | 3,390.0 | 7.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,215.0 | 3,460.0 | 7.87× faster |
| linspace: retstep=True | 8 samples | 2,675.0 | 340.0 | 7.87× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 310.0 | 7.87× faster |
| cumsum | 3 elements | 1,019.5 | 129.5 | 7.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 800.0 | 7.88× faster |
| prod | 3 elements | 953.0 | 121.0 | 7.88× faster |
| isneginf | 3 elements | 851.0 | 107.0 | 7.95× faster |
| squared distance | 3 elements | 606.8 | 76.1 | 7.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| nansum | 1,024 elements, finite/NaN | 4,407.5 | 549.0 | 8.03× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 410.0 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D vector squared distance | pre-existing rows | 606.1 | 73.0 | 8.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,650.0 | 800.0 | 8.31× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,620.0 | 3,440.0 | 8.32× faster |
| mean | 1,024 elements | 1,810.0 | 217.5 | 8.32× faster |
| 3D vector squared distance | pre-existing rows | 604.1 | 72.4 | 8.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| Arguments: interp period | 8 elements | 6,045.0 | 720.0 | 8.40× faster |
| amax | 3 elements | 900.6 | 106.2 | 8.48× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,815.0 | 3,510.0 | 8.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,340.0 | 3,420.0 | 8.58× faster |
| amin | 3 elements | 895.7 | 104.3 | 8.59× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,460.0 | 170.0 | 8.59× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,370.0 | 1,550.0 | 8.63× faster |
| cross | 1,024 × 3 | 16,195.0 | 1,875.4 | 8.64× faster |
| any | 1,024 elements | 1,363.5 | 157.5 | 8.66× faster |
| var | 1,024 elements | 5,549.0 | 640.5 | 8.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,950.0 | 800.0 | 8.69× faster |
| cumprod | 3 elements | 967.9 | 111.4 | 8.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 210.0 | 8.76× faster |
| interp.unordered | 1,024 elements | 46,717.0 | 5,264.5 | 8.87× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,310.0 | 260.0 | 8.88× faster |
| sum | 3 elements | 941.8 | 105.8 | 8.90× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,905.1 | 210.0 | 9.07× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 180.0 | 9.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector length (norm) | pre-existing rows | 733.4 | 80.2 | 9.14× faster |
| linalg.norm | 3 elements | 732.2 | 79.8 | 9.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 10,035.0 | 1,090.0 | 9.21× faster |
| 2D vector length (norm) | pre-existing rows | 766.1 | 83.2 | 9.21× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,310.0 | 250.0 | 9.24× faster |
| indices | 2 × 2 | 1,742.5 | 187.5 | 9.29× faster |
| clip | 3 elements | 1,311.0 | 139.7 | 9.38× faster |
| 2D vector distance | pre-existing rows | 1,019.8 | 107.3 | 9.50× faster |
| fabs | 1,024 elements | 2,122.5 | 223.0 | 9.52× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,020.0 | 210.0 | 9.62× faster |
| interp.periodic | 3 elements | 5,600.0 | 580.0 | 9.66× faster |
| isposinf | 3 elements | 1,038.5 | 106.5 | 9.75× faster |
| Output reuse: mean | 8 × 3, float64 | 2,345.0 | 240.0 | 9.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,850.0 | 700.0 | 9.79× faster |
| roll | 1,024 elements | 4,578.5 | 466.0 | 9.83× faster |
| distance | 3 elements | 1,057.7 | 106.9 | 9.89× faster |
| sin | 1,024 elements | 4,167.0 | 417.4 | 9.98× faster |
| 3D vector distance | pre-existing rows | 1,016.1 | 101.4 | 10.02× faster |
| Output reuse: any | 512 × 3, float64 | 5,165.0 | 510.0 | 10.13× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| cos | 1,024 elements | 4,238.3 | 416.0 | 10.19× faster |
| all | 3 elements | 1,126.2 | 109.6 | 10.28× faster |
| tan | 1,024 elements | 4,382.8 | 426.5 | 10.28× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 295.0 | 10.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,350.0 | 600.0 | 10.58× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,985.0 | 185.0 | 10.73× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,811.5 | 1,937.5 | 10.74× faster |
| mean | 3 elements | 1,645.5 | 152.5 | 10.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,450.0 | 755.0 | 11.19× faster |
| Output reuse: all | 512 × 3, float64 | 5,325.0 | 470.0 | 11.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| nansum | 3 elements, finite/NaN | 2,388.0 | 210.0 | 11.37× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,850.0 | 600.0 | 11.42× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,826.5 | 1,781.0 | 11.69× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 470.0 | 11.77× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,350.0 | 1,040.0 | 11.88× faster |
| Output reuse: var | 8 × 3, float64 | 5,230.0 | 440.0 | 11.89× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.0 | 230.0 | 12.04× faster |
| linspace | 3 elements | 2,428.7 | 193.5 | 12.55× faster |
| normalize | 3 elements | 1,130.9 | 88.6 | 12.76× faster |
| random.randint | 3 elements | 2,699.0 | 207.5 | 13.01× faster |
| determinant | 3 × 3 | 1,496.3 | 114.8 | 13.03× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,205.0 | 2,160.0 | 13.06× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,395.0 | 2,140.0 | 13.27× faster |
| 3D vector normalization | pre-existing rows | 1,171.5 | 88.2 | 13.28× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,280.0 | 2,190.0 | 13.37× faster |
| 2D vector normalization | pre-existing rows | 1,167.1 | 87.2 | 13.38× faster |
| linalg.det | 3 × 3 | 1,634.7 | 121.9 | 13.41× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,450.0 | 2,190.0 | 13.45× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,954.9 | 2,050.0 | 13.64× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,055.0 | 2,110.0 | 13.77× faster |
| unique: return counts | 8 elements | 5,100.0 | 370.0 | 13.78× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,100.0 | 2,250.0 | 14.27× faster |
| tile | 3 elements | 1,929.5 | 133.0 | 14.51× faster |
| roll | 3 elements | 4,278.0 | 289.5 | 14.78× faster |
| Arguments: var correction | 8 × 3, float64 | 5,340.0 | 360.0 | 14.83× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,715.0 | 520.0 | 14.84× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,870.0 | 530.0 | 14.85× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,215.0 | 2,100.0 | 14.86× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,655.0 | 380.0 | 14.88× faster |
| argwhere | 3 elements | 1,609.0 | 108.0 | 14.90× faster |
| Arguments: unique equal nan | 8 elements | 5,215.0 | 350.0 | 14.90× faster |
| nanmax | 3 elements, finite/NaN | 1,650.0 | 109.5 | 15.07× faster |
| nanmin | 3 elements, finite/NaN | 1,688.0 | 110.0 | 15.35× faster |
| Array protocol: contains | 3 int64 elements | 1,062.8 | 68.0 | 15.63× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,790.0 | 560.0 | 15.70× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,780.0 | 1,575.0 | 16.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,935.0 | 1,570.0 | 16.52× faster |
| Arguments: std correction | 8 × 3, float64 | 5,640.0 | 340.0 | 16.59× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,975.0 | 360.0 | 16.60× faster |
| Arguments: unique options | 8 elements | 9,150.0 | 540.0 | 16.94× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 330.0 | 16.97× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,910.0 | 1,545.0 | 17.42× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,825.0 | 1,540.0 | 17.42× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,410.0 | 310.0 | 17.45× faster |
| unique | 1,024 elements | 8,234.9 | 428.2 | 19.23× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,060.0 | 810.0 | 21.06× faster |
| unique | 3 elements | 4,700.0 | 199.2 | 23.59× faster |
| unique: axis=0, return counts | 512 × 2 | 133,224.9 | 4,250.0 | 31.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,579.9 | 4,540.0 | 32.51× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,635.1 | 620.0 | 33.28× faster |
| std | 3 elements | 5,371.0 | 158.0 | 33.99× faster |
| unique: axis=0, return index | 8 × 2 | 16,010.0 | 470.0 | 34.06× faster |
| isclose | 3 elements | 8,386.0 | 245.5 | 34.16× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,790.0 | 620.0 | 35.15× faster |
| unique: axis=0, return index | 512 × 2 | 138,710.0 | 3,830.0 | 36.22× faster |
| unique: axis=0, return counts | 8 × 2 | 18,110.0 | 480.0 | 37.73× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,050.2 | 5,010.0 | 38.53× faster |
| var | 3 elements | 4,818.0 | 120.0 | 40.15× faster |
| allclose | 3 elements | 9,624.5 | 141.5 | 68.02× faster |
| 3D vector cross product | pre-existing rows | 11,556.0 | 94.5 | 122.29× faster |
| cross | 3 elements | 11,540.0 | 92.0 | 125.43× faster |
| Array protocol: repr | 3 int64 elements | 13,674.5 | 108.9 | 125.57× faster |
| coplanar | 4 points | 14,590.0 | 51.0 | 286.08× faster |
| coplanar | 1,024 points | 699,401.9 | 982.0 | 712.22× faster |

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
