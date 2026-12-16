# nvarray full benchmark (aarch64, linux)

**2026-12-16 05:32 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.10× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 67.0 | 72.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 69.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.6 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.7 | 1.00× slower |
| Array method: tolist | 3 elements | 128.7 | 128.1 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,766.5 | 82,047.0 | 1.03× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,467.0 | 15,657.0 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,441.0 | 68,184.0 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 226.0 | 204.9 | 1.10× faster |
| Array method: tobytes | 3 elements | 97.4 | 88.1 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,415.0 | 63,688.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 281.7 | 253.0 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,132.5 | 51,282.5 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,402.9 | 1,241.0 | 1.13× faster |
| Array method: reshape | 1,024 elements | 169.6 | 149.6 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,281.2 | 1,122.4 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.5 | 191.5 | 1.16× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 395.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.5 | 123.5 | 1.19× faster |
| zeros | 1,024 elements | 201.2 | 168.4 | 1.19× faster |
| Array method: transpose | 1,024 elements | 184.0 | 154.0 | 1.19× faster |
| Array method: transpose | 3 elements | 191.5 | 154.5 | 1.24× faster |
| empty | 1,024 elements | 141.7 | 113.8 | 1.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 1,005.0 | 1.27× faster |
| Array method: ravel | 3 elements | 119.0 | 92.5 | 1.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,040.0 | 10,130.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 120.4 | 92.3 | 1.30× faster |
| nvarray | 3 elements | 129.2 | 98.9 | 1.31× faster |
| Array method: reshape | 3 elements | 169.7 | 129.8 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 805.0 | 610.0 | 1.32× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| divide | 1,024 elements | 467.4 | 349.5 | 1.34× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,445.0 | 5,520.0 | 1.35× faster |
| nvarray | 1,024 elements | 212.3 | 157.4 | 1.35× faster |
| arcsin | 1,024 elements | 4,090.5 | 3,029.0 | 1.35× faster |
| true divide | 1,024 elements | 482.8 | 357.3 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,120.0 | 9,460.0 | 1.39× faster |
| empty | 3 elements | 124.3 | 89.5 | 1.39× faster |
| where(condition): 1d | 8 elements | 300.0 | 215.0 | 1.40× faster |
| random.seed | seed value | 1,328.0 | 951.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| count nonzero | 1,024 elements | 537.5 | 382.5 | 1.41× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 270.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,250.0 | 9,405.0 | 1.41× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 305.0 | 1.41× faster |
| isinf | 1,024 elements | 359.0 | 254.5 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| zeros | 3 elements | 129.6 | 91.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,600.0 | 1.42× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 630.0 | 1.43× faster |
| minimum | 1,024 elements | 450.7 | 315.4 | 1.43× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| arctan | 1,024 elements | 3,454.0 | 2,406.5 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,600.0 | 1.44× faster |
| square | 1,024 elements | 406.0 | 282.0 | 1.44× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.0 | 500.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| sqrt | 1,024 elements | 579.2 | 398.5 | 1.45× faster |
| flip | 3 elements | 348.5 | 239.5 | 1.46× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 240.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,766.1 | 1,878.5 | 1.47× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 950.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,470.0 | 1.48× faster |
| maximum | 1,024 elements | 474.5 | 317.7 | 1.49× faster |
| flip | 1,024 elements | 351.5 | 235.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| add | 1,024 elements | 461.9 | 307.6 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,320.0 | 1.50× faster |
| multiply | 1,024 elements | 465.7 | 308.0 | 1.51× faster |
| integer subtract | 1,024 elements, int64 | 463.1 | 305.6 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 400.8 | 263.1 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| isnan | 1,024 elements | 374.5 | 244.5 | 1.53× faster |
| random.rand | 1,024 elements | 3,735.0 | 2,436.0 | 1.53× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,240.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 398.8 | 259.9 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 402.0 | 261.3 | 1.54× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,175.0 | 4,660.0 | 1.54× faster |
| Array method: copy | 3 elements | 177.0 | 114.9 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,790.0 | 3,750.0 | 1.54× faster |
| remainder | 3 elements | 251.3 | 162.6 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,805.0 | 3,750.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,800.0 | 2,450.0 | 1.55× faster |
| equal | 1,024 elements | 404.8 | 260.9 | 1.55× faster |
| integer multiply | 1,024 elements, int64 | 608.5 | 391.9 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,205.0 | 3,990.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| less equal | 1,024 elements | 403.5 | 259.3 | 1.56× faster |
| float64 | scalar 3 | 124.0 | 79.5 | 1.56× faster |
| Array method: copy | 1,024 elements | 315.3 | 202.1 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| pow | 1,024 elements | 6,824.5 | 4,366.4 | 1.56× faster |
| greater equal | 1,024 elements | 405.7 | 259.1 | 1.57× faster |
| integer operator.less equal | 1,024 elements, int64 | 418.6 | 267.2 | 1.57× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| greater | 1,024 elements | 423.0 | 270.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| radians | 3 elements | 214.4 | 136.4 | 1.57× faster |
| integer less | 1,024 elements, int64 | 423.2 | 268.7 | 1.57× faster |
| iterable | 3 elements | 110.5 | 70.0 | 1.58× faster |
| integer operator.greater | 1,024 elements, int64 | 423.3 | 268.1 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 7,600.0 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 1,000.0 | 630.0 | 1.59× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 500.0 | 314.8 | 1.59× faster |
| array | 3 elements | 230.0 | 144.7 | 1.59× faster |
| less | 1,024 elements | 412.1 | 258.9 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| var | 1,024 elements | 5,603.0 | 3,504.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| deg2rad | 3 elements | 219.8 | 136.6 | 1.61× faster |
| Array method: astype | 1,024 elements | 475.5 | 295.3 | 1.61× faster |
| mod | 3 elements | 264.9 | 164.4 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 441.9 | 274.1 | 1.61× faster |
| power | 1,024 elements | 6,853.1 | 4,247.2 | 1.61× faster |
| take | 1,024 elements | 1,383.5 | 856.5 | 1.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 525.0 | 1.62× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,850.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| integer operator.subtract | 1,024 elements, int64 | 491.1 | 301.7 | 1.63× faster |
| integer greater equal | 1,024 elements, int64 | 424.4 | 260.2 | 1.63× faster |
| floor divide | 3 elements | 253.2 | 155.2 | 1.63× faster |
| Array method: flatten | 1,024 elements | 332.7 | 203.4 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| bincount | 3 elements | 257.0 | 157.0 | 1.64× faster |
| integer operator.multiply | 1,024 elements, int64 | 668.4 | 406.9 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,509.7 | 1,524.7 | 1.65× faster |
| Output reuse: multiply | 512 × 3, float64 | 675.0 | 410.0 | 1.65× faster |
| floor divide | 1,024 elements | 4,959.0 | 3,009.8 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,950.0 | 3,000.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Array method: flatten | 3 elements | 178.8 | 108.1 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| integer not equal | 1,024 elements, int64 | 433.8 | 261.9 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| var | 3 elements | 4,833.5 | 2,906.5 | 1.66× faster |
| fmin | 1,024 elements | 450.0 | 270.5 | 1.66× faster |
| fabs | 3 elements | 230.5 | 138.5 | 1.66× faster |
| fmax | 1,024 elements | 454.0 | 272.5 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| not equal | 1,024 elements | 439.3 | 262.9 | 1.67× faster |
| Array method: all | 1,024 elements | 822.6 | 491.9 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 447.9 | 267.2 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 233.4 | 138.7 | 1.68× faster |
| rad2deg | 3 elements | 215.3 | 127.9 | 1.68× faster |
| indices | 32 × 32 | 2,449.5 | 1,451.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| around.decimals | 1,024 elements | 2,123.5 | 1,251.0 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 445.0 | 262.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 7,050.0 | 1.70× faster |
| integer minimum | 1,024 elements, int64 | 424.2 | 249.1 | 1.70× faster |
| bitwise xor | 1,024 elements | 517.0 | 303.5 | 1.70× faster |
| isfinite | 1,024 elements | 353.5 | 207.5 | 1.70× faster |
| arcsinh | 1,024 elements | 6,957.0 | 4,082.0 | 1.70× faster |
| Output reuse: abs | 512 × 3, float64 | 495.0 | 290.0 | 1.71× faster |
| iterable | 1,024 elements | 120.5 | 70.5 | 1.71× faster |
| bitwise or | 1,024 elements | 510.8 | 298.8 | 1.71× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 6,155.0 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 539.5 | 315.2 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,528.1 | 2,643.3 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,600.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| bitwise and | 1,024 elements | 499.5 | 290.9 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,135.0 | 1.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 500.0 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| operator.xor | 1,024 elements | 534.3 | 308.8 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 5,200.0 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 335.0 | 1.73× faster |
| integer add | 1,024 elements, int64 | 481.4 | 277.7 | 1.73× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 720.0 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 106.5 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 1,790.0 | 1,030.0 | 1.74× faster |
| round.decimals | 1,024 elements | 2,183.5 | 1,254.5 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| integer maximum | 1,024 elements, int64 | 461.2 | 264.6 | 1.74× faster |
| trunc | 3 elements | 239.5 | 137.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| frombuffer.writable | 3 elements | 186.5 | 106.5 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 730.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.4 | 261.1 | 1.76× faster |
| integer add | 3 elements, int64 | 254.4 | 144.9 | 1.76× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 410.0 | 1.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,260.0 | 9,255.0 | 1.76× faster |
| logical and | 1,024 elements | 755.1 | 429.7 | 1.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,600.0 | 1.76× faster |
| fmin.different | 1,024 elements | 439.0 | 249.5 | 1.76× faster |
| signbit | 1,024 elements | 339.0 | 192.5 | 1.76× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 650.0 | 1.77× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,315.0 | 4,130.0 | 1.77× faster |
| empty like | 3 elements | 206.5 | 116.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| logical or | 1,024 elements | 750.3 | 422.8 | 1.77× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 450.0 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 185.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| subtract | 1,024 elements | 429.3 | 239.9 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| degrees | 3 elements | 219.5 | 121.8 | 1.80× faster |
| integer multiply | 3 elements, int64 | 242.8 | 134.5 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| ndim | 3 elements | 161.5 | 89.0 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| arctan2 | 3 elements | 256.3 | 140.2 | 1.83× faster |
| rint | 3 elements | 227.0 | 124.0 | 1.83× faster |
| trunc | 1,024 elements | 398.5 | 217.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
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
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| ndim | 1,024 elements | 159.5 | 87.0 | 1.83× faster |
| fmin | 3 elements | 275.0 | 150.0 | 1.83× faster |
| integer operator.add | 1,024 elements, int64 | 500.7 | 272.4 | 1.84× faster |
| log10 | 3 elements | 243.0 | 132.0 | 1.84× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,020.0 | 1.84× faster |
| Output reuse: abs | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| fmax | 3 elements | 266.5 | 144.5 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| sinh | 3 elements | 252.0 | 136.5 | 1.85× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| logical not | 1,024 elements | 670.4 | 362.5 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| rint | 1,024 elements | 391.0 | 211.0 | 1.85× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 820.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 480.0 | 1.85× faster |
| integer subtract | 3 elements, int64 | 249.5 | 134.5 | 1.86× faster |
| integer divmod | 3 elements, int64 | 545.5 | 293.9 | 1.86× faster |
| unique: return counts | 512 elements | 7,140.0 | 3,845.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| true divide | 3 elements | 238.9 | 128.3 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,120.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,150.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,150.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,150.0 | 1.87× faster |
| arcsinh | 3 elements | 253.5 | 135.5 | 1.87× faster |
| divide | 3 elements | 242.0 | 129.1 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,505.0 | 800.0 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| fromiter | 3 elements | 431.5 | 229.0 | 1.88× faster |
| integer floor divide | 3 elements, int64 | 243.0 | 128.9 | 1.89× faster |
| random.uniform | 1,024 elements | 4,687.0 | 2,484.0 | 1.89× faster |
| logical xor | 3 elements | 244.3 | 129.4 | 1.89× faster |
| log | 3 elements | 240.0 | 126.5 | 1.90× faster |
| integer operator.negative | 1,024 elements, int64 | 377.5 | 198.7 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Array method: max | 1,024 elements | 469.2 | 246.9 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,420.0 | 1.90× faster |
| Output reuse: positive | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| exp | 3 elements | 234.5 | 123.0 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| integer true divide | 1,024 elements, int64 | 1,226.2 | 641.9 | 1.91× faster |
| abs | 1,024 elements | 366.9 | 192.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 785.0 | 410.0 | 1.91× faster |
| signbit | 3 elements | 239.5 | 125.0 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| concatenate | 1,024 elements | 718.0 | 374.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 640.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 385.0 | 200.0 | 1.93× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 415.0 | 1.93× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 415.0 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| integer pow | 3 elements, int64 | 242.0 | 125.3 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| copy | 1,024 elements | 458.5 | 237.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| logical or | 3 elements | 249.2 | 128.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,650.0 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| arcsin | 3 elements | 243.5 | 125.5 | 1.94× faster |
| Array method: min | 1,024 elements | 459.5 | 236.6 | 1.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.0 | 2,700.0 | 1.94× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 580.0 | 1.95× faster |
| operator.divmod | 3 elements | 609.0 | 312.5 | 1.95× faster |
| integer negative | 1,024 elements, int64 | 390.6 | 200.3 | 1.95× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,700.0 | 1.96× faster |
| exp | 1,024 elements | 3,175.0 | 1,617.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,700.0 | 1.96× faster |
| integer power | 3 elements, int64 | 244.6 | 124.6 | 1.96× faster |
| hypot | 3 elements | 245.1 | 124.8 | 1.96× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,320.0 | 4,235.0 | 1.96× faster |
| integer operator.multiply | 3 elements, int64 | 272.3 | 138.6 | 1.96× faster |
| log1p | 3 elements | 244.0 | 124.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| left shift | 3 elements | 244.4 | 124.0 | 1.97× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,050.0 | 5,600.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 2,000.0 | 1.97× faster |
| integer less | 3 elements, int64 | 244.0 | 123.5 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 4,123.7 | 2,083.0 | 1.98× faster |
| right shift | 3 elements | 254.8 | 128.5 | 1.98× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,325.5 | 667.7 | 1.99× faster |
| column stack | 1,024 elements | 1,646.0 | 829.0 | 1.99× faster |
| absolute | 1,024 elements | 381.7 | 192.1 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 5,650.0 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,680.0 | 1.99× faster |
| integer operator.add | 3 elements, int64 | 267.0 | 134.0 | 1.99× faster |
| integer divide | 1,024 elements, int64 | 1,279.8 | 641.4 | 2.00× faster |
| Array method: astype | 3 elements | 232.4 | 116.4 | 2.00× faster |
| log1p | 1,024 elements | 5,013.5 | 2,507.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 5,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| square | 3 elements | 249.0 | 124.5 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 376.0 | 187.5 | 2.01× faster |
| isinf | 3 elements | 241.0 | 120.0 | 2.01× faster |
| Output reuse: fmax | 512 × 3, float64 | 865.0 | 430.0 | 2.01× faster |
| negative | 1,024 elements | 386.2 | 191.9 | 2.01× faster |
| bitwise xor | 3 elements | 259.6 | 128.7 | 2.02× faster |
| logical and | 3 elements | 245.8 | 121.8 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 5,350.0 | 2.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| log2 | 3 elements | 253.5 | 125.5 | 2.02× faster |
| sign | 1,024 elements | 733.3 | 362.8 | 2.02× faster |
| expm1 | 3 elements | 250.0 | 123.5 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.0 | 5,500.0 | 2.03× faster |
| isnan | 3 elements | 244.5 | 120.5 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,315.0 | 1,140.0 | 2.03× faster |
| isfinite | 3 elements | 244.0 | 120.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 5,500.0 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,300.0 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| integer less equal | 3 elements, int64 | 248.7 | 122.0 | 2.04× faster |
| sin | 3 elements | 220.4 | 108.1 | 2.04× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| arctan | 3 elements | 247.5 | 120.5 | 2.05× faster |
| integer remainder | 3 elements, int64 | 244.3 | 118.9 | 2.05× faster |
| tan | 3 elements | 219.5 | 106.8 | 2.06× faster |
| cos | 3 elements | 218.3 | 106.2 | 2.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 905.0 | 440.0 | 2.06× faster |
| ceil | 1,024 elements | 372.5 | 181.1 | 2.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,200.0 | 2.06× faster |
| floor | 1,024 elements | 372.6 | 180.8 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| right shift | 1,024 elements | 567.8 | 275.1 | 2.06× faster |
| integer operator.subtract | 3 elements, int64 | 280.9 | 136.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,055.0 | 510.0 | 2.07× faster |
| bitwise not | 3 elements | 212.8 | 102.8 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 140.0 | 2.07× faster |
| copy | 3 elements | 302.5 | 146.0 | 2.07× faster |
| tan | 1,024 elements | 4,360.6 | 2,098.5 | 2.08× faster |
| logical not | 3 elements | 224.9 | 108.2 | 2.08× faster |
| expm1 | 1,024 elements | 3,880.0 | 1,866.0 | 2.08× faster |
| bitwise or | 3 elements | 250.1 | 120.1 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| integer mod | 3 elements, int64 | 243.5 | 116.8 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| integer not equal | 3 elements, int64 | 243.0 | 116.2 | 2.09× faster |
| fmin.different | 3 elements | 240.5 | 115.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,500.0 | 2.09× faster |
| greater | 3 elements | 250.5 | 119.7 | 2.09× faster |
| arccos | 3 elements | 226.4 | 107.9 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,900.0 | 1,380.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 285.0 | 2.11× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,150.0 | 545.0 | 2.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 450.0 | 2.11× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 950.0 | 450.0 | 2.11× faster |
| integer minimum | 3 elements, int64 | 242.2 | 114.7 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 245.0 | 115.8 | 2.12× faster |
| empty like | 1,024 elements | 232.0 | 109.5 | 2.12× faster |
| integer maximum | 3 elements, int64 | 241.2 | 113.7 | 2.12× faster |
| in-place floor divide | 3 elements | 850.0 | 400.0 | 2.12× faster |
| positive | 3 elements | 216.0 | 101.4 | 2.13× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| integer positive | 3 elements, int64 | 218.9 | 102.6 | 2.13× faster |
| concatenate | 3 elements | 405.5 | 190.0 | 2.13× faster |
| Output reuse: power | 512 × 3, float64 | 10,255.0 | 4,800.0 | 2.14× faster |
| operator.floordiv | 3 elements | 275.9 | 129.1 | 2.14× faster |
| size | 1,024 elements | 194.5 | 91.0 | 2.14× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 145.0 | 2.14× faster |
| not equal | 3 elements | 248.4 | 116.1 | 2.14× faster |
| maximum | 3 elements | 247.4 | 115.5 | 2.14× faster |
| less | 3 elements | 258.5 | 120.6 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 263.5 | 122.9 | 2.14× faster |
| invert | 3 elements | 212.1 | 98.8 | 2.15× faster |
| bitwise and | 3 elements | 254.9 | 118.7 | 2.15× faster |
| less equal | 3 elements | 249.3 | 116.0 | 2.15× faster |
| operator.right shift | 1,024 elements | 597.2 | 277.7 | 2.15× faster |
| operator.right shift | 3 elements | 281.1 | 130.7 | 2.15× faster |
| isscalar | 1,024 elements | 540.0 | 251.0 | 2.15× faster |
| size | 3 elements | 197.0 | 91.5 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| sign | 3 elements | 221.1 | 102.4 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 274.7 | 127.2 | 2.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| Output reuse: not equal | 512 × 3, float64 | 670.0 | 310.0 | 2.16× faster |
| integer absolute | 1,024 elements, int64 | 446.6 | 206.2 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| bitwise invert | 3 elements | 214.0 | 98.6 | 2.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,690.0 | 2.17× faster |
| left shift | 1,024 elements | 518.2 | 238.4 | 2.17× faster |
| greater equal | 3 elements | 250.8 | 115.3 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| integer operator.remainder | 3 elements, int64 | 266.2 | 121.5 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,200.0 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| integer operator.less equal | 3 elements, int64 | 265.5 | 120.6 | 2.20× faster |
| operator.left shift | 3 elements | 293.5 | 133.2 | 2.20× faster |
| isscalar | 3 elements | 532.5 | 241.5 | 2.20× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,500.0 | 680.0 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,150.0 | 5,500.0 | 2.21× faster |
| integer operator.equal | 3 elements, int64 | 267.0 | 120.8 | 2.21× faster |
| integer equal | 3 elements, int64 | 256.8 | 116.1 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| sqrt | 3 elements | 212.9 | 96.1 | 2.22× faster |
| integer greater | 3 elements, int64 | 256.1 | 115.5 | 2.22× faster |
| operator.xor | 3 elements | 279.9 | 126.2 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 285.9 | 128.9 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 5,800.0 | 2.22× faster |
| operator.left shift | 1,024 elements | 558.4 | 250.9 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| interp.periodic | 1,024 elements | 25,876.5 | 11,591.5 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| 3D vector absolute value | pre-existing rows | 218.9 | 98.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 5,500.0 | 2.24× faster |
| 2D vector absolute value | pre-existing rows | 217.8 | 97.3 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 455.3 | 203.3 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| sin out | 512 elements | 2,240.0 | 1,000.0 | 2.24× faster |
| equal | 3 elements | 259.3 | 115.6 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 5,300.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 5,300.0 | 2.25× faster |
| 2D vector component-wise division | pre-existing rows | 279.8 | 124.6 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| minimum | 3 elements | 249.1 | 110.6 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 265.4 | 117.7 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,700.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,200.0 | 9,400.0 | 2.26× faster |
| integer negative | 3 elements, int64 | 227.7 | 100.7 | 2.26× faster |
| integer absolute | 3 elements, int64 | 219.4 | 97.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 219.9 | 97.1 | 2.26× faster |
| integer operator.positive | 3 elements, int64 | 238.9 | 105.4 | 2.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 750.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,050.0 | 5,300.0 | 2.27× faster |
| operator.floordiv | 1,024 elements | 1,206.8 | 529.5 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| operator.divmod | 1,024 elements | 1,912.6 | 836.2 | 2.29× faster |
| atleast 1d | 3 elements | 207.0 | 90.5 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,500.0 | 2.29× faster |
| integer abs | 1,024 elements, int64 | 452.1 | 197.3 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,100.0 | 2.29× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.0 | 680.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| copysign | 1,024 elements | 726.0 | 315.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 5,515.0 | 2,390.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 265.7 | 115.1 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| negative | 3 elements | 219.4 | 94.9 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,450.0 | 2.31× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| squeeze | 1 × 16 × 64 | 248.0 | 107.0 | 2.32× faster |
| result type | 1,024 elements | 165.7 | 71.3 | 2.32× faster |
| integer operator.greater equal | 3 elements, int64 | 267.3 | 115.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.0 | 5,000.0 | 2.33× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.2 | 121.9 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.5 | 1,200.0 | 2.33× faster |
| abs | 3 elements | 218.3 | 93.3 | 2.34× faster |
| copysign | 3 elements | 271.5 | 116.0 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,035.0 | 4,710.0 | 2.34× faster |
| absolute | 3 elements | 217.8 | 92.9 | 2.34× faster |
| atleast 1d | 1,024 elements | 213.5 | 91.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,000.0 | 2.35× faster |
| arange | 3 elements | 285.3 | 121.3 | 2.35× faster |
| integer operator.positive | 1,024 elements, int64 | 456.0 | 193.8 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| arccos | 1,024 elements | 4,336.1 | 1,821.7 | 2.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,191.1 | 500.3 | 2.38× faster |
| floor | 3 elements | 216.9 | 91.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,700.0 | 2.39× faster |
| bitwise invert | 1,024 elements | 441.0 | 184.7 | 2.39× faster |
| ceil | 3 elements | 218.2 | 91.2 | 2.39× faster |
| repeat | 1,024 elements | 1,894.0 | 790.5 | 2.40× faster |
| invert | 1,024 elements | 442.8 | 184.6 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| integer divmod | 1,024 elements, int64 | 1,986.3 | 825.4 | 2.41× faster |
| bitwise not | 1,024 elements | 466.5 | 193.5 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 452.8 | 187.6 | 2.41× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,350.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D vector unary plus | pre-existing rows | 241.9 | 99.9 | 2.42× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,775.0 | 3,210.0 | 2.42× faster |
| Output reuse: power | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 238.8 | 98.5 | 2.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 12,150.0 | 5,000.0 | 2.43× faster |
| integer operator.less | 3 elements, int64 | 289.8 | 119.2 | 2.43× faster |
| result type | 3 elements | 173.6 | 71.4 | 2.43× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,800.0 | 2.44× faster |
| pow | 3 elements | 260.0 | 106.7 | 2.44× faster |
| power | 3 elements | 260.1 | 106.7 | 2.44× faster |
| hypot | 1,024 elements | 4,326.9 | 1,772.3 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| vstack | 1,024 elements | 1,641.0 | 672.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,500.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,050.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,676.0 | 3,956.5 | 2.45× faster |
| Output reuse: add | 8 × 3, float64 | 465.0 | 190.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,600.0 | 3,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| atleast 2d | 1,024 elements | 382.0 | 155.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 249.4 | 101.2 | 2.46× faster |
| integer operator.absolute | 3 elements, int64 | 236.7 | 96.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 340.0 | 2.47× faster |
| atleast 2d | 3 elements | 404.0 | 163.5 | 2.47× faster |
| full | 1,024 elements | 710.5 | 287.5 | 2.47× faster |
| integer operator.invert | 3 elements, int64 | 244.1 | 98.6 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,150.0 | 2.48× faster |
| add | 3 elements | 241.7 | 97.2 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| Array method: min | 3 elements | 378.0 | 151.8 | 2.49× faster |
| cos | 1,024 elements | 4,226.4 | 1,695.2 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,050.0 | 2.49× faster |
| integer operator.invert | 1,024 elements, int64 | 475.6 | 190.4 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| nonzero | 3 elements | 442.5 | 177.0 | 2.50× faster |
| Array method: prod | 3 elements | 433.0 | 173.0 | 2.50× faster |
| bool | scalar 1,024 | 182.0 | 72.5 | 2.51× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 645.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| Array method: max | 3 elements | 376.4 | 149.5 | 2.52× faster |
| reshape | 1,024 elements | 509.0 | 202.0 | 2.52× faster |
| divmod | 1,024 elements | 5,496.7 | 2,181.4 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 210.0 | 2.52× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,225.0 | 485.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 455.0 | 180.0 | 2.53× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 450.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,200.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 4,200.0 | 2.55× faster |
| multiply | 3 elements | 246.6 | 96.7 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| bool | scalar 3 | 183.5 | 71.5 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,700.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 175.0 | 2.57× faster |
| log2 | 1,024 elements | 3,692.0 | 1,432.5 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,850.0 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 6,985.0 | 2,710.0 | 2.58× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,945.0 | 1,530.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,285.0 | 2,045.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,135.0 | 1,600.0 | 2.58× faster |
| around.decimals | 3 elements | 1,575.5 | 609.0 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,850.0 | 3,800.0 | 2.59× faster |
| 3D vector negation | pre-existing rows | 241.1 | 93.0 | 2.59× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,050.0 | 2.59× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,035.0 | 2.59× faster |
| log | 1,024 elements | 3,646.0 | 1,404.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 480.0 | 2.60× faster |
| divmod | 3 elements | 548.0 | 210.3 | 2.61× faster |
| unravel index | 3 elements | 512.5 | 196.5 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,730.0 | 1,425.0 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.0 | 830.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 690.0 | 2.64× faster |
| Output reuse: sum | 512 × 3, float64 | 4,760.0 | 1,800.0 | 2.64× faster |
| round.decimals | 3 elements | 1,584.5 | 599.0 | 2.65× faster |
| 3D vector addition | pre-existing rows | 265.1 | 100.2 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 770.0 | 290.0 | 2.66× faster |
| sinh | 1,024 elements | 6,517.0 | 2,449.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| shape | 3 elements | 183.0 | 68.5 | 2.67× faster |
| full like | 1,024 elements | 852.5 | 319.0 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 310.0 | 2.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 810.0 | 2.68× faster |
| array equiv | 1,024 elements | 1,299.0 | 484.5 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 690.0 | 2.68× faster |
| reshape | 3 elements | 520.5 | 194.0 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,375.0 | 885.0 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,960.0 | 730.0 | 2.68× faster |
| 2D vector addition | pre-existing rows | 265.2 | 98.7 | 2.69× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 650.0 | 2.69× faster |
| column stack | 3 elements | 1,166.0 | 433.0 | 2.69× faster |
| unravel index | 1,024 elements | 1,865.5 | 692.5 | 2.69× faster |
| transpose | 1 × 3 | 313.0 | 116.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D vector negation | pre-existing rows | 247.4 | 91.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 840.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,500.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,570.0 | 2.73× faster |
| array equal | 1,024 elements | 1,087.5 | 397.5 | 2.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 950.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,200.0 | 2.74× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,775.0 | 1,010.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| subtract | 3 elements | 257.7 | 93.5 | 2.76× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,160.0 | 420.0 | 2.76× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,160.0 | 420.0 | 2.76× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,120.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| diag | 3 elements | 812.0 | 293.0 | 2.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.0 | 105.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| sin | 1,024 elements | 3,969.1 | 1,431.1 | 2.77× faster |
| arctan2 | 1,024 elements | 8,822.3 | 3,177.1 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,700.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,250.0 | 4,400.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,550.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,450.5 | 4,100.0 | 2.79× faster |
| Output reuse: maximum | 8 × 3, float64 | 475.0 | 170.0 | 2.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,900.0 | 2.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 384.3 | 137.4 | 2.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 1,300.0 | 2.81× faster |
| logical xor | 1,024 elements | 886.7 | 315.4 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| ones | 1,024 elements | 813.5 | 288.5 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,965.0 | 6,360.0 | 2.82× faster |
| transpose | 16 × 64 | 311.0 | 110.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| stack | 1,024 elements | 1,781.6 | 628.5 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,950.0 | 4,200.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,000.0 | 2.85× faster |
| frombuffer | 3 elements | 221.0 | 77.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| normalize | 1,024 elements | 1,843.4 | 645.0 | 2.86× faster |
| frombuffer | 1,024 elements | 223.0 | 78.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,300.0 | 2.86× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 290.0 | 2.86× faster |
| outer | 1,024 elements | 6,505.5 | 2,271.0 | 2.86× faster |
| Array protocol: iter | 3 int64 elements | 448.7 | 156.5 | 2.87× faster |
| Output reuse: std | 512 × 3, float64 | 14,725.0 | 5,135.0 | 2.87× faster |
| Array method: any | 3 elements | 715.5 | 248.5 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 2,150.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,400.0 | 485.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| all | 1,024 elements | 1,315.5 | 451.9 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| eye | 32 × 32 | 1,049.0 | 359.5 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,300.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,797.5 | 614.5 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| vstack | 3 elements | 1,287.0 | 439.5 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,150.0 | 2.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 770.0 | 2.94× faster |
| integer operator.power | 1,024 elements, int64 | 1,520.4 | 516.9 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| nanmax | 1,024 elements, finite/NaN | 1,822.0 | 615.0 | 2.96× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 280.0 | 2.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 276.6 | 92.9 | 2.98× faster |
| Output reuse: positive | 512 × 3, float64 | 835.0 | 280.0 | 2.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 610.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,300.0 | 3.00× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 640.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| array equiv | 3 elements | 1,036.5 | 345.0 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,755.0 | 580.0 | 3.03× faster |
| int64 | scalar 1,024 | 212.5 | 70.0 | 3.04× faster |
| count nonzero | 3 elements | 249.5 | 82.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 950.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| integer power | 1,024 elements, int64 | 1,512.5 | 495.0 | 3.06× faster |
| Array method: sum | 1,024 elements | 521.9 | 170.5 | 3.06× faster |
| Array protocol: repr | 1,024 int64 elements | 17,620.0 | 5,746.2 | 3.07× faster |
| integer pow | 1,024 elements, int64 | 1,504.3 | 490.5 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,240.0 | 730.0 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,950.0 | 3.07× faster |
| diagonal | 1 × 3 | 545.5 | 177.5 | 3.07× faster |
| 3D vector subtraction | pre-existing rows | 280.3 | 91.1 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| intp | scalar 3 | 217.0 | 70.5 | 3.08× faster |
| intp | scalar 1,024 | 217.0 | 70.5 | 3.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.0 | 90.6 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| diagonal | 32 × 32 | 546.5 | 177.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 465.0 | 3.10× faster |
| int64 | scalar 3 | 218.5 | 70.5 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,350.0 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,350.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,500.0 | 5,300.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 5,000.0 | 3.12× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 505.3 | 161.9 | 3.12× faster |
| random.randint | 1,024 elements | 8,621.0 | 2,755.5 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| isneginf | 1,024 elements | 1,112.5 | 355.0 | 3.13× faster |
| positive | 1,024 elements | 606.2 | 193.4 | 3.13× faster |
| 2D vector subtraction | pre-existing rows | 281.8 | 89.7 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: interp period | 512 elements | 10,065.0 | 3,200.0 | 3.15× faster |
| Output reuse: round | 512 × 3, float64 | 945.0 | 300.0 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D vector addition | indexed row, tuple as left operand | 506.2 | 159.4 | 3.18× faster |
| sort | 3 elements, non-monotonic | 573.5 | 180.5 | 3.18× faster |
| eye | 2 × 2 | 786.0 | 247.0 | 3.18× faster |
| stack | 3 elements | 1,309.6 | 411.2 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| arange | 1,024 elements | 658.3 | 206.3 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 650.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 506.5 | 157.6 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,285.0 | 4,750.0 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,050.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,195.0 | 370.0 | 3.23× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,230.0 | 690.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.5 | 4,700.0 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 660.0 | 3.24× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,402.9 | 432.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| ix  | 1,024 elements | 1,667.0 | 512.1 | 3.26× faster |
| 3D vector addition | indexed row, tuple as left operand | 526.6 | 161.5 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,550.0 | 3.27× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 521.1 | 159.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,000.0 | 3.28× faster |
| Output reuse: mean | 512 × 3, float64 | 5,970.0 | 1,820.0 | 3.28× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,515.0 | 4,725.0 | 3.28× faster |
| ix  | 3 elements | 1,652.1 | 502.9 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.0 | 1,900.0 | 3.29× faster |
| trace | 32 × 32 | 815.0 | 247.5 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,090.0 | 2,150.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| Arguments: std correction | 512 × 3, float64 | 15,570.0 | 4,710.0 | 3.31× faster |
| matmul | 3 elements | 489.6 | 148.1 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,500.0 | 3.31× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 540.0 | 3.31× faster |
| integer remainder | 1,024 elements, int64 | 1,648.5 | 496.6 | 3.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 385.0 | 3.32× faster |
| array equal | 3 elements | 851.0 | 255.5 | 3.33× faster |
| squeeze | 1 × 3 | 231.5 | 69.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,200.0 | 3.33× faster |
| argmax | 1,024 elements | 1,119.0 | 335.5 | 3.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.0 | 610.0 | 3.34× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 2,270.0 | 3.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.0 | 540.0 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 950.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 320.0 | 3.38× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,654.1 | 489.3 | 3.38× faster |
| array split | 3 elements | 3,784.5 | 1,119.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,434.3 | 1,310.9 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 508.1 | 150.0 | 3.39× faster |
| Array method: sum | 3 elements | 360.5 | 106.4 | 3.39× faster |
| trace | 1 × 3 | 804.0 | 237.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D vector addition | indexed row, tuple as right operand | 519.4 | 152.6 | 3.40× faster |
| integer mod | 1,024 elements, int64 | 1,687.9 | 495.6 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 950.0 | 3.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 300.0 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,750.0 | 800.0 | 3.44× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,684.0 | 489.5 | 3.44× faster |
| log10 | 1,024 elements | 5,303.0 | 1,541.0 | 3.44× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.0 | 2,020.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 523.9 | 151.6 | 3.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| diag | 32 elements | 1,348.0 | 388.0 | 3.47× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 610.0 | 3.48× faster |
| remainder | 1,024 elements | 5,150.3 | 1,479.9 | 3.48× faster |
| 3D vector addition | indexed row, tuple as right operand | 525.4 | 150.9 | 3.48× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.1 | 152.1 | 3.49× faster |
| Array method: any | 1,024 elements | 861.0 | 247.0 | 3.49× faster |
| moveaxis | 16 × 64 | 2,029.0 | 582.0 | 3.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,350.0 | 2,100.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.7 | 150.3 | 3.51× faster |
| diff | 1,024 elements | 1,719.0 | 489.5 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 520.9 | 148.3 | 3.51× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 532.7 | 151.1 | 3.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 485.0 | 3.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 850.0 | 3.53× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,765.0 | 500.0 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| frombuffer.offset | 1,024 elements | 414.5 | 116.5 | 3.56× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 1,330.0 | 3.56× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,250.0 | 4,550.0 | 3.57× faster |
| fliplr | 1,024 elements | 291.5 | 81.5 | 3.58× faster |
| linspace: dtype=int64 | 512 samples | 3,940.0 | 1,100.0 | 3.58× faster |
| fliplr | 3 elements | 292.0 | 81.5 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 850.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| mod | 1,024 elements | 5,133.5 | 1,430.3 | 3.59× faster |
| flatnonzero | 3 elements | 1,380.0 | 384.0 | 3.59× faster |
| random.rand | 3 elements | 460.0 | 128.0 | 3.59× faster |
| hstack | 1,024 elements | 1,332.7 | 370.8 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| frombuffer.offset | 3 elements | 416.5 | 115.5 | 3.61× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,600.0 | 1,550.0 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,050.0 | 3.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 290.0 | 3.62× faster |
| ones like | 1,024 elements | 1,041.0 | 287.5 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| where | 3 elements | 487.6 | 133.2 | 3.66× faster |
| linspace: retstep=True | 512 samples | 3,040.0 | 830.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| fromiter | 1,024 elements | 13,435.5 | 3,663.0 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 553.2 | 150.5 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 534.7 | 145.3 | 3.68× faster |
| moveaxis | 1 × 3 | 2,040.5 | 552.5 | 3.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,015.0 | 2,440.0 | 3.69× faster |
| squared distance | 1,024 elements | 1,242.8 | 335.9 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| ravel multi index | 3 elements | 622.0 | 168.0 | 3.70× faster |
| meshgrid | two 32-element vectors | 8,309.5 | 2,244.0 | 3.70× faster |
| nonzero | 1,024 elements | 2,526.5 | 682.0 | 3.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,150.0 | 3.71× faster |
| identity | 32 × 32 | 1,399.0 | 376.0 | 3.72× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 215.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: argmax | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,230.0 | 595.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: var | 512 × 3, float64 | 14,265.0 | 3,795.0 | 3.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,000.0 | 1,330.0 | 3.76× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 554.6 | 147.4 | 3.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| linspace: dtype=bool | 512 samples | 3,590.0 | 950.0 | 3.78× faster |
| where | 1,024 elements | 1,067.4 | 282.2 | 3.78× faster |
| broadcast arrays | 1,024 elements | 942.0 | 249.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 950.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 426.4 | 112.2 | 3.80× faster |
| integer divide | 3 elements, int64 | 523.9 | 137.8 | 3.80× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 431.3 | 113.3 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 430.0 | 112.7 | 3.82× faster |
| flatnonzero | 1,024 elements | 2,837.0 | 743.5 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,375.0 | 360.0 | 3.82× faster |
| diff | 3 elements | 1,442.5 | 377.0 | 3.83× faster |
| vecdot | 3 elements | 413.5 | 108.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,385.0 | 360.0 | 3.85× faster |
| Arguments: searchsorted right | 512 elements | 810.0 | 210.0 | 3.86× faster |
| isposinf | 1,024 elements | 1,375.0 | 356.0 | 3.86× faster |
| radians | 1,024 elements | 1,182.2 | 306.0 | 3.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 750.0 | 3.87× faster |
| deg2rad | 1,024 elements | 1,182.2 | 305.6 | 3.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 421.3 | 108.9 | 3.87× faster |
| integer true divide | 3 elements, int64 | 533.5 | 137.7 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,705.0 | 440.0 | 3.88× faster |
| broadcast shapes | 1,024 elements | 883.5 | 228.0 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,385.0 | 1,905.0 | 3.88× faster |
| 3D vector addition | existing row, tuple as right operand | 452.7 | 116.5 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 450.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,290.0 | 1,350.0 | 3.92× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 380.0 | 3.92× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,300.0 | 1,350.0 | 3.93× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| 2D vector subtraction | existing row, tuple as right operand | 439.1 | 111.7 | 3.93× faster |
| 2D vector addition | existing row, tuple as right operand | 441.7 | 112.3 | 3.93× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,315.0 | 1,350.0 | 3.94× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,300.0 | 330.0 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| broadcast arrays | 3 elements | 972.5 | 246.0 | 3.95× faster |
| broadcast shapes | 3 elements | 896.5 | 226.5 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.6 | 112.8 | 3.96× faster |
| integer operator.matmul | 3 elements, int64 | 495.5 | 124.7 | 3.97× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,985.0 | 1,000.0 | 3.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 650.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,120.0 | 4.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 605.0 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 454.8 | 113.5 | 4.01× faster |
| 2D vector addition | existing row, tuple as left operand | 455.7 | 113.4 | 4.02× faster |
| rad2deg | 1,024 elements | 1,241.7 | 308.8 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.7 | 109.8 | 4.02× faster |
| degrees | 1,024 elements | 1,246.8 | 309.4 | 4.03× faster |
| linalg.norm | 1,024 elements | 1,258.8 | 312.0 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as right operand | 451.6 | 111.8 | 4.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 440.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,330.0 | 3,530.0 | 4.06× faster |
| rollaxis | 16 × 64 | 501.5 | 123.5 | 4.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| integer operator.true divide | 3 elements, int64 | 573.7 | 140.4 | 4.09× faster |
| rollaxis | 1 × 3 | 503.5 | 123.0 | 4.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 500.0 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 468.9 | 114.2 | 4.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 470.0 | 4.11× faster |
| isclose | 1,024 elements | 11,047.5 | 2,689.5 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 465.0 | 112.9 | 4.12× faster |
| full like | 3 elements | 599.0 | 144.5 | 4.15× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 410.0 | 4.15× faster |
| Array method: all | 3 elements | 629.6 | 151.8 | 4.15× faster |
| 3D vector addition | existing row, tuple as left operand | 474.4 | 113.9 | 4.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 720.0 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as left operand | 479.2 | 114.6 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,185.0 | 995.0 | 4.21× faster |
| take | 3 elements | 695.0 | 165.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 900.0 | 4.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,650.0 | 1,100.0 | 4.23× faster |
| matmul | 1,024 elements | 933.9 | 220.8 | 4.23× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,650.0 | 6,980.0 | 4.25× faster |
| round | 1,024 elements | 811.0 | 190.2 | 4.26× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 300.0 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,950.0 | 2,800.0 | 4.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,020.0 | 4.27× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,025.0 | 7,240.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: prod | 512 × 3, float64 | 4,405.0 | 1,020.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| unique: return index | 512 elements | 8,550.0 | 1,970.0 | 4.34× faster |
| Arguments: var correction | 512 × 3, float64 | 15,060.0 | 3,465.0 | 4.35× faster |
| identity | 2 × 2 | 1,155.0 | 265.5 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 850.0 | 4.35× faster |
| ptp | 1,024 elements | 1,585.5 | 364.0 | 4.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 530.0 | 4.36× faster |
| broadcast to | 3 elements | 1,624.5 | 372.0 | 4.37× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,989.0 | 5,034.1 | 4.37× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 190.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,175.0 | 3,460.0 | 4.39× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 180.0 | 4.39× faster |
| clip | 1,024 elements | 1,611.9 | 366.2 | 4.40× faster |
| Array protocol: iter | 1,024 int64 elements | 23,184.0 | 5,252.3 | 4.41× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 640.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| argwhere | 1,024 elements | 3,434.2 | 775.1 | 4.43× faster |
| expand dims | 3 elements | 1,183.0 | 267.0 | 4.43× faster |
| cumsum | 1,024 elements | 4,480.0 | 1,009.0 | 4.44× faster |
| around | 1,024 elements | 913.0 | 205.5 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,200.0 | 1,170.0 | 4.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 380.0 | 4.45× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,770.0 | 6,005.0 | 4.46× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,750.0 | 840.0 | 4.46× faster |
| broadcast to | 1,024 elements | 1,628.0 | 364.5 | 4.47× faster |
| operator.matmul | 3 elements | 457.0 | 101.5 | 4.50× faster |
| expand dims | 1,024 elements | 1,196.0 | 265.0 | 4.51× faster |
| vecdot | 1,024 elements | 841.0 | 184.5 | 4.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,505.0 | 330.0 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,345.0 | 5,980.0 | 4.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,890.0 | 1,490.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,200.0 | 2,400.0 | 4.67× faster |
| Output reuse: stack | 512 × 3, float64 | 5,000.0 | 1,070.0 | 4.67× faster |
| meshgrid | two 3-element vectors | 7,715.5 | 1,647.0 | 4.68× faster |
| operator.matmul | 1,024 elements | 910.0 | 194.0 | 4.69× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 490.0 | 4.69× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,455.0 | 520.0 | 4.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,350.0 | 2,400.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| full | 3 elements | 492.0 | 103.5 | 4.75× faster |
| interp.unordered | 3 elements | 560.5 | 117.5 | 4.77× faster |
| dot | 3 elements | 348.4 | 72.9 | 4.78× faster |
| 2D vector cross product | pre-existing rows | 356.3 | 74.5 | 4.78× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 980.0 | 4.80× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 200.0 | 4.80× faster |
| array | 1,024 elements | 18,483.0 | 3,846.4 | 4.81× faster |
| interp | 1,024 elements | 3,340.0 | 695.0 | 4.81× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 490.0 | 4.82× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,970.0 | 1,030.0 | 4.83× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,740.0 | 360.0 | 4.83× faster |
| repeat | 3 elements | 648.5 | 134.0 | 4.84× faster |
| interp | 3 elements | 565.0 | 116.5 | 4.85× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 200.0 | 4.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 390.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| Output reuse: take | 512 × 3, float64 | 2,130.0 | 430.0 | 4.95× faster |
| dot | 1,024 elements | 782.1 | 157.5 | 4.97× faster |
| distance | 1,024 elements | 1,799.9 | 362.3 | 4.97× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 350.0 | 4.97× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,435.0 | 690.0 | 4.98× faster |
| 3D vector dot product | pre-existing rows | 366.6 | 73.6 | 4.98× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,800.0 | 5.01× faster |
| Array method: mean | 1,024 elements | 1,559.5 | 310.5 | 5.02× faster |
| split | 3 elements | 4,350.5 | 865.5 | 5.03× faster |
| inner | 1,024 elements | 886.0 | 175.5 | 5.05× faster |
| amax | 1,024 elements | 1,036.9 | 205.0 | 5.06× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,035.0 | 400.0 | 5.09× faster |
| prod | 1,024 elements | 2,261.0 | 444.0 | 5.09× faster |
| split | 1,024 elements | 5,078.0 | 994.5 | 5.11× faster |
| 2D vector dot product | pre-existing rows | 375.2 | 73.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| inner | 3 elements | 469.0 | 91.0 | 5.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 580.0 | 5.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,850.0 | 550.0 | 5.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| amin | 1,024 elements | 1,089.2 | 208.9 | 5.21× faster |
| std | 1,024 elements | 6,051.5 | 1,156.5 | 5.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 500.0 | 5.30× faster |
| linalg.det | 32 × 32 | 6,311.9 | 1,187.8 | 5.31× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,950.0 | 930.0 | 5.32× faster |
| determinant | 32 × 32 | 6,420.7 | 1,202.8 | 5.34× faster |
| hstack | 3 elements | 892.4 | 166.2 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,725.0 | 505.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,305.0 | 240.0 | 5.44× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,585.0 | 290.0 | 5.47× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,280.0 | 1,320.0 | 5.52× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,855.0 | 3,050.0 | 5.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| squared length | 1,024 elements | 862.4 | 154.9 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 170.0 | 5.59× faster |
| 3D vector squared length | pre-existing rows | 393.2 | 70.2 | 5.60× faster |
| ones | 3 elements | 569.1 | 101.6 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,495.0 | 5.68× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| argmin | 1,024 elements | 1,119.0 | 195.0 | 5.74× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,735.0 | 475.0 | 5.76× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,825.0 | 490.0 | 5.77× faster |
| Array method: mean | 3 elements | 1,407.5 | 243.5 | 5.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,195.1 | 206.7 | 5.78× faster |
| Arguments: unique options | 512 elements | 16,720.0 | 2,885.0 | 5.80× faster |
| 2D vector squared length | pre-existing rows | 398.8 | 68.8 | 5.80× faster |
| squared length | 3 elements | 402.3 | 68.9 | 5.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,170.0 | 200.0 | 5.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,325.0 | 1,760.0 | 5.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| ravel multi index | 1,024 elements | 3,732.0 | 633.5 | 5.89× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.0 | 1,710.0 | 5.91× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,075.0 | 180.0 | 5.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,095.0 | 1,690.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: amax | 8 × 3, float64 | 1,440.0 | 240.0 | 6.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 220.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 450.0 | 6.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,975.0 | 4,280.0 | 6.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,915.0 | 480.0 | 6.07× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.0 | 320.0 | 6.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| around | 3 elements | 717.5 | 116.5 | 6.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,395.0 | 2,150.0 | 6.23× faster |
| bincount | 1,024 elements | 1,796.0 | 288.0 | 6.24× faster |
| zeros like | 1,024 elements | 1,005.2 | 159.7 | 6.29× faster |
| unique: return index | 8 elements | 2,845.0 | 450.0 | 6.32× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,800.0 | 6.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,780.0 | 280.0 | 6.36× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 140.0 | 6.43× faster |
| sum | 1,024 elements | 1,126.0 | 173.3 | 6.50× faster |
| argmax | 3 elements | 823.5 | 126.0 | 6.54× faster |
| linspace | 1,024 elements | 3,117.8 | 476.4 | 6.54× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,125.0 | 4,260.0 | 6.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,070.0 | 4,100.0 | 6.60× faster |
| isneginf | 3 elements | 823.5 | 124.5 | 6.61× faster |
| random.uniform | 3 elements | 1,086.5 | 164.0 | 6.62× faster |
| linspace: dtype=int64 | 8 samples | 3,255.0 | 490.0 | 6.64× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,800.0 | 6.67× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 190.0 | 6.68× faster |
| linspace: dtype=float64 | 8 samples | 2,875.0 | 430.0 | 6.69× faster |
| round | 3 elements | 658.7 | 97.1 | 6.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| array split | 1,024 elements | 6,629.0 | 973.5 | 6.81× faster |
| diagflat | 32 elements | 3,030.0 | 444.5 | 6.82× faster |
| searchsorted | 3 elements | 678.0 | 98.5 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| argsort | 3 elements, non-monotonic | 1,015.5 | 147.0 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| ones like | 3 elements | 792.0 | 113.5 | 6.98× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 255.0 | 6.98× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 440.0 | 7.00× faster |
| argmin | 3 elements | 876.0 | 125.0 | 7.01× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 1,700.0 | 7.09× faster |
| allclose | 1,024 elements | 12,654.5 | 1,784.5 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| linspace: retstep=True | 8 samples | 2,630.0 | 370.0 | 7.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,250.0 | 1,720.0 | 7.12× faster |
| interp.unordered | 1,024 elements | 42,327.5 | 5,938.0 | 7.13× faster |
| tile | 1,024 elements | 2,302.5 | 321.5 | 7.16× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 340.0 | 7.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| outer | 3 elements | 1,120.5 | 155.5 | 7.21× faster |
| Arguments: interp period | 8 elements | 5,835.0 | 800.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,800.0 | 4,080.0 | 7.30× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 145.0 | 7.31× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,410.0 | 190.0 | 7.42× faster |
| zeros like | 3 elements | 734.7 | 99.0 | 7.42× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,325.0 | 445.0 | 7.47× faster |
| cumsum | 3 elements | 1,042.0 | 137.5 | 7.58× faster |
| ptp | 3 elements | 1,386.5 | 182.5 | 7.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,445.0 | 190.0 | 7.61× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,550.0 | 7.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,790.0 | 230.0 | 7.78× faster |
| 2D vector squared distance | pre-existing rows | 601.9 | 77.3 | 7.79× faster |
| prod | 3 elements | 955.5 | 122.5 | 7.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,875.0 | 3,440.0 | 7.81× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,040.1 | 3,450.0 | 7.84× faster |
| any | 3 elements | 1,234.5 | 157.5 | 7.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,080.0 | 3,660.0 | 7.95× faster |
| diagflat | 3 elements | 2,700.0 | 339.0 | 7.96× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,295.0 | 3,410.0 | 8.00× faster |
| nansum | 1,024 elements, finite/NaN | 4,415.0 | 548.5 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 220.0 | 8.23× faster |
| amax | 3 elements | 911.4 | 110.6 | 8.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,560.0 | 1,160.0 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| amin | 3 elements | 947.1 | 114.8 | 8.25× faster |
| squared distance | 3 elements | 604.0 | 72.1 | 8.38× faster |
| cumprod | 3 elements | 986.1 | 117.6 | 8.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,895.0 | 220.0 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| sum | 3 elements | 951.6 | 109.8 | 8.67× faster |
| 3D vector squared distance | pre-existing rows | 641.4 | 74.0 | 8.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| any | 1,024 elements | 1,373.0 | 157.5 | 8.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| mean | 1,024 elements | 1,874.5 | 213.5 | 8.78× faster |
| indices | 2 × 2 | 1,819.5 | 202.5 | 8.99× faster |
| cross | 1,024 × 3 | 16,227.0 | 1,796.5 | 9.03× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 200.0 | 9.05× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 540.0 | 9.06× faster |
| clip | 3 elements | 1,312.7 | 144.9 | 9.06× faster |
| isposinf | 3 elements | 1,087.0 | 119.5 | 9.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| 3D vector length (norm) | pre-existing rows | 742.3 | 79.3 | 9.36× faster |
| linalg.norm | 3 elements | 747.1 | 78.4 | 9.53× faster |
| fabs | 1,024 elements | 2,162.5 | 224.0 | 9.65× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 170.0 | 9.71× faster |
| 2D vector length (norm) | pre-existing rows | 772.2 | 79.5 | 9.71× faster |
| Output reuse: mean | 8 × 3, float64 | 2,365.0 | 240.0 | 9.85× faster |
| distance | 3 elements | 1,024.3 | 103.4 | 9.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,460.0 | 850.0 | 9.95× faster |
| 2D vector distance | pre-existing rows | 1,085.9 | 109.1 | 9.95× faster |
| interp.periodic | 3 elements | 5,762.5 | 575.5 | 10.01× faster |
| roll | 1,024 elements | 4,574.5 | 451.5 | 10.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 3D vector distance | pre-existing rows | 1,082.1 | 104.3 | 10.37× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,250.0 | 600.0 | 10.42× faster |
| all | 3 elements | 1,190.4 | 113.0 | 10.53× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 290.0 | 10.62× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,852.5 | 1,863.0 | 10.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,550.0 | 600.0 | 10.92× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| mean | 3 elements | 1,665.5 | 148.0 | 11.25× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,939.0 | 1,669.5 | 11.34× faster |
| linalg.det | 3 × 3 | 1,516.0 | 131.9 | 11.49× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| determinant | 3 × 3 | 1,518.9 | 131.7 | 11.53× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 480.0 | 11.56× faster |
| nansum | 3 elements, finite/NaN | 2,383.0 | 206.0 | 11.57× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,000.0 | 600.0 | 11.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,930.0 | 500.0 | 11.86× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,765.0 | 230.0 | 12.02× faster |
| 3D vector normalization | pre-existing rows | 1,167.8 | 96.6 | 12.09× faster |
| 2D vector normalization | pre-existing rows | 1,169.7 | 96.3 | 12.15× faster |
| Output reuse: var | 8 × 3, float64 | 5,280.0 | 430.0 | 12.28× faster |
| normalize | 3 elements | 1,137.8 | 92.5 | 12.30× faster |
| linspace | 3 elements | 2,444.1 | 198.5 | 12.31× faster |
| unique: return counts | 8 elements | 5,060.0 | 410.0 | 12.34× faster |
| Arguments: unique equal nan | 8 elements | 4,995.0 | 390.0 | 12.81× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,315.0 | 2,110.0 | 12.95× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,230.0 | 2,170.0 | 13.01× faster |
| argwhere | 3 elements | 1,516.2 | 116.5 | 13.01× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,840.0 | 580.0 | 13.52× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,405.0 | 2,070.0 | 13.72× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,420.0 | 2,140.0 | 13.75× faster |
| random.randint | 3 elements | 2,722.5 | 198.0 | 13.75× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,050.0 | 2,100.0 | 13.83× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,740.0 | 630.0 | 13.87× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,475.0 | 2,170.0 | 14.04× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,485.0 | 390.0 | 14.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,640.0 | 2,070.0 | 14.32× faster |
| tile | 3 elements | 1,957.0 | 136.0 | 14.39× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,045.0 | 2,130.0 | 14.58× faster |
| Arguments: var correction | 8 × 3, float64 | 5,400.0 | 360.0 | 15.00× faster |
| Arguments: unique options | 8 elements | 8,875.0 | 590.0 | 15.04× faster |
| roll | 3 elements | 4,314.0 | 286.0 | 15.08× faster |
| nanmin | 3 elements, finite/NaN | 1,679.5 | 111.0 | 15.13× faster |
| Array protocol: contains | 3 int64 elements | 1,063.9 | 69.3 | 15.35× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,705.0 | 370.0 | 15.42× faster |
| nanmax | 3 elements, finite/NaN | 1,678.0 | 108.5 | 15.47× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,590.0 | 350.0 | 15.97× faster |
| Arguments: std correction | 8 × 3, float64 | 5,640.0 | 350.0 | 16.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,685.0 | 1,590.0 | 16.15× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,400.0 | 330.0 | 16.36× faster |
| sum method: out | 512 × 4 × 3, float64 | 28,345.0 | 1,680.0 | 16.87× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,865.0 | 1,570.0 | 17.11× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,575.0 | 1,565.0 | 17.62× faster |
| unique | 1,024 elements | 8,188.9 | 461.1 | 17.76× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,610.0 | 860.0 | 19.31× faster |
| unique | 3 elements | 5,100.0 | 237.2 | 21.50× faster |
| std | 3 elements | 5,291.0 | 218.5 | 24.22× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,560.0 | 670.0 | 29.19× faster |
| unique: axis=0, return counts | 512 × 2 | 134,255.0 | 4,310.0 | 31.15× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,235.1 | 4,720.0 | 31.41× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,000.0 | 700.0 | 31.43× faster |
| unique: axis=0, return index | 8 × 2 | 16,130.0 | 510.0 | 31.63× faster |
| unique: axis=0, return counts | 8 × 2 | 17,955.0 | 530.0 | 33.88× faster |
| isclose | 3 elements | 10,202.0 | 300.0 | 34.01× faster |
| unique: axis=0, return index | 512 × 2 | 140,545.1 | 3,880.0 | 36.22× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,925.0 | 5,060.0 | 37.14× faster |
| allclose | 3 elements | 10,140.5 | 148.0 | 68.52× faster |
| cross | 3 elements | 11,045.5 | 96.5 | 114.46× faster |
| 3D vector cross product | pre-existing rows | 11,662.0 | 101.6 | 114.78× faster |
| Array protocol: repr | 3 int64 elements | 13,463.0 | 107.7 | 125.00× faster |
| coplanar | 4 points | 13,541.0 | 51.5 | 262.93× faster |
| coplanar | 1,024 points | 705,275.9 | 1,018.0 | 692.81× faster |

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
