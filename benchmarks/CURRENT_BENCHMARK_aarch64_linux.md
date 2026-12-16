# nvarray full benchmark (aarch64, linux)

**2026-12-16 06:40 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.24× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 56.3 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.5 | 71.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 68.0 | 69.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 69.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 68.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.5 | same speed |
| Array method: tobytes | 1,024 elements | 226.6 | 215.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,199.0 | 15,314.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,344.5 | 68,387.5 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: transpose | 1,024 elements | 179.0 | 166.5 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,444.5 | 82,493.5 | 1.08× faster |
| Array method: tolist | 3 elements | 135.0 | 123.7 | 1.09× faster |
| Array method: tobytes | 3 elements | 102.0 | 92.8 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,878.0 | 64,298.5 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 145.5 | 131.5 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,207.0 | 50,427.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.5 | 194.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,390.9 | 1,220.6 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 3 elements | 190.5 | 163.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,276.0 | 1,068.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 181.4 | 150.7 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 795.0 | 640.0 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array protocol: reversed | 3 int64 elements | 281.6 | 224.9 | 1.25× faster |
| Array method: ravel | 3 elements | 112.2 | 87.7 | 1.28× faster |
| Array method: ravel | 1,024 elements | 113.4 | 88.0 | 1.29× faster |
| zeros | 1,024 elements | 200.7 | 154.7 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: reshape | 3 elements | 178.2 | 130.4 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,600.0 | 1.38× faster |
| empty | 1,024 elements | 141.2 | 102.2 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,985.0 | 9,225.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 6,600.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,075.0 | 9,250.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,335.0 | 9,350.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| sqrt | 1,024 elements | 580.9 | 404.9 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,600.0 | 1.44× faster |
| add | 1,024 elements | 439.4 | 304.8 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| count nonzero | 1,024 elements | 525.0 | 362.0 | 1.45× faster |
| nvarray | 1,024 elements | 202.6 | 139.5 | 1.45× faster |
| random.seed | seed value | 1,383.5 | 951.5 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,460.0 | 5,120.0 | 1.46× faster |
| isinf | 1,024 elements | 381.5 | 261.5 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| var | 1,024 elements | 5,588.5 | 3,809.5 | 1.47× faster |
| nvarray | 3 elements | 128.6 | 87.6 | 1.47× faster |
| zeros | 3 elements | 129.7 | 87.6 | 1.48× faster |
| var | 3 elements | 5,026.5 | 3,387.5 | 1.48× faster |
| maximum | 1,024 elements | 458.6 | 308.1 | 1.49× faster |
| bincount | 3 elements | 253.0 | 169.5 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| isnan | 1,024 elements | 393.0 | 262.0 | 1.50× faster |
| arcsin | 1,024 elements | 4,307.5 | 2,864.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,320.0 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,929.6 | 1,938.0 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,650.0 | 1,750.0 | 1.51× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.0 | 475.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,100.0 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| integer greater | 1,024 elements, int64 | 399.5 | 263.3 | 1.52× faster |
| float64 | scalar 3 | 131.0 | 86.0 | 1.52× faster |
| float64 | scalar 1,024 | 131.0 | 86.0 | 1.52× faster |
| multiply | 1,024 elements | 459.6 | 301.3 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,120.0 | 4,655.0 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| random.rand | 1,024 elements | 3,733.5 | 2,421.0 | 1.54× faster |
| less | 1,024 elements | 405.8 | 262.8 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,550.0 | 1,650.0 | 1.55× faster |
| indices | 32 × 32 | 2,468.5 | 1,587.5 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,135.0 | 3,945.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| arctan | 1,024 elements | 3,562.5 | 2,286.5 | 1.56× faster |
| Array method: copy | 1,024 elements | 318.4 | 204.3 | 1.56× faster |
| minimum | 1,024 elements | 458.4 | 293.8 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 3,980.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| iterable | 3 elements | 112.5 | 72.0 | 1.56× faster |
| trunc | 3 elements | 241.0 | 154.0 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| fmin | 1,024 elements | 475.0 | 302.5 | 1.57× faster |
| integer subtract | 1,024 elements, int64 | 459.2 | 292.3 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,950.0 | 3,150.0 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 393.7 | 249.7 | 1.58× faster |
| take | 1,024 elements | 1,304.5 | 823.0 | 1.59× faster |
| integer operator.greater equal | 1,024 elements, int64 | 422.1 | 265.7 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 397.3 | 249.9 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 416.4 | 261.9 | 1.59× faster |
| iterable | 1,024 elements | 114.5 | 72.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 397.0 | 249.5 | 1.59× faster |
| bitwise and | 1,024 elements | 512.3 | 321.8 | 1.59× faster |
| empty | 3 elements | 130.9 | 82.2 | 1.59× faster |
| floor divide | 1,024 elements | 5,064.5 | 3,178.4 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 400.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 607.3 | 377.4 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,160.0 | 3,820.0 | 1.61× faster |
| fmax | 1,024 elements | 476.0 | 295.0 | 1.61× faster |
| greater equal | 1,024 elements | 405.7 | 250.8 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| less equal | 1,024 elements | 408.2 | 251.0 | 1.63× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| greater | 1,024 elements | 410.1 | 251.3 | 1.63× faster |
| equal | 1,024 elements | 418.1 | 255.9 | 1.63× faster |
| Array method: all | 1,024 elements | 818.3 | 500.5 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| array | 3 elements | 226.7 | 138.5 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,523.7 | 1,540.9 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 412.8 | 251.8 | 1.64× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 250.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| fabs | 3 elements | 245.0 | 148.5 | 1.65× faster |
| isfinite | 1,024 elements | 375.0 | 227.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 5,900.0 | 1.65× faster |
| integer operator.greater | 1,024 elements, int64 | 414.1 | 250.5 | 1.65× faster |
| deg2rad | 3 elements | 223.6 | 135.0 | 1.66× faster |
| integer not equal | 1,024 elements, int64 | 435.0 | 262.1 | 1.66× faster |
| integer operator.less | 1,024 elements, int64 | 416.0 | 250.1 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 570.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,600.0 | 1.67× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,170.0 | 700.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 418.6 | 250.3 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,910.0 | 4,110.0 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 950.0 | 1.68× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| bitwise or | 1,024 elements | 504.7 | 298.0 | 1.69× faster |
| radians | 3 elements | 215.9 | 127.3 | 1.70× faster |
| rint | 1,024 elements | 376.0 | 221.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 470.0 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| searchsorted | 1,024 elements | 9,516.5 | 5,582.5 | 1.70× faster |
| signbit | 1,024 elements | 356.5 | 209.0 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 501.1 | 293.3 | 1.71× faster |
| Array method: copy | 3 elements | 174.7 | 102.2 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 505.7 | 295.8 | 1.71× faster |
| trunc | 1,024 elements | 381.5 | 223.0 | 1.71× faster |
| Array method: flatten | 1,024 elements | 348.0 | 203.1 | 1.71× faster |
| fmin.different | 1,024 elements | 440.5 | 257.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| integer operator.not equal | 1,024 elements, int64 | 452.3 | 263.7 | 1.72× faster |
| remainder | 3 elements | 249.5 | 145.4 | 1.72× faster |
| arcsinh | 1,024 elements | 7,245.5 | 4,218.0 | 1.72× faster |
| fromiter | 3 elements | 419.0 | 243.5 | 1.72× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 900.0 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| integer operator.multiply | 1,024 elements, int64 | 642.8 | 372.7 | 1.72× faster |
| Array method: flatten | 3 elements | 181.7 | 105.3 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 550.0 | 1.73× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| sin out | 8 elements | 320.0 | 185.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 485.0 | 280.0 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 265.0 | 1.74× faster |
| mod | 3 elements | 249.1 | 143.4 | 1.74× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| not equal | 1,024 elements | 438.7 | 248.8 | 1.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,100.0 | 1.76× faster |
| fmax | 3 elements | 285.0 | 161.5 | 1.76× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 770.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| concatenate | 1,024 elements | 698.0 | 394.5 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.1 | 5,940.1 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,279.1 | 2,413.8 | 1.77× faster |
| divide | 1,024 elements | 458.1 | 258.2 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 2,000.0 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 501.3 | 282.4 | 1.78× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| logical or | 1,024 elements | 747.3 | 418.6 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| arcsinh | 3 elements | 264.5 | 148.0 | 1.79× faster |
| square | 1,024 elements | 404.0 | 226.0 | 1.79× faster |
| true divide | 3 elements | 239.2 | 133.7 | 1.79× faster |
| bitwise xor | 1,024 elements | 551.9 | 308.2 | 1.79× faster |
| integer add | 1,024 elements, int64 | 460.5 | 256.8 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,400.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| integer add | 3 elements, int64 | 240.3 | 133.5 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,220.0 | 1.80× faster |
| logical and | 1,024 elements | 750.6 | 416.1 | 1.80× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 310.1 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.0 | 126.8 | 1.81× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 320.0 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| sinh | 3 elements | 265.5 | 146.0 | 1.82× faster |
| operator.xor | 1,024 elements | 514.2 | 282.7 | 1.82× faster |
| fmin | 3 elements | 291.5 | 160.0 | 1.82× faster |
| ndim | 3 elements | 162.5 | 89.0 | 1.83× faster |
| ndim | 1,024 elements | 162.5 | 89.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,600.0 | 2,510.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| log10 | 3 elements | 242.5 | 132.0 | 1.84× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 405.0 | 220.0 | 1.84× faster |
| arcsin | 3 elements | 251.5 | 136.5 | 1.84× faster |
| exp | 1,024 elements | 3,202.0 | 1,737.0 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| integer minimum | 1,024 elements, int64 | 427.5 | 231.7 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,350.0 | 1.85× faster |
| divide | 3 elements | 249.3 | 134.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,050.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| copy | 1,024 elements | 451.5 | 243.0 | 1.86× faster |
| floor divide | 3 elements | 251.1 | 134.8 | 1.86× faster |
| degrees | 3 elements | 216.4 | 116.0 | 1.87× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,000.0 | 1.87× faster |
| Output reuse: less | 512 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| logical not | 1,024 elements | 670.4 | 358.1 | 1.87× faster |
| integer divide | 1,024 elements, int64 | 1,192.5 | 636.4 | 1.87× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,875.0 | 4,200.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.5 | 199.5 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| log1p | 3 elements | 244.5 | 130.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 415.0 | 220.0 | 1.89× faster |
| integer multiply | 3 elements, int64 | 241.1 | 127.8 | 1.89× faster |
| rad2deg | 3 elements | 218.3 | 115.7 | 1.89× faster |
| empty like | 3 elements | 213.0 | 112.5 | 1.89× faster |
| concatenate | 3 elements | 402.5 | 212.5 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| rint | 3 elements | 235.0 | 124.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,715.0 | 2,486.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| integer true divide | 1,024 elements, int64 | 1,211.7 | 636.3 | 1.90× faster |
| true divide | 1,024 elements | 509.4 | 267.2 | 1.91× faster |
| integer subtract | 3 elements, int64 | 240.3 | 126.0 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| square | 3 elements | 251.5 | 131.5 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| frombuffer.writable | 3 elements | 184.0 | 96.0 | 1.92× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,650.0 | 860.0 | 1.92× faster |
| arctan | 3 elements | 252.5 | 131.5 | 1.92× faster |
| unique: return counts | 512 elements | 7,245.0 | 3,770.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 195.5 | 101.5 | 1.93× faster |
| exp | 3 elements | 240.0 | 124.5 | 1.93× faster |
| log | 3 elements | 236.5 | 122.5 | 1.93× faster |
| subtract | 1,024 elements | 446.2 | 231.1 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| sqrt out | 8 elements | 290.0 | 150.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| arctan2 | 3 elements | 270.7 | 140.0 | 1.93× faster |
| integer operator.negative | 1,024 elements, int64 | 381.0 | 197.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 6,100.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 155.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,600.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,226.1 | 629.9 | 1.95× faster |
| log1p | 1,024 elements | 4,956.5 | 2,546.0 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| expm1 | 3 elements | 246.5 | 126.5 | 1.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,200.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| signbit | 3 elements | 250.5 | 128.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,950.0 | 6,100.0 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,250.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 119.0 | 1.96× faster |
| integer maximum | 1,024 elements, int64 | 457.2 | 232.9 | 1.96× faster |
| logical xor | 3 elements | 245.8 | 125.2 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 5,500.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 5,800.0 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| log2 | 3 elements | 243.0 | 123.5 | 1.97× faster |
| operator.divmod | 3 elements | 568.2 | 287.9 | 1.97× faster |
| Output reuse: expm1 | 8 × 3, float64 | 375.0 | 190.0 | 1.97× faster |
| Output reuse: arcsin | 8 × 3, float64 | 375.0 | 190.0 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 395.0 | 1.97× faster |
| integer floor divide | 3 elements, int64 | 245.5 | 123.9 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| negative | 1,024 elements | 367.5 | 185.4 | 1.98× faster |
| Output reuse: greater | 512 × 3, float64 | 615.0 | 310.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,250.0 | 1.98× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 635.0 | 320.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,325.0 | 3,680.0 | 1.99× faster |
| integer negative | 1,024 elements, int64 | 366.4 | 183.8 | 1.99× faster |
| integer divmod | 3 elements, int64 | 541.0 | 271.1 | 2.00× faster |
| integer operator.add | 3 elements, int64 | 264.4 | 132.3 | 2.00× faster |
| abs | 1,024 elements | 370.0 | 185.1 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 430.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: equal | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Array method: astype | 3 elements | 226.3 | 112.9 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,205.0 | 1,100.0 | 2.00× faster |
| logical or | 3 elements | 249.2 | 124.3 | 2.00× faster |
| expm1 | 1,024 elements | 4,180.0 | 2,082.5 | 2.01× faster |
| column stack | 1,024 elements | 1,669.5 | 831.5 | 2.01× faster |
| isfinite | 3 elements | 256.0 | 127.5 | 2.01× faster |
| integer operator.add | 1,024 elements, int64 | 501.2 | 248.8 | 2.01× faster |
| empty like | 1,024 elements | 233.0 | 115.5 | 2.02× faster |
| integer operator.multiply | 3 elements, int64 | 264.4 | 130.8 | 2.02× faster |
| fmin.different | 3 elements | 250.0 | 123.5 | 2.02× faster |
| Output reuse: clip | 512 × 3, float64 | 1,925.0 | 950.0 | 2.03× faster |
| isnan | 3 elements | 254.5 | 125.5 | 2.03× faster |
| where(condition): 1d | 512 elements | 1,220.0 | 600.0 | 2.03× faster |
| Array method: max | 1,024 elements | 459.3 | 225.1 | 2.04× faster |
| isinf | 3 elements | 259.5 | 127.0 | 2.04× faster |
| copy | 3 elements | 308.0 | 150.5 | 2.05× faster |
| right shift | 3 elements | 252.8 | 123.4 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| integer operator.subtract | 3 elements, int64 | 264.3 | 128.2 | 2.06× faster |
| Array method: min | 1,024 elements | 455.0 | 220.6 | 2.06× faster |
| sign | 1,024 elements | 703.8 | 341.1 | 2.06× faster |
| integer pow | 3 elements, int64 | 239.4 | 116.0 | 2.06× faster |
| integer power | 3 elements, int64 | 239.2 | 115.9 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 460.0 | 2.07× faster |
| floor | 1,024 elements | 391.8 | 189.3 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 585.0 | 2.09× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 350.0 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,670.0 | 5,100.1 | 2.09× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,780.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| absolute | 1,024 elements | 401.9 | 190.8 | 2.11× faster |
| hypot | 3 elements | 245.4 | 116.4 | 2.11× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,450.0 | 2.11× faster |
| bitwise xor | 3 elements | 240.0 | 113.7 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,400.0 | 2.12× faster |
| isscalar | 1,024 elements | 557.0 | 262.5 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| tan | 3 elements | 221.5 | 104.2 | 2.13× faster |
| left shift | 3 elements | 244.5 | 115.0 | 2.13× faster |
| size | 3 elements | 197.0 | 92.5 | 2.13× faster |
| interp.periodic | 1,024 elements | 26,550.6 | 12,459.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 270.1 | 126.6 | 2.13× faster |
| size | 1,024 elements | 198.5 | 93.0 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 4,059.7 | 1,901.9 | 2.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,200.0 | 2.14× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Array method: astype | 1,024 elements | 462.6 | 215.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,350.0 | 2.15× faster |
| left shift | 1,024 elements | 523.1 | 242.9 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| equal | 3 elements | 247.4 | 114.8 | 2.16× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| cos | 3 elements | 217.8 | 100.8 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| isscalar | 3 elements | 560.0 | 257.5 | 2.17× faster |
| integer mod | 3 elements, int64 | 240.1 | 110.4 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 305.0 | 140.0 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 276.3 | 126.7 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,520.0 | 2.19× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 265.0 | 2.19× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 265.0 | 2.19× faster |
| arccos | 3 elements | 218.7 | 99.9 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 360.0 | 2.19× faster |
| bitwise and | 3 elements | 264.5 | 120.5 | 2.20× faster |
| integer minimum | 3 elements, int64 | 240.6 | 109.6 | 2.20× faster |
| where(condition): 2d | 8 × 2 | 505.0 | 230.0 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,750.0 | 9,900.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| copysign | 1,024 elements | 742.5 | 337.5 | 2.20× faster |
| integer remainder | 3 elements, int64 | 252.4 | 114.6 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| operator.left shift | 1,024 elements | 534.1 | 241.5 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 470.0 | 2.21× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| right shift | 1,024 elements | 555.8 | 251.0 | 2.21× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,485.0 | 670.0 | 2.22× faster |
| sin | 3 elements | 221.0 | 99.7 | 2.22× faster |
| ceil | 1,024 elements | 388.4 | 174.9 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| logical and | 3 elements | 257.0 | 115.5 | 2.23× faster |
| integer less | 3 elements, int64 | 240.6 | 107.9 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| result type | 3 elements | 165.5 | 74.0 | 2.24× faster |
| integer equal | 3 elements, int64 | 243.9 | 108.9 | 2.24× faster |
| minimum | 3 elements | 244.4 | 109.1 | 2.24× faster |
| sqrt | 3 elements | 213.1 | 95.1 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 244.3 | 109.0 | 2.24× faster |
| integer maximum | 3 elements, int64 | 249.6 | 111.2 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 4,900.0 | 2.24× faster |
| bitwise not | 3 elements | 212.2 | 94.5 | 2.25× faster |
| maximum | 3 elements | 244.0 | 108.5 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 5,600.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 5,600.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 260.6 | 115.6 | 2.25× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,580.0 | 700.0 | 2.26× faster |
| bitwise invert | 3 elements | 224.6 | 99.5 | 2.26× faster |
| bitwise or | 3 elements | 256.0 | 113.4 | 2.26× faster |
| operator.left shift | 3 elements | 274.2 | 121.4 | 2.26× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 420.0 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| operator.floordiv | 3 elements | 264.4 | 116.8 | 2.26× faster |
| atleast 1d | 1,024 elements | 206.0 | 91.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,500.0 | 2.27× faster |
| copysign | 3 elements | 272.0 | 120.0 | 2.27× faster |
| invert | 3 elements | 213.6 | 94.2 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| integer less equal | 3 elements, int64 | 244.0 | 107.5 | 2.27× faster |
| integer positive | 3 elements, int64 | 214.0 | 94.2 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| operator.right shift | 1,024 elements | 582.4 | 256.0 | 2.27× faster |
| not equal | 3 elements | 246.8 | 108.2 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,200.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,650.0 | 5,100.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| integer negative | 3 elements, int64 | 217.2 | 95.0 | 2.29× faster |
| integer not equal | 3 elements, int64 | 243.4 | 106.4 | 2.29× faster |
| column stack | 3 elements | 1,131.0 | 494.0 | 2.29× faster |
| operator.right shift | 3 elements | 283.8 | 123.9 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,100.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 560.0 | 2.30× faster |
| logical not | 3 elements | 230.9 | 100.2 | 2.30× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 1,270.0 | 2.31× faster |
| atleast 1d | 3 elements | 206.5 | 89.5 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| greater | 3 elements | 251.4 | 108.8 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| positive | 3 elements | 219.2 | 94.5 | 2.32× faster |
| greater equal | 3 elements | 252.5 | 108.7 | 2.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 460.0 | 2.33× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,330.0 | 1,000.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,700.0 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,025.1 | 4,710.0 | 2.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| reshape | 1,024 elements | 502.5 | 214.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,600.0 | 2.35× faster |
| integer abs | 3 elements, int64 | 217.9 | 92.7 | 2.35× faster |
| atleast 2d | 3 elements | 381.0 | 162.0 | 2.35× faster |
| atleast 2d | 1,024 elements | 381.0 | 162.0 | 2.35× faster |
| integer operator.positive | 1,024 elements, int64 | 454.3 | 193.0 | 2.35× faster |
| integer absolute | 3 elements, int64 | 218.0 | 92.6 | 2.35× faster |
| less | 3 elements | 266.5 | 113.2 | 2.35× faster |
| operator.xor | 3 elements | 278.9 | 118.0 | 2.36× faster |
| arccos | 1,024 elements | 4,284.5 | 1,810.7 | 2.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| sign | 3 elements | 231.0 | 97.4 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 445.9 | 188.0 | 2.37× faster |
| integer greater | 3 elements, int64 | 253.5 | 106.8 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.6 | 112.9 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.1 | 2,700.0 | 2.38× faster |
| round.decimals | 3 elements | 1,554.5 | 652.5 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| unravel index | 3 elements | 511.5 | 214.5 | 2.38× faster |
| power | 1,024 elements | 6,830.2 | 2,862.5 | 2.39× faster |
| integer operator.less equal | 3 elements, int64 | 264.4 | 110.7 | 2.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| less equal | 3 elements | 259.5 | 108.5 | 2.39× faster |
| integer operator.remainder | 3 elements, int64 | 259.6 | 108.5 | 2.39× faster |
| integer operator.greater equal | 3 elements, int64 | 264.2 | 110.3 | 2.40× faster |
| absolute | 3 elements | 228.3 | 95.3 | 2.40× faster |
| pow | 1,024 elements | 6,899.0 | 2,875.9 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.less | 3 elements, int64 | 264.0 | 110.0 | 2.40× faster |
| divmod | 1,024 elements | 5,184.4 | 2,157.3 | 2.40× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.1 | 112.2 | 2.41× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,470.0 | 2.41× faster |
| operator.floordiv | 1,024 elements | 1,220.0 | 505.8 | 2.41× faster |
| array equiv | 1,024 elements | 1,305.5 | 541.0 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,200.0 | 2.42× faster |
| integer abs | 1,024 elements, int64 | 445.1 | 184.0 | 2.42× faster |
| vstack | 1,024 elements | 1,743.0 | 720.5 | 2.42× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| integer operator.not equal | 3 elements, int64 | 269.2 | 110.8 | 2.43× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 8,200.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,150.0 | 1,700.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,100.0 | 2.45× faster |
| integer absolute | 1,024 elements, int64 | 448.5 | 183.4 | 2.45× faster |
| integer operator.equal | 3 elements, int64 | 269.1 | 110.0 | 2.45× faster |
| negative | 3 elements | 218.0 | 89.1 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,700.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 455.0 | 185.8 | 2.45× faster |
| bitwise not | 1,024 elements | 435.7 | 177.7 | 2.45× faster |
| vstack | 3 elements | 1,253.0 | 511.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| hypot | 1,024 elements | 4,458.2 | 1,813.9 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,200.0 | 2.46× faster |
| round.decimals | 1,024 elements | 2,140.5 | 869.5 | 2.46× faster |
| result type | 1,024 elements | 173.5 | 70.4 | 2.46× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| nonzero | 3 elements | 415.5 | 168.0 | 2.47× faster |
| integer operator.invert | 1,024 elements, int64 | 451.0 | 182.3 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| transpose | 1 × 3 | 307.0 | 124.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,200.0 | 2.48× faster |
| bitwise invert | 1,024 elements | 442.0 | 178.1 | 2.48× faster |
| transpose | 16 × 64 | 306.5 | 123.5 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 4,650.0 | 2.48× faster |
| invert | 1,024 elements | 464.0 | 186.8 | 2.48× faster |
| operator.divmod | 1,024 elements | 1,920.9 | 773.3 | 2.48× faster |
| integer operator.greater | 3 elements, int64 | 278.6 | 112.1 | 2.49× faster |
| Output reuse: subtract | 8 × 3, float64 | 435.0 | 175.0 | 2.49× faster |
| frombuffer | 3 elements | 217.5 | 87.5 | 2.49× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 185.0 | 2.49× faster |
| integer operator.invert | 3 elements, int64 | 230.7 | 92.7 | 2.49× faster |
| pow | 3 elements | 256.6 | 103.0 | 2.49× faster |
| power | 3 elements | 258.6 | 103.6 | 2.50× faster |
| diag | 32 elements | 955.5 | 382.5 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| unravel index | 1,024 elements | 1,814.0 | 724.0 | 2.51× faster |
| bool | scalar 1,024 | 194.5 | 77.5 | 2.51× faster |
| frombuffer | 1,024 elements | 221.0 | 88.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,030.0 | 410.0 | 2.51× faster |
| log2 | 1,024 elements | 3,595.5 | 1,431.0 | 2.51× faster |
| around.decimals | 1,024 elements | 2,137.0 | 848.5 | 2.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D vector absolute value | pre-existing rows | 227.2 | 90.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| floor | 3 elements | 229.4 | 90.7 | 2.53× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| arange | 3 elements | 273.2 | 108.0 | 2.53× faster |
| integer divmod | 1,024 elements, int64 | 1,900.6 | 751.1 | 2.53× faster |
| 3D vector absolute value | pre-existing rows | 227.8 | 89.8 | 2.54× faster |
| outer | 1,024 elements | 6,684.0 | 2,634.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,200.0 | 2.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,550.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| integer floor divide | 1,024 elements, int64 | 1,245.9 | 488.8 | 2.55× faster |
| eye | 2 × 2 | 745.5 | 292.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| log | 1,024 elements | 3,651.0 | 1,428.0 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,300.0 | 2.56× faster |
| shape | 3 elements | 180.5 | 70.5 | 2.56× faster |
| Arguments: index range | 512 × 3, float64 | 17,110.0 | 6,660.0 | 2.57× faster |
| Array method: prod | 3 elements | 471.5 | 183.5 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: unique equal nan | 512 elements | 6,950.0 | 2,700.0 | 2.57× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| shape | 1,024 elements | 182.0 | 70.5 | 2.58× faster |
| bool | scalar 3 | 197.5 | 76.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| integer operator.positive | 3 elements, int64 | 244.7 | 94.6 | 2.59× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| add | 3 elements | 243.6 | 93.9 | 2.59× faster |
| abs | 3 elements | 234.8 | 90.5 | 2.59× faster |
| around.decimals | 3 elements | 1,650.5 | 636.0 | 2.60× faster |
| diag | 3 elements | 750.0 | 289.0 | 2.60× faster |
| Array method: max | 3 elements | 373.9 | 143.9 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,030.0 | 2.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,800.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| full | 1,024 elements | 734.5 | 281.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,020.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,365.0 | 1,665.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,230.0 | 2.62× faster |
| array equal | 1,024 elements | 1,140.0 | 434.5 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,450.0 | 3,600.0 | 2.62× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,105.0 | 420.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| ceil | 3 elements | 227.7 | 86.3 | 2.64× faster |
| integer operator.negative | 3 elements, int64 | 245.0 | 92.8 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| cos | 1,024 elements | 4,229.8 | 1,598.3 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,200.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| diagonal | 1 × 3 | 498.5 | 187.5 | 2.66× faster |
| diagonal | 32 × 32 | 503.5 | 189.0 | 2.66× faster |
| integer operator.absolute | 3 elements, int64 | 236.7 | 88.8 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,655.0 | 619.9 | 2.67× faster |
| Array method: min | 3 elements | 370.6 | 138.5 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,550.0 | 1,700.0 | 2.68× faster |
| reshape | 3 elements | 523.5 | 195.5 | 2.68× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,640.0 | 610.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 3D vector unary plus | pre-existing rows | 249.6 | 92.6 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 2D vector unary plus | pre-existing rows | 255.2 | 93.7 | 2.72× faster |
| Array method: any | 3 elements | 724.5 | 266.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 440.0 | 2.73× faster |
| subtract | 3 elements | 245.6 | 90.0 | 2.73× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,540.0 | 930.0 | 2.73× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| multiply | 3 elements | 242.4 | 88.7 | 2.73× faster |
| full like | 1,024 elements | 846.0 | 309.5 | 2.73× faster |
| count nonzero | 3 elements | 226.0 | 82.5 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,150.0 | 4,800.0 | 2.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,110.0 | 770.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,550.0 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 4,300.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 296.5 | 108.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| eye | 32 × 32 | 1,010.5 | 367.0 | 2.75× faster |
| sin | 1,024 elements | 3,934.0 | 1,427.7 | 2.76× faster |
| array equiv | 3 elements | 1,077.5 | 390.5 | 2.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 790.0 | 2.76× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,250.0 | 1,900.0 | 2.76× faster |
| arctan2 | 1,024 elements | 8,777.4 | 3,172.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,350.0 | 4,100.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 155.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: sum | 512 × 3, float64 | 4,730.0 | 1,700.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| sinh | 1,024 elements | 6,697.0 | 2,406.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,200.0 | 2.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,550.0 | 4,500.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,925.0 | 690.0 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,850.0 | 4,200.0 | 2.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 800.0 | 2.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 980.0 | 2.83× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| ones | 1,024 elements | 789.5 | 279.0 | 2.83× faster |
| 2D vector negation | pre-existing rows | 248.2 | 87.7 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 690.0 | 2.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 760.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,100.0 | 4,600.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,100.0 | 4,600.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| nanmax | 1,024 elements, finite/NaN | 1,860.5 | 648.0 | 2.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 490.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,600.0 | 2.88× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 270.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 6,000.0 | 2.90× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 155.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| flip | 3 elements | 344.5 | 118.5 | 2.91× faster |
| Output reuse: right shift | 8 × 3, int64 | 495.0 | 170.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 574.0 | 196.5 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| flip | 1,024 elements | 342.5 | 117.0 | 2.93× faster |
| logical xor | 1,024 elements | 852.4 | 291.1 | 2.93× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 320.0 | 2.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| divmod | 3 elements | 547.2 | 186.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.5 | 900.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,700.0 | 4,300.0 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 4,300.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D vector addition | pre-existing rows | 263.0 | 88.6 | 2.97× faster |
| int64 | scalar 1,024 | 227.5 | 76.5 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,050.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,800.0 | 4,300.0 | 2.98× faster |
| int64 | scalar 3 | 228.5 | 76.5 | 2.99× faster |
| 3D vector addition | pre-existing rows | 265.3 | 88.8 | 2.99× faster |
| intp | scalar 1,024 | 229.0 | 76.5 | 2.99× faster |
| Arguments: std correction | 512 × 3, float64 | 14,765.0 | 4,930.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 850.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,300.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| Output reuse: std | 512 × 3, float64 | 14,630.0 | 4,865.0 | 3.01× faster |
| nanmin | 1,024 elements, finite/NaN | 1,950.0 | 646.0 | 3.02× faster |
| 3D vector negation | pre-existing rows | 263.9 | 87.4 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 5,000.0 | 3.02× faster |
| intp | scalar 3 | 226.5 | 75.0 | 3.02× faster |
| trace | 32 × 32 | 777.5 | 257.0 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,950.0 | 3.03× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 195.0 | 3.03× faster |
| isneginf | 1,024 elements | 1,150.0 | 379.0 | 3.03× faster |
| array equal | 3 elements | 891.5 | 293.5 | 3.04× faster |
| all | 1,024 elements | 1,427.2 | 469.8 | 3.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 383.9 | 126.2 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| normalize | 1,024 elements | 1,893.9 | 621.8 | 3.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 950.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 550.0 | 3.07× faster |
| Array method: sum | 1,024 elements | 546.2 | 177.4 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| squeeze | 1 × 3 | 234.5 | 76.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Arguments: interp period | 512 elements | 9,584.9 | 3,100.0 | 3.09× faster |
| integer power | 1,024 elements, int64 | 1,483.7 | 479.3 | 3.10× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.4 | 85.3 | 3.10× faster |
| trace | 1 × 3 | 768.0 | 247.5 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 720.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 5,200.0 | 3.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,339.6 | 429.7 | 3.12× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.6 | 84.7 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,250.0 | 5,200.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| fliplr | 1,024 elements | 275.5 | 88.0 | 3.13× faster |
| random.randint | 1,024 elements | 8,725.5 | 2,783.5 | 3.13× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,730.0 | 4,695.0 | 3.14× faster |
| integer mod | 1,024 elements, int64 | 1,621.5 | 516.8 | 3.14× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,780.0 | 4,700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 580.0 | 3.17× faster |
| integer operator.power | 1,024 elements, int64 | 1,502.6 | 473.5 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| matmul | 3 elements | 445.8 | 140.4 | 3.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| arange | 1,024 elements | 629.4 | 197.7 | 3.18× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 260.0 | 3.19× faster |
| 3D vector subtraction | pre-existing rows | 273.9 | 85.6 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 5,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,750.0 | 2,100.0 | 3.21× faster |
| stack | 1,024 elements | 1,822.9 | 566.8 | 3.22× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 370.0 | 3.22× faster |
| frombuffer.offset | 3 elements | 442.5 | 137.5 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 439.5 | 136.5 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 5,000.0 | 3.22× faster |
| flatnonzero | 3 elements | 757.0 | 235.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| positive | 1,024 elements | 637.3 | 197.1 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 600.0 | 3.25× faster |
| moveaxis | 16 × 64 | 1,989.5 | 611.5 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,700.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,662.5 | 5,422.5 | 3.26× faster |
| integer pow | 1,024 elements, int64 | 1,556.1 | 476.5 | 3.27× faster |
| 2D vector subtraction | pre-existing rows | 279.4 | 85.5 | 3.27× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| Array method: any | 1,024 elements | 861.0 | 262.5 | 3.28× faster |
| argmax | 1,024 elements | 1,058.0 | 322.5 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,500.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 400.0 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 2,125.0 | 3.33× faster |
| fliplr | 3 elements | 293.0 | 88.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 919.5 | 276.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 2,300.0 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,300.0 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,300.0 | 3.35× faster |
| broadcast arrays | 3 elements | 923.5 | 275.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,045.0 | 310.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,240.0 | 3.38× faster |
| Array method: prod | 1,024 elements | 1,661.0 | 491.0 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 472.9 | 139.6 | 3.39× faster |
| Array method: sum | 3 elements | 373.4 | 110.2 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| integer remainder | 1,024 elements, int64 | 1,625.0 | 479.2 | 3.39× faster |
| linspace: dtype=float64 | 512 samples | 3,465.0 | 1,020.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,250.0 | 660.0 | 3.41× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.7 | 149.8 | 3.41× faster |
| Output reuse: round | 512 × 3, float64 | 955.0 | 280.0 | 3.41× faster |
| random.rand | 3 elements | 442.0 | 129.5 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,636.1 | 478.6 | 3.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 4,500.0 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,250.0 | 3.42× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,230.0 | 650.0 | 3.43× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,110.0 | 615.0 | 3.43× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.0 | 2,020.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| diff | 3 elements | 1,366.0 | 396.5 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,870.0 | 1,700.0 | 3.45× faster |
| cumprod | 1,024 elements | 4,559.4 | 1,315.1 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,650.0 | 1,050.0 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| identity | 32 × 32 | 1,392.5 | 400.5 | 3.48× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.4 | 146.1 | 3.48× faster |
| nonzero | 1,024 elements | 2,271.0 | 650.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| diff | 1,024 elements | 1,673.5 | 477.0 | 3.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 590.0 | 3.51× faster |
| meshgrid | two 32-element vectors | 8,349.0 | 2,379.0 | 3.51× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 4,800.0 | 3.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,050.0 | 3.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 610.0 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| ix  | 1,024 elements | 1,652.4 | 465.9 | 3.55× faster |
| 3D vector addition | indexed row, tuple as left operand | 525.3 | 148.1 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 540.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| broadcast shapes | 3 elements | 899.0 | 252.0 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| mod | 1,024 elements | 4,889.6 | 1,356.7 | 3.60× faster |
| stack | 3 elements | 1,306.1 | 362.3 | 3.61× faster |
| remainder | 1,024 elements | 4,929.0 | 1,365.8 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 420.0 | 3.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,920.0 | 530.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 531.9 | 146.8 | 3.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.8 | 141.2 | 3.62× faster |
| moveaxis | 1 × 3 | 2,173.0 | 599.5 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 800.0 | 3.62× faster |
| ravel multi index | 3 elements | 611.0 | 168.5 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| ones like | 1,024 elements | 1,040.5 | 285.5 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.6 | 139.5 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.8 | 140.6 | 3.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 520.0 | 3.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 560.0 | 3.66× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,795.0 | 490.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| take | 3 elements | 665.5 | 181.5 | 3.67× faster |
| vecdot | 3 elements | 428.0 | 116.5 | 3.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 525.3 | 141.9 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 516.7 | 139.3 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,930.0 | 1,860.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| fromiter | 1,024 elements | 13,423.5 | 3,598.0 | 3.73× faster |
| ix  | 3 elements | 1,666.2 | 446.4 | 3.73× faster |
| Output reuse: argmax | 8 × 3, float64 | 785.0 | 210.0 | 3.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,490.0 | 3.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| identity | 2 × 2 | 1,120.5 | 298.0 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 560.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| broadcast shapes | 1,024 elements | 893.5 | 236.5 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 513.4 | 135.8 | 3.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 423.7 | 112.0 | 3.78× faster |
| flatnonzero | 1,024 elements | 2,706.5 | 715.0 | 3.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,650.0 | 700.0 | 3.79× faster |
| linalg.norm | 1,024 elements | 1,189.1 | 313.5 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector addition | indexed row, tuple as right operand | 531.1 | 139.6 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 527.3 | 138.6 | 3.80× faster |
| rollaxis | 1 × 3 | 500.5 | 131.5 | 3.81× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,030.0 | 270.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| linspace: dtype=bool | 512 samples | 3,780.0 | 990.0 | 3.82× faster |
| rollaxis | 16 × 64 | 500.5 | 131.0 | 3.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 450.0 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 556.9 | 145.5 | 3.83× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,110.0 | 290.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| linspace: retstep=True | 512 samples | 3,220.0 | 840.0 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 528.7 | 137.5 | 3.85× faster |
| where | 3 elements | 488.4 | 126.9 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| isposinf | 1,024 elements | 1,463.0 | 379.0 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 560.6 | 144.9 | 3.87× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,045.0 | 270.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 800.0 | 3.88× faster |
| where | 1,024 elements | 1,071.2 | 276.4 | 3.88× faster |
| linspace: dtype=int64 | 512 samples | 4,190.0 | 1,080.0 | 3.88× faster |
| 3D vector addition | existing row, tuple as left operand | 442.3 | 113.9 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,010.0 | 1,290.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,310.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,760.0 | 1,220.0 | 3.90× faster |
| log10 | 1,024 elements | 5,801.5 | 1,485.5 | 3.91× faster |
| integer operator.matmul | 3 elements, int64 | 464.8 | 119.0 | 3.91× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 2D vector subtraction | existing row, tuple as left operand | 424.5 | 108.6 | 3.91× faster |
| squared distance | 1,024 elements | 1,261.8 | 322.8 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.7 | 108.8 | 3.91× faster |
| radians | 1,024 elements | 1,188.6 | 303.7 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.3 | 106.2 | 3.92× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,535.0 | 390.0 | 3.94× faster |
| 2D vector addition | existing row, tuple as left operand | 426.6 | 108.0 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 424.7 | 107.5 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 230.0 | 3.96× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 230.0 | 3.96× faster |
| 2D vector addition | existing row, tuple as right operand | 425.7 | 107.1 | 3.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 550.0 | 138.3 | 3.98× faster |
| hstack | 1,024 elements | 1,352.6 | 339.7 | 3.98× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 419.7 | 105.2 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 420.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 430.1 | 107.3 | 4.01× faster |
| Arguments: var correction | 512 × 3, float64 | 14,255.0 | 3,550.0 | 4.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 530.0 | 4.02× faster |
| degrees | 1,024 elements | 1,178.7 | 292.4 | 4.03× faster |
| integer divide | 3 elements, int64 | 540.5 | 133.8 | 4.04× faster |
| Output reuse: var | 512 × 3, float64 | 14,160.0 | 3,505.0 | 4.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,850.0 | 1,200.0 | 4.04× faster |
| integer true divide | 3 elements, int64 | 537.5 | 132.9 | 4.04× faster |
| matmul | 1,024 elements | 883.5 | 218.1 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 770.0 | 190.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| bincount | 1,024 elements | 1,251.5 | 307.5 | 4.07× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,010.0 | 1,230.0 | 4.07× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,385.0 | 340.0 | 4.07× faster |
| Array method: all | 3 elements | 632.8 | 155.2 | 4.08× faster |
| broadcast to | 1,024 elements | 1,588.5 | 389.0 | 4.08× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 340.0 | 4.09× faster |
| expand dims | 3 elements | 1,177.0 | 287.5 | 4.09× faster |
| full like | 3 elements | 602.0 | 147.0 | 4.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 441.1 | 107.4 | 4.11× faster |
| expand dims | 1,024 elements | 1,183.0 | 288.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Array protocol: iter | 1,024 int64 elements | 22,001.0 | 5,333.4 | 4.13× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,035.0 | 1,220.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,100.0 | 4.13× faster |
| 3D vector addition | existing row, tuple as right operand | 447.9 | 108.3 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 441.3 | 106.6 | 4.14× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 420.0 | 4.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 870.0 | 210.0 | 4.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,350.0 | 325.0 | 4.15× faster |
| rad2deg | 1,024 elements | 1,182.8 | 284.7 | 4.15× faster |
| 3D vector subtraction | existing row, tuple as left operand | 451.0 | 108.3 | 4.16× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,500.0 | 3,000.0 | 4.17× faster |
| repeat | 1,024 elements | 1,905.5 | 457.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.8 | 105.1 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 455.7 | 108.6 | 4.20× faster |
| deg2rad | 1,024 elements | 1,237.3 | 294.1 | 4.21× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,400.0 | 570.0 | 4.21× faster |
| ptp | 1,024 elements | 1,566.5 | 372.0 | 4.21× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,685.0 | 400.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,465.0 | 2,000.0 | 4.23× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,355.0 | 3,390.0 | 4.23× faster |
| broadcast to | 3 elements | 1,653.0 | 390.0 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,205.0 | 3,320.0 | 4.28× faster |
| array split | 1,024 elements | 4,358.0 | 1,018.5 | 4.28× faster |
| full | 3 elements | 481.5 | 112.5 | 4.28× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,775.1 | 6,720.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| operator.matmul | 3 elements | 459.0 | 107.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,150.0 | 500.0 | 4.30× faster |
| meshgrid | two 3-element vectors | 7,650.5 | 1,773.0 | 4.32× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,010.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,755.0 | 4,999.3 | 4.35× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,905.0 | 7,040.0 | 4.39× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,650.0 | 600.0 | 4.42× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,945.0 | 440.0 | 4.42× faster |
| unique: return index | 512 elements | 8,630.0 | 1,950.0 | 4.43× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 820.0 | 4.43× faster |
| round | 1,024 elements | 836.8 | 189.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| integer operator.true divide | 3 elements, int64 | 561.5 | 125.8 | 4.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 850.0 | 4.47× faster |
| split | 1,024 elements | 4,907.5 | 1,093.5 | 4.49× faster |
| around | 1,024 elements | 952.0 | 212.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.0 | 280.0 | 4.50× faster |
| array split | 3 elements | 3,853.0 | 853.0 | 4.52× faster |
| interp | 3 elements | 542.5 | 120.0 | 4.52× faster |
| zeros like: dtype=bool | 8 elements | 860.0 | 190.0 | 4.53× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 950.0 | 4.54× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,975.0 | 875.0 | 4.54× faster |
| vecdot | 1,024 elements | 891.5 | 196.0 | 4.55× faster |
| interp.unordered | 3 elements | 552.5 | 121.0 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,430.0 | 530.0 | 4.58× faster |
| repeat | 3 elements | 643.0 | 140.0 | 4.59× faster |
| split | 3 elements | 4,366.5 | 949.5 | 4.60× faster |
| linspace: endpoint=False | 512 samples | 2,995.0 | 650.0 | 4.61× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 620.0 | 4.61× faster |
| 2D vector cross product | pre-existing rows | 332.2 | 71.9 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 160.0 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,370.0 | 5,700.0 | 4.63× faster |
| zeros like: dtype=int | 8 elements | 835.0 | 180.0 | 4.64× faster |
| Output reuse: stack | 512 × 3, float64 | 4,740.0 | 1,020.0 | 4.65× faster |
| clip | 1,024 elements | 1,651.1 | 354.9 | 4.65× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,815.0 | 390.0 | 4.65× faster |
| cumsum | 1,024 elements | 4,980.5 | 1,068.0 | 4.66× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 180.0 | 4.67× faster |
| zeros like: dtype=bool | 512 elements | 910.0 | 195.0 | 4.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,175.0 | 1,105.0 | 4.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 850.0 | 4.71× faster |
| argwhere | 1,024 elements | 3,469.2 | 735.9 | 4.71× faster |
| 3D vector dot product | pre-existing rows | 347.5 | 73.6 | 4.72× faster |
| interp | 1,024 elements | 3,277.0 | 694.0 | 4.72× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,165.0 | 880.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,100.0 | 4.76× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,915.0 | 5,645.1 | 4.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| operator.matmul | 1,024 elements | 932.5 | 195.0 | 4.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| 2D vector dot product | pre-existing rows | 349.4 | 72.7 | 4.81× faster |
| Output reuse: take | 512 × 3, float64 | 2,070.0 | 430.0 | 4.81× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,650.0 | 2,400.0 | 4.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,400.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Array method: mean | 1,024 elements | 1,558.5 | 318.5 | 4.89× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 960.0 | 4.90× faster |
| prod | 1,024 elements | 2,185.0 | 446.0 | 4.90× faster |
| dot | 3 elements | 355.8 | 72.6 | 4.90× faster |
| array | 1,024 elements | 18,614.0 | 3,776.1 | 4.93× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,690.0 | 950.0 | 4.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,950.0 | 800.0 | 4.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 1,050.0 | 210.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 220.0 | 5.00× faster |
| dot | 1,024 elements | 789.8 | 157.3 | 5.02× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,910.0 | 380.0 | 5.03× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,560.0 | 310.0 | 5.03× faster |
| inner | 1,024 elements | 891.0 | 176.5 | 5.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,700.0 | 930.0 | 5.05× faster |
| distance | 1,024 elements | 1,798.3 | 353.0 | 5.09× faster |
| inner | 3 elements | 465.5 | 91.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,850.0 | 1,900.0 | 5.18× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 470.0 | 5.19× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 450.0 | 5.22× faster |
| linalg.det | 32 × 32 | 6,557.4 | 1,252.7 | 5.23× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,600.0 | 2,400.0 | 5.25× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 440.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| std | 1,024 elements | 5,954.0 | 1,131.5 | 5.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| squared length | 1,024 elements | 862.8 | 162.8 | 5.30× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,700.0 | 5.31× faster |
| determinant | 32 × 32 | 6,248.5 | 1,175.3 | 5.32× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,410.0 | 640.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 750.0 | 5.33× faster |
| amin | 1,024 elements | 1,048.4 | 196.3 | 5.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,520.0 | 280.0 | 5.43× faster |
| Array protocol: contains | 1,024 int64 elements | 1,213.1 | 222.8 | 5.44× faster |
| 3D vector squared length | pre-existing rows | 379.1 | 69.5 | 5.45× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,825.0 | 1,250.0 | 5.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,660.0 | 660.0 | 5.55× faster |
| Array method: mean | 3 elements | 1,428.0 | 257.0 | 5.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 480.0 | 5.58× faster |
| 2D vector squared length | pre-existing rows | 384.2 | 68.8 | 5.58× faster |
| amax | 1,024 elements | 1,040.9 | 185.4 | 5.61× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| squared length | 3 elements | 419.0 | 72.9 | 5.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,840.0 | 320.0 | 5.75× faster |
| diagflat | 32 elements | 2,532.0 | 439.0 | 5.77× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 175.0 | 5.77× faster |
| Arguments: unique options | 512 elements | 16,470.0 | 2,850.0 | 5.78× faster |
| ravel multi index | 1,024 elements | 3,736.0 | 643.0 | 5.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,650.0 | 800.0 | 5.81× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,860.0 | 320.0 | 5.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 995.0 | 170.0 | 5.85× faster |
| isclose | 1,024 elements | 10,418.0 | 1,777.0 | 5.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 880.0 | 150.0 | 5.87× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,120.0 | 530.0 | 5.89× faster |
| argmin | 1,024 elements | 1,113.5 | 189.0 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,370.0 | 230.0 | 5.96× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,040.0 | 2,850.0 | 5.98× faster |
| hstack | 3 elements | 894.8 | 149.3 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 450.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 210.0 | 6.00× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.0 | 1,410.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,355.0 | 1,705.1 | 6.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,170.0 | 1,660.0 | 6.13× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,030.0 | 330.0 | 6.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,095.0 | 1,640.0 | 6.16× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 210.0 | 6.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,650.0 | 750.0 | 6.20× faster |
| argmin | 3 elements | 782.0 | 125.5 | 6.23× faster |
| ones | 3 elements | 543.3 | 87.0 | 6.24× faster |
| argmax | 3 elements | 777.0 | 124.0 | 6.27× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,800.0 | 6.28× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,450.0 | 2,450.0 | 6.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,845.0 | 450.0 | 6.32× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 220.0 | 6.36× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,885.0 | 450.0 | 6.41× faster |
| outer | 3 elements | 1,162.0 | 180.5 | 6.44× faster |
| around | 3 elements | 773.0 | 120.0 | 6.44× faster |
| random.uniform | 3 elements | 1,155.0 | 178.0 | 6.49× faster |
| zeros like | 1,024 elements | 916.8 | 140.6 | 6.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 420.0 | 6.52× faster |
| searchsorted | 3 elements | 687.5 | 104.5 | 6.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,780.0 | 270.0 | 6.59× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,335.0 | 1,110.0 | 6.61× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,355.0 | 205.0 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| ones like | 3 elements | 773.5 | 117.0 | 6.61× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,850.0 | 430.0 | 6.63× faster |
| sum | 1,024 elements | 1,144.9 | 172.6 | 6.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| diagflat | 3 elements | 2,325.0 | 349.5 | 6.65× faster |
| linspace | 1,024 elements | 3,141.9 | 467.1 | 6.73× faster |
| tile | 1,024 elements | 2,215.5 | 328.5 | 6.74× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,290.0 | 190.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,625.0 | 4,060.0 | 6.80× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,090.0 | 160.0 | 6.81× faster |
| argsort | 3 elements, non-monotonic | 886.5 | 130.0 | 6.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,050.0 | 6.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,195.1 | 3,955.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,690.0 | 4,000.0 | 6.92× faster |
| unique: return index | 8 elements | 2,840.0 | 410.0 | 6.93× faster |
| interp.unordered | 1,024 elements | 44,113.1 | 6,357.0 | 6.94× faster |
| isneginf | 3 elements | 892.5 | 128.0 | 6.97× faster |
| ptp | 3 elements | 1,367.5 | 196.0 | 6.98× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 150.0 | 7.00× faster |
| allclose | 1,024 elements | 11,575.0 | 1,646.0 | 7.03× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 1,800.0 | 7.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,680.0 | 3,630.0 | 7.07× faster |
| any | 3 elements | 1,195.0 | 168.5 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| round | 3 elements | 659.8 | 92.9 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 190.0 | 7.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,050.0 | 7.24× faster |
| linspace: dtype=float64 | 8 samples | 3,050.0 | 420.0 | 7.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: dtype=int64 | 8 samples | 3,440.0 | 470.0 | 7.32× faster |
| linspace: dtype=bool | 8 samples | 3,255.0 | 440.0 | 7.40× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,690.0 | 3,420.0 | 7.51× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 235.0 | 7.53× faster |
| prod | 3 elements | 953.5 | 125.5 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 365.0 | 7.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,415.0 | 3,415.0 | 7.73× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 230.0 | 7.74× faster |
| nansum | 1,024 elements, finite/NaN | 4,363.0 | 563.5 | 7.74× faster |
| cumsum | 3 elements | 1,041.0 | 134.0 | 7.77× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,480.0 | 3,390.0 | 7.81× faster |
| linspace: endpoint=False | 8 samples | 2,580.0 | 330.0 | 7.82× faster |
| zeros like | 3 elements | 680.9 | 86.6 | 7.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,470.1 | 3,450.0 | 7.96× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,750.0 | 1,600.0 | 7.97× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,315.0 | 415.0 | 7.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 850.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| indices | 2 × 2 | 1,814.5 | 226.5 | 8.01× faster |
| any | 1,024 elements | 1,364.0 | 168.5 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| squared distance | 3 elements | 608.6 | 72.9 | 8.35× faster |
| mean | 1,024 elements | 1,835.0 | 219.5 | 8.36× faster |
| cumprod | 3 elements | 951.6 | 113.4 | 8.39× faster |
| Arguments: interp period | 8 elements | 6,090.0 | 720.0 | 8.46× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,440.0 | 170.0 | 8.47× faster |
| isposinf | 3 elements | 1,078.0 | 127.0 | 8.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,060.0 | 1,640.0 | 8.57× faster |
| interp.periodic | 3 elements | 5,726.5 | 666.0 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| amax | 3 elements | 911.2 | 105.4 | 8.65× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 800.0 | 8.69× faster |
| 2D vector squared distance | pre-existing rows | 637.9 | 73.1 | 8.73× faster |
| amin | 3 elements | 909.3 | 104.1 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 3D vector squared distance | pre-existing rows | 641.8 | 72.3 | 8.88× faster |
| sum | 3 elements | 956.2 | 106.2 | 9.00× faster |
| cross | 1,024 × 3 | 17,171.0 | 1,896.5 | 9.05× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,460.0 | 270.0 | 9.11× faster |
| fabs | 1,024 elements | 2,240.0 | 244.0 | 9.18× faster |
| roll | 1,024 elements | 4,587.0 | 498.5 | 9.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 3D vector length (norm) | pre-existing rows | 745.1 | 80.1 | 9.30× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 200.0 | 9.35× faster |
| clip | 3 elements | 1,311.0 | 139.9 | 9.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 650.0 | 9.38× faster |
| 2D vector length (norm) | pre-existing rows | 753.5 | 80.2 | 9.40× faster |
| linalg.norm | 3 elements | 754.4 | 80.1 | 9.42× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,460.0 | 260.0 | 9.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,649.5 | 700.0 | 9.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 510.0 | 9.59× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,735.0 | 180.0 | 9.64× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,935.0 | 200.0 | 9.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 600.0 | 9.83× faster |
| Output reuse: mean | 8 × 3, float64 | 2,330.0 | 230.0 | 10.13× faster |
| 3D vector distance | pre-existing rows | 1,038.1 | 101.9 | 10.19× faster |
| all | 3 elements | 1,204.5 | 117.5 | 10.25× faster |
| tan | 1,024 elements | 4,395.1 | 422.4 | 10.41× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,300.0 | 700.0 | 10.43× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,499.5 | 1,869.5 | 10.43× faster |
| nansum | 3 elements, finite/NaN | 2,343.5 | 220.0 | 10.65× faster |
| mean | 3 elements | 1,661.5 | 155.5 | 10.68× faster |
| 2D vector distance | pre-existing rows | 1,092.6 | 101.7 | 10.74× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| distance | 3 elements | 1,113.5 | 102.1 | 10.91× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 650.0 | 10.92× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,110.0 | 190.0 | 11.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,870.0 | 795.0 | 11.16× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,060.0 | 270.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,893.5 | 1,632.5 | 11.57× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,880.0 | 1,090.0 | 11.82× faster |
| Output reuse: var | 8 × 3, float64 | 5,210.0 | 440.0 | 11.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,730.0 | 220.0 | 12.41× faster |
| linalg.det | 3 × 3 | 1,497.4 | 120.4 | 12.44× faster |
| Output reuse: std | 8 × 3, float64 | 5,480.0 | 440.0 | 12.45× faster |
| Output reuse: all | 512 × 3, float64 | 5,885.0 | 470.0 | 12.52× faster |
| determinant | 3 × 3 | 1,495.3 | 115.2 | 12.98× faster |
| normalize | 3 elements | 1,206.6 | 92.4 | 13.06× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,315.0 | 2,140.0 | 13.23× faster |
| 2D vector normalization | pre-existing rows | 1,174.3 | 88.6 | 13.25× faster |
| linspace | 3 elements | 2,555.0 | 192.5 | 13.27× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,700.0 | 2,080.0 | 13.32× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,005.0 | 2,090.0 | 13.40× faster |
| roll | 3 elements | 4,319.5 | 322.0 | 13.41× faster |
| random.randint | 3 elements | 3,090.5 | 229.0 | 13.50× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,810.0 | 2,100.0 | 13.72× faster |
| tile | 3 elements | 1,949.5 | 142.0 | 13.73× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,055.1 | 2,040.0 | 13.75× faster |
| 3D vector normalization | pre-existing rows | 1,227.8 | 89.0 | 13.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,200.1 | 2,040.0 | 13.82× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,285.1 | 2,140.0 | 14.15× faster |
| unique: return counts | 8 elements | 5,170.0 | 360.0 | 14.36× faster |
| argwhere | 3 elements | 1,550.2 | 106.8 | 14.51× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,030.1 | 2,110.0 | 14.71× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,305.1 | 560.0 | 14.83× faster |
| Array protocol: contains | 3 int64 elements | 1,008.7 | 68.0 | 14.83× faster |
| nanmax | 3 elements, finite/NaN | 1,724.5 | 116.0 | 14.87× faster |
| Arguments: unique equal nan | 8 elements | 5,290.0 | 350.0 | 15.11× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,735.0 | 570.0 | 15.32× faster |
| nanmin | 3 elements, finite/NaN | 1,749.5 | 114.0 | 15.35× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,660.0 | 360.0 | 15.72× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,020.0 | 510.0 | 15.73× faster |
| Arguments: var correction | 8 × 3, float64 | 5,610.0 | 350.0 | 16.03× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,685.0 | 1,580.0 | 16.26× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,875.0 | 1,570.0 | 16.48× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,965.0 | 360.0 | 16.57× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,845.0 | 350.0 | 16.70× faster |
| Arguments: unique options | 8 elements | 9,320.0 | 540.0 | 17.26× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,860.0 | 1,550.0 | 17.33× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,560.0 | 320.0 | 17.38× faster |
| Arguments: std correction | 8 × 3, float64 | 5,925.0 | 340.0 | 17.43× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,810.0 | 1,530.0 | 17.52× faster |
| unique | 1,024 elements | 8,344.4 | 440.6 | 18.94× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,220.0 | 800.0 | 20.27× faster |
| unique | 3 elements | 4,900.0 | 227.5 | 21.54× faster |
| std | 3 elements | 5,120.0 | 217.5 | 23.54× faster |
| unique: axis=0, return counts | 512 × 2 | 141,705.1 | 4,495.0 | 31.53× faster |
| isclose | 3 elements | 8,555.5 | 267.0 | 32.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,690.0 | 620.0 | 33.37× faster |
| unique: axis=0, return index | 8 × 2 | 16,095.0 | 470.0 | 34.24× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 165,085.1 | 4,800.0 | 34.39× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,720.0 | 680.0 | 34.88× faster |
| unique: axis=0, return counts | 8 × 2 | 18,195.0 | 520.0 | 34.99× faster |
| unique: axis=0, return index | 512 × 2 | 139,185.1 | 3,830.0 | 36.34× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,279.9 | 4,985.0 | 37.37× faster |
| allclose | 3 elements | 9,649.5 | 151.5 | 63.69× faster |
| cross | 3 elements | 11,123.0 | 96.8 | 114.91× faster |
| 3D vector cross product | pre-existing rows | 11,508.0 | 91.5 | 125.77× faster |
| Array protocol: repr | 3 int64 elements | 13,802.0 | 104.8 | 131.70× faster |
| coplanar | 4 points | 13,765.5 | 51.0 | 269.91× faster |
| coplanar | 1,024 points | 728,819.9 | 980.5 | 743.31× faster |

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
