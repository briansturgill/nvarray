# nvarray full benchmark (aarch64, linux)

**2026-12-16 03:10 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.13× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 65.5 | 69.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 65.5 | 68.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 53.8 | 53.8 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 3 int64 elements | 54.0 | 53.9 | 1.00× faster |
| Array method: tobytes | 3 elements | 97.0 | 93.9 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,079.6 | 82,631.1 | 1.04× faster |
| Array method: tolist | 3 elements | 137.4 | 131.3 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 226.6 | 215.3 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,405.0 | 15,484.5 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,689.9 | 67,661.0 | 1.09× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,068.5 | 50,973.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,858.9 | 63,803.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,278.6 | 1,123.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.5 | 193.5 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 154.5 | 133.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,440.2 | 1,230.3 | 1.17× faster |
| Array method: transpose | 3 elements | 180.0 | 153.5 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 293.2 | 249.1 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 168.6 | 139.8 | 1.21× faster |
| Array method: transpose | 1,024 elements | 190.5 | 155.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 8,100.0 | 1.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,175.0 | 10,380.0 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 620.0 | 1.27× faster |
| zeros | 1,024 elements | 200.4 | 156.4 | 1.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,080.1 | 10,170.0 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,360.0 | 10,345.1 | 1.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 7,700.0 | 1.30× faster |
| Output reuse: isfinite | 512 × 3, float64 | 470.0 | 360.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,336.2 | 1,009.3 | 1.32× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 114.7 | 84.8 | 1.35× faster |
| arange | 1,024 elements | 627.6 | 463.1 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| unique | 1,024 elements | 8,210.2 | 6,014.9 | 1.36× faster |
| Array method: reshape | 3 elements | 167.7 | 122.2 | 1.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 340.0 | 1.38× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 340.0 | 1.38× faster |
| random.seed | seed value | 1,340.5 | 966.5 | 1.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 935.0 | 1.39× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,650.0 | 1.39× faster |
| empty | 1,024 elements | 141.5 | 101.5 | 1.39× faster |
| logical xor | 1,024 elements | 854.0 | 611.1 | 1.40× faster |
| Array method: ravel | 3 elements | 119.8 | 85.4 | 1.40× faster |
| count nonzero | 1,024 elements | 538.0 | 382.0 | 1.41× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| add | 1,024 elements | 430.3 | 302.7 | 1.42× faster |
| divide | 1,024 elements | 482.1 | 338.5 | 1.42× faster |
| maximum | 1,024 elements | 481.5 | 337.9 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,840.0 | 5,490.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 650.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 6,600.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,600.0 | 1.44× faster |
| sqrt | 1,024 elements | 578.6 | 401.8 | 1.44× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,170.0 | 810.0 | 1.44× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,195.0 | 1,510.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,600.0 | 1.46× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 820.0 | 560.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| sqrt out | 512 elements | 470.0 | 320.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,750.7 | 1,870.2 | 1.47× faster |
| atleast 1d | 1,024 elements | 206.0 | 140.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,207.6 | 818.8 | 1.47× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| true divide | 1,024 elements | 475.1 | 321.7 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 540.0 | 1.48× faster |
| squeeze | 1 × 3 | 232.0 | 156.5 | 1.48× faster |
| flip | 3 elements | 347.0 | 234.0 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 330.0 | 1.48× faster |
| nvarray | 1,024 elements | 204.5 | 137.3 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,273.8 | 855.2 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.0 | 550.0 | 1.49× faster |
| isinf | 1,024 elements | 358.5 | 240.0 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,255.1 | 3,510.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 675.0 | 450.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.5 | 800.0 | 1.50× faster |
| flip | 1,024 elements | 348.5 | 232.0 | 1.50× faster |
| nvarray | 3 elements | 135.3 | 90.0 | 1.50× faster |
| minimum | 1,024 elements | 473.2 | 314.5 | 1.50× faster |
| random.rand | 1,024 elements | 3,736.0 | 2,469.0 | 1.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,850.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| integer divmod | 1,024 elements, int64 | 1,893.4 | 1,245.1 | 1.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 440.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,520.1 | 4,920.0 | 1.53× faster |
| operator.divmod | 1,024 elements | 1,930.3 | 1,262.3 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,865.0 | 2,520.0 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 3,780.0 | 1.54× faster |
| float64 | scalar 1,024 | 124.0 | 80.5 | 1.54× faster |
| multiply | 1,024 elements | 433.0 | 280.2 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| float64 | scalar 3 | 124.5 | 80.5 | 1.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 820.0 | 530.0 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,805.1 | 3,750.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 415.3 | 268.2 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 685.0 | 440.0 | 1.56× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 475.0 | 1.56× faster |
| isnan | 1,024 elements | 373.5 | 239.5 | 1.56× faster |
| Array method: all | 1,024 elements | 781.3 | 500.7 | 1.56× faster |
| equal | 1,024 elements | 412.3 | 263.7 | 1.56× faster |
| where(condition): 1d | 8 elements | 305.0 | 195.0 | 1.56× faster |
| iterable | 1,024 elements | 111.5 | 71.0 | 1.57× faster |
| indices | 32 × 32 | 2,347.0 | 1,494.5 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| greater equal | 1,024 elements | 406.2 | 258.3 | 1.57× faster |
| var | 3 elements | 4,800.5 | 3,046.0 | 1.58× faster |
| remainder | 1,024 elements | 4,903.2 | 3,110.3 | 1.58× faster |
| Array method: astype | 1,024 elements | 451.6 | 285.9 | 1.58× faster |
| empty | 3 elements | 131.1 | 82.9 | 1.58× faster |
| integer operator.equal | 1,024 elements, int64 | 416.6 | 262.7 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 460.1 | 290.0 | 1.59× faster |
| power | 3 elements | 256.8 | 161.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| var | 1,024 elements | 5,597.0 | 3,505.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,000.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 396.2 | 247.1 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,315.0 | 820.0 | 1.60× faster |
| integer less | 1,024 elements, int64 | 417.8 | 260.2 | 1.61× faster |
| iterable | 3 elements | 112.5 | 70.0 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 398.9 | 248.0 | 1.61× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 725.0 | 450.0 | 1.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,500.0 | 1.61× faster |
| less equal | 1,024 elements | 406.2 | 251.4 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 473.1 | 292.2 | 1.62× faster |
| zeros | 3 elements | 134.1 | 82.8 | 1.62× faster |
| deg2rad | 3 elements | 215.3 | 132.9 | 1.62× faster |
| pow | 1,024 elements | 6,798.0 | 4,193.9 | 1.62× faster |
| less | 1,024 elements | 423.7 | 260.8 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| atleast 1d | 3 elements | 223.5 | 137.5 | 1.63× faster |
| greater | 1,024 elements | 421.6 | 258.8 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| arctan | 1,024 elements | 3,391.0 | 2,069.0 | 1.64× faster |
| Array method: copy | 1,024 elements | 318.9 | 194.5 | 1.64× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 250.0 | 1.64× faster |
| rad2deg | 3 elements | 217.8 | 132.8 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 870.0 | 530.0 | 1.64× faster |
| Output reuse: round | 512 × 3, float64 | 1,010.0 | 615.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| floor divide | 1,024 elements | 5,087.9 | 3,092.2 | 1.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| bincount | 3 elements | 243.0 | 147.5 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,100.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 849.5 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 540.0 | 1.65× faster |
| add | 3 elements | 243.0 | 147.4 | 1.65× faster |
| Arguments: astype dtype | 512 × 3, float64 | 610.0 | 370.0 | 1.65× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 570.0 | 1.65× faster |
| integer greater equal | 1,024 elements, int64 | 411.1 | 249.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place power | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,000.0 | 600.0 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 417.4 | 250.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,500.0 | 1.67× faster |
| Array method: flatten | 3 elements | 176.5 | 105.5 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 437.5 | 261.5 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 3,100.0 | 1.68× faster |
| take | 1,024 elements | 1,344.5 | 801.5 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 440.0 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 455.0 | 270.0 | 1.69× faster |
| fmin | 1,024 elements | 453.5 | 269.0 | 1.69× faster |
| Array method: copy | 3 elements | 168.6 | 100.0 | 1.69× faster |
| operator.left shift | 1,024 elements | 531.7 | 315.1 | 1.69× faster |
| integer multiply | 1,024 elements, int64 | 615.0 | 364.2 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,550.0 | 2,100.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 5,900.0 | 1.69× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 295.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.0 | 247.7 | 1.70× faster |
| arcsinh | 1,024 elements | 6,914.0 | 4,071.5 | 1.70× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,425.9 | 2,604.7 | 1.70× faster |
| power | 1,024 elements | 7,165.9 | 4,216.3 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: less | 512 × 3, float64 | 595.0 | 350.0 | 1.70× faster |
| bitwise or | 1,024 elements | 497.5 | 292.5 | 1.70× faster |
| subtract | 3 elements | 243.1 | 142.8 | 1.70× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,070.0 | 1.70× faster |
| mod | 1,024 elements | 5,209.1 | 3,055.3 | 1.70× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,450.0 | 1.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,400.0 | 1.71× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,030.0 | 4,110.0 | 1.71× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,470.0 | 9,030.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| fmax | 1,024 elements | 462.5 | 269.5 | 1.72× faster |
| bitwise and | 1,024 elements | 510.3 | 296.6 | 1.72× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,800.0 | 1.72× faster |
| arcsin | 1,024 elements | 4,102.5 | 2,384.0 | 1.72× faster |
| around.decimals | 1,024 elements | 2,118.5 | 1,230.5 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| bitwise xor | 1,024 elements | 511.4 | 296.9 | 1.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,650.0 | 5,600.0 | 1.72× faster |
| operator.right shift | 1,024 elements | 568.5 | 329.9 | 1.72× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| left shift | 1,024 elements | 534.6 | 309.9 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| multiply | 3 elements | 245.1 | 141.7 | 1.73× faster |
| array | 3 elements | 227.3 | 131.2 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 225.0 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 483.7 | 279.0 | 1.73× faster |
| mod | 3 elements | 256.3 | 147.7 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 639.1 | 368.1 | 1.74× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 505.0 | 290.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,150.0 | 5,250.0 | 1.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 2,628.4 | 1,504.7 | 1.75× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 3,550.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| radians | 3 elements | 225.1 | 128.4 | 1.75× faster |
| frombuffer.writable | 3 elements | 183.5 | 104.5 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,620.0 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 183.0 | 104.0 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 503.6 | 286.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| trunc | 3 elements | 238.5 | 135.0 | 1.77× faster |
| integer operator.greater equal | 1,024 elements, int64 | 441.7 | 249.9 | 1.77× faster |
| Array method: flatten | 1,024 elements | 340.3 | 191.8 | 1.77× faster |
| pow | 3 elements | 270.8 | 152.6 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 2,000.0 | 1.77× faster |
| Arguments: empty like shape | 8 × 3, float64 | 355.0 | 200.0 | 1.77× faster |
| integer add | 1,024 elements, int64 | 456.9 | 257.2 | 1.78× faster |
| signbit | 1,024 elements | 335.0 | 188.5 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| right shift | 1,024 elements | 552.3 | 310.6 | 1.78× faster |
| remainder | 3 elements | 250.2 | 140.7 | 1.78× faster |
| round.decimals | 1,024 elements | 2,198.5 | 1,233.5 | 1.78× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| not equal | 1,024 elements | 443.3 | 248.1 | 1.79× faster |
| isfinite | 1,024 elements | 361.0 | 202.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| copysign | 3 elements | 259.5 | 144.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.5 | 500.0 | 1.80× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 830.0 | 460.0 | 1.80× faster |
| unique: return counts | 512 elements | 7,420.0 | 4,110.0 | 1.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,080.0 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 426.1 | 235.7 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 446.3 | 246.7 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| logical and | 1,024 elements | 757.2 | 417.0 | 1.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 509.7 | 280.4 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| operator.xor | 1,024 elements | 515.4 | 282.8 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| square | 1,024 elements | 397.0 | 217.5 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 454.7 | 248.6 | 1.83× faster |
| degrees | 3 elements | 233.6 | 127.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 3D vector subtraction | pre-existing rows | 271.3 | 147.8 | 1.84× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 550.0 | 1.84× faster |
| vecdot | 1,024 elements | 865.5 | 470.5 | 1.84× faster |
| fabs | 3 elements | 242.0 | 131.5 | 1.84× faster |
| true divide | 3 elements | 237.4 | 128.8 | 1.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| fmin | 3 elements | 268.5 | 145.5 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.2 | 119.2 | 1.85× faster |
| rint | 1,024 elements | 379.0 | 205.0 | 1.85× faster |
| concatenate | 1,024 elements | 697.0 | 377.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 270.0 | 1.85× faster |
| logical or | 1,024 elements | 754.1 | 407.0 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 5,980.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,125.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| fmax | 3 elements | 266.5 | 143.5 | 1.86× faster |
| ndim | 3 elements | 160.0 | 86.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| sinh | 3 elements | 250.5 | 134.0 | 1.87× faster |
| Output reuse: sinh | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| square | 3 elements | 238.5 | 127.5 | 1.87× faster |
| arcsinh | 3 elements | 253.0 | 135.0 | 1.87× faster |
| integer not equal | 1,024 elements, int64 | 466.6 | 248.9 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 6,400.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,200.0 | 1.88× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.2 | 148.8 | 1.88× faster |
| ndim | 1,024 elements | 159.5 | 85.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 820.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,300.0 | 1.89× faster |
| random.uniform | 1,024 elements | 4,700.0 | 2,491.0 | 1.89× faster |
| fmin.different | 1,024 elements | 441.0 | 233.5 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,950.0 | 4,200.0 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,550.5 | 1.89× faster |
| 2D vector addition | pre-existing rows | 282.2 | 148.7 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| subtract | 1,024 elements | 425.2 | 223.5 | 1.90× faster |
| Array method: min | 1,024 elements | 453.7 | 238.4 | 1.90× faster |
| integer add | 3 elements, int64 | 241.7 | 127.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 210.0 | 1.90× faster |
| atleast 2d | 1,024 elements | 380.5 | 199.5 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 220.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: clip | 512 × 3, float64 | 1,930.0 | 1,010.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| divide | 3 elements | 250.7 | 131.0 | 1.91× faster |
| fromiter | 3 elements | 431.0 | 225.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,149.5 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| integer true divide | 1,024 elements, int64 | 1,212.6 | 632.0 | 1.92× faster |
| 2D vector subtraction | pre-existing rows | 269.5 | 140.2 | 1.92× faster |
| exp | 1,024 elements | 3,202.0 | 1,665.5 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.3 | 147.2 | 1.92× faster |
| trunc | 1,024 elements | 404.0 | 209.5 | 1.93× faster |
| 3D vector addition | pre-existing rows | 284.3 | 147.1 | 1.93× faster |
| sqrt out | 8 elements | 290.0 | 150.0 | 1.93× faster |
| atleast 2d | 3 elements | 381.0 | 197.0 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 310.0 | 1.94× faster |
| negative | 1,024 elements | 375.5 | 194.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 340.0 | 1.94× faster |
| floor divide | 3 elements | 263.6 | 135.6 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,495.2 | 766.4 | 1.95× faster |
| empty like | 3 elements | 207.0 | 106.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,150.5 | 7,750.0 | 1.95× faster |
| abs | 1,024 elements | 364.5 | 186.2 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 480.0 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 359.2 | 183.3 | 1.96× faster |
| Arguments: take clip | 512 × 3, float64 | 1,960.0 | 1,000.1 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,300.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.5 | 2,600.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,700.0 | 1.96× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,230.0 | 1,135.0 | 1.96× faster |
| integer operator.add | 1,024 elements, int64 | 487.0 | 247.6 | 1.97× faster |
| log1p | 1,024 elements | 4,928.5 | 2,504.0 | 1.97× faster |
| integer pow | 1,024 elements, int64 | 1,513.0 | 768.5 | 1.97× faster |
| expm1 | 3 elements | 242.5 | 123.0 | 1.97× faster |
| arctan2 | 3 elements | 260.3 | 131.6 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| integer multiply | 3 elements, int64 | 239.5 | 120.8 | 1.98× faster |
| log10 | 3 elements | 248.0 | 125.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,690.1 | 1.99× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 5,900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 450.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 300.0 | 2.00× faster |
| rint | 3 elements | 240.0 | 120.0 | 2.00× faster |
| normalize | 1,024 elements | 1,859.2 | 929.5 | 2.00× faster |
| log1p | 3 elements | 245.5 | 122.0 | 2.01× faster |
| integer divide | 1,024 elements, int64 | 1,272.8 | 630.7 | 2.02× faster |
| concatenate | 3 elements | 390.5 | 193.5 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 5,500.0 | 2.02× faster |
| Array method: max | 1,024 elements | 464.8 | 230.3 | 2.02× faster |
| arcsin | 3 elements | 244.5 | 121.0 | 2.02× faster |
| absolute | 1,024 elements | 391.7 | 193.5 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,234.7 | 609.8 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| operator.divmod | 3 elements | 570.3 | 280.9 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 368.0 | 181.0 | 2.03× faster |
| log2 | 3 elements | 241.0 | 118.5 | 2.03× faster |
| copy | 1,024 elements | 465.0 | 228.5 | 2.04× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 555.0 | 2.04× faster |
| logical not | 1,024 elements | 697.9 | 342.2 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| integer subtract | 3 elements, int64 | 246.4 | 120.6 | 2.04× faster |
| exp | 3 elements | 236.0 | 115.5 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,834.1 | 1,875.7 | 2.04× faster |
| logical xor | 3 elements | 245.3 | 119.9 | 2.05× faster |
| arctan | 3 elements | 241.5 | 118.0 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| signbit | 3 elements | 237.0 | 115.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,200.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| isinf | 3 elements | 242.5 | 117.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,359.3 | 656.9 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 2,100.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 5,300.0 | 2.08× faster |
| arange | 3 elements | 272.1 | 131.1 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,200.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 5,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| bitwise xor | 3 elements | 242.8 | 116.9 | 2.08× faster |
| sign | 1,024 elements | 697.1 | 335.3 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| diagonal | 32 × 32 | 556.5 | 267.5 | 2.08× faster |
| diagonal | 1 × 3 | 556.0 | 267.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| integer divmod | 3 elements, int64 | 560.7 | 268.8 | 2.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,800.0 | 2.09× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,210.0 | 580.0 | 2.09× faster |
| copy | 3 elements | 298.5 | 143.0 | 2.09× faster |
| tan | 1,024 elements | 4,358.8 | 2,086.2 | 2.09× faster |
| log | 3 elements | 245.0 | 117.0 | 2.09× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| isfinite | 3 elements | 244.5 | 116.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 10,670.0 | 5,080.0 | 2.10× faster |
| integer operator.power | 1,024 elements, int64 | 1,600.6 | 762.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| bitwise and | 3 elements | 246.4 | 117.1 | 2.10× faster |
| expm1 | 1,024 elements | 3,850.0 | 1,825.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 5,400.0 | 2.11× faster |
| frombuffer | 1,024 elements | 220.0 | 104.0 | 2.12× faster |
| floor | 1,024 elements | 370.2 | 174.7 | 2.12× faster |
| fmin.different | 3 elements | 241.0 | 113.5 | 2.12× faster |
| column stack | 1,024 elements | 1,680.5 | 788.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Array method: astype | 3 elements | 235.8 | 110.5 | 2.13× faster |
| frombuffer | 3 elements | 219.5 | 102.5 | 2.14× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,600.0 | 2.14× faster |
| 3D vector component-wise division | pre-existing rows | 264.9 | 123.5 | 2.14× faster |
| integer operator.negative | 1,024 elements, int64 | 389.8 | 181.6 | 2.15× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,720.0 | 2.15× faster |
| integer positive | 3 elements, int64 | 212.6 | 98.9 | 2.15× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,800.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| minimum | 3 elements | 258.2 | 119.8 | 2.16× faster |
| maximum | 3 elements | 251.3 | 116.5 | 2.16× faster |
| size | 1,024 elements | 198.5 | 92.0 | 2.16× faster |
| isnan | 3 elements | 249.5 | 115.5 | 2.16× faster |
| ceil | 1,024 elements | 394.3 | 182.1 | 2.17× faster |
| logical or | 3 elements | 255.0 | 117.7 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,400.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 254.5 | 117.4 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,030.0 | 475.0 | 2.17× faster |
| empty like | 1,024 elements | 232.5 | 107.0 | 2.17× faster |
| size | 3 elements | 199.0 | 91.5 | 2.17× faster |
| bitwise or | 3 elements | 243.9 | 112.1 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,230.0 | 565.0 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,000.0 | 3,200.0 | 2.19× faster |
| left shift | 3 elements | 245.2 | 111.8 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 2,050.0 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 267.5 | 121.7 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,650.0 | 6,200.0 | 2.20× faster |
| arccos | 3 elements | 221.6 | 100.5 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 106.5 | 2.21× faster |
| integer pow | 3 elements, int64 | 244.6 | 110.8 | 2.21× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 720.0 | 2.21× faster |
| tan | 3 elements | 230.5 | 104.3 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,950.0 | 5,400.0 | 2.21× faster |
| hypot | 3 elements | 254.3 | 114.9 | 2.21× faster |
| logical and | 3 elements | 253.6 | 114.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,650.0 | 2.22× faster |
| integer power | 3 elements, int64 | 245.5 | 110.8 | 2.22× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,500.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 180.0 | 2.22× faster |
| integer operator.multiply | 3 elements, int64 | 263.0 | 118.3 | 2.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,450.0 | 1,100.0 | 2.23× faster |
| integer operator.add | 3 elements, int64 | 267.8 | 120.1 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| isscalar | 1,024 elements | 534.5 | 239.0 | 2.24× faster |
| integer mod | 3 elements, int64 | 246.9 | 110.4 | 2.24× faster |
| isscalar | 3 elements | 533.5 | 238.5 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| integer equal | 3 elements, int64 | 249.5 | 111.3 | 2.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,850.0 | 1,270.0 | 2.24× faster |
| sin | 3 elements | 220.6 | 98.3 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,700.0 | 2.25× faster |
| integer negative | 3 elements, int64 | 212.3 | 94.4 | 2.25× faster |
| interp.periodic | 1,024 elements | 24,690.0 | 10,977.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 5,600.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| integer less | 3 elements, int64 | 258.4 | 114.8 | 2.25× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,510.0 | 670.0 | 2.25× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer greater | 3 elements, int64 | 246.5 | 108.8 | 2.27× faster |
| right shift | 3 elements | 259.7 | 114.6 | 2.27× faster |
| bitwise invert | 3 elements | 213.7 | 94.2 | 2.27× faster |
| integer remainder | 3 elements, int64 | 243.9 | 107.5 | 2.27× faster |
| integer minimum | 3 elements, int64 | 242.1 | 106.6 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,400.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| cos | 3 elements | 231.4 | 101.7 | 2.28× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,630.0 | 5,110.0 | 2.28× faster |
| less | 3 elements | 254.9 | 111.9 | 2.28× faster |
| positive | 3 elements | 226.8 | 99.5 | 2.28× faster |
| result type | 1,024 elements | 165.8 | 72.6 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise xor | 3 elements | 800.0 | 350.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,410.0 | 2.29× faster |
| integer operator.subtract | 3 elements, int64 | 269.6 | 117.8 | 2.29× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 5,500.0 | 2.29× faster |
| sqrt | 3 elements | 210.8 | 91.9 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 249.2 | 108.6 | 2.29× faster |
| integer less equal | 3 elements, int64 | 250.8 | 109.2 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,000.0 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| copysign | 1,024 elements | 703.5 | 305.0 | 2.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,800.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,950.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| integer not equal | 3 elements, int64 | 261.8 | 113.4 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 433.0 | 187.1 | 2.31× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 434.5 | 187.6 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 433.5 | 187.1 | 2.32× faster |
| integer maximum | 3 elements, int64 | 238.9 | 103.1 | 2.32× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| equal | 3 elements | 262.9 | 113.0 | 2.33× faster |
| not equal | 3 elements | 247.9 | 106.4 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 450.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 450.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,000.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 4,600.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,450.0 | 5,300.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,250.0 | 4,350.0 | 2.36× faster |
| operator.floordiv | 3 elements | 263.6 | 111.8 | 2.36× faster |
| invert | 1,024 elements | 444.2 | 188.2 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| bitwise invert | 1,024 elements | 444.4 | 188.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,715.0 | 2.37× faster |
| integer operator.power | 3 elements, int64 | 274.3 | 115.8 | 2.37× faster |
| sign | 3 elements | 230.3 | 97.2 | 2.37× faster |
| bitwise not | 3 elements | 226.3 | 95.3 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| invert | 3 elements | 225.2 | 94.6 | 2.38× faster |
| integer abs | 3 elements, int64 | 215.4 | 90.4 | 2.38× faster |
| operator.right shift | 3 elements | 266.9 | 112.0 | 2.38× faster |
| arccos | 1,024 elements | 4,343.8 | 1,822.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 219.2 | 91.9 | 2.39× faster |
| vstack | 1,024 elements | 1,600.0 | 670.0 | 2.39× faster |
| less equal | 3 elements | 255.6 | 107.0 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| logical not | 3 elements | 232.6 | 97.3 | 2.39× faster |
| absolute | 3 elements | 221.7 | 92.4 | 2.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 420.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,350.0 | 2.41× faster |
| negative | 3 elements | 218.8 | 90.6 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,300.0 | 2.42× faster |
| greater | 3 elements | 256.5 | 105.9 | 2.42× faster |
| integer operator.equal | 3 elements, int64 | 264.6 | 109.2 | 2.42× faster |
| integer operator.less equal | 3 elements, int64 | 264.9 | 109.3 | 2.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.less | 3 elements, int64 | 265.7 | 109.4 | 2.43× faster |
| operator.left shift | 3 elements | 283.8 | 116.8 | 2.43× faster |
| integer absolute | 3 elements, int64 | 221.6 | 91.2 | 2.43× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.6 | 111.7 | 2.43× faster |
| result type | 3 elements | 174.5 | 71.7 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 5,000.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,150.0 | 3,747.0 | 2.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 283.2 | 115.9 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.1 | 180.0 | 2.45× faster |
| greater equal | 3 elements | 263.6 | 107.8 | 2.45× faster |
| integer operator.greater | 3 elements, int64 | 265.7 | 108.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,200.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 330.0 | 2.45× faster |
| operator.xor | 3 elements | 271.8 | 110.7 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,105.0 | 450.0 | 2.46× faster |
| ceil | 3 elements | 217.6 | 88.6 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,830.0 | 1,150.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,850.0 | 750.0 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 278.6 | 112.9 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| divmod | 1,024 elements | 5,419.2 | 2,192.5 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| bitwise not | 1,024 elements | 465.4 | 188.1 | 2.47× faster |
| floor | 3 elements | 227.9 | 92.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,850.0 | 2.49× faster |
| hypot | 1,024 elements | 4,463.3 | 1,786.9 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.5 | 4,600.0 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 220.1 | 88.0 | 2.50× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,105.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,100.0 | 2.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| Array method: max | 3 elements | 356.1 | 141.2 | 2.52× faster |
| integer operator.absolute | 1,024 elements, int64 | 451.5 | 178.8 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.0 | 3,900.0 | 2.53× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Output reuse: round | 8 × 3, float64 | 760.0 | 300.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| Arguments: unique equal nan | 512 elements | 7,095.0 | 2,795.0 | 2.54× faster |
| Array method: prod | 3 elements | 442.0 | 174.0 | 2.54× faster |
| integer operator.positive | 3 elements, int64 | 233.6 | 91.8 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| unravel index | 1,024 elements | 1,794.0 | 704.0 | 2.55× faster |
| unravel index | 3 elements | 502.5 | 197.0 | 2.55× faster |
| integer operator.not equal | 3 elements, int64 | 281.0 | 110.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 235.1 | 91.9 | 2.56× faster |
| integer operator.greater equal | 3 elements, int64 | 295.0 | 115.2 | 2.56× faster |
| reshape | 1,024 elements | 516.5 | 201.5 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,150.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 447.3 | 174.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 1,300.0 | 2.58× faster |
| 3D vector unary plus | pre-existing rows | 239.7 | 92.8 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,100.0 | 2.59× faster |
| integer operator.invert | 3 elements, int64 | 234.7 | 90.7 | 2.59× faster |
| abs | 3 elements | 230.6 | 89.1 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 235.0 | 90.8 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Array method: min | 3 elements | 375.4 | 144.8 | 2.59× faster |
| log2 | 1,024 elements | 3,652.0 | 1,408.5 | 2.59× faster |
| shape | 3 elements | 181.5 | 70.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,150.0 | 4,300.0 | 2.59× faster |
| integer operator.positive | 1,024 elements, int64 | 474.5 | 182.6 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| column stack | 3 elements | 1,121.0 | 431.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,600.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| bool | scalar 3 | 187.0 | 71.5 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,050.5 | 2.62× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,800.0 | 2,980.0 | 2.62× faster |
| around.decimals | 3 elements | 1,552.5 | 592.5 | 2.62× faster |
| array equiv | 1,024 elements | 1,247.5 | 476.0 | 2.62× faster |
| log | 1,024 elements | 3,666.0 | 1,397.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| cos | 1,024 elements | 4,258.5 | 1,618.6 | 2.63× faster |
| bool | scalar 1,024 | 187.0 | 71.0 | 2.63× faster |
| Output reuse: sum | 512 × 3, float64 | 4,745.0 | 1,800.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,750.0 | 1,800.0 | 2.64× faster |
| repeat | 1,024 elements | 1,980.0 | 750.0 | 2.64× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| shape | 1,024 elements | 182.0 | 68.5 | 2.66× faster |
| vstack | 3 elements | 1,221.0 | 459.5 | 2.66× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 410.0 | 2.66× faster |
| integer operator.absolute | 3 elements, int64 | 234.3 | 88.0 | 2.66× faster |
| sinh | 1,024 elements | 6,427.5 | 2,413.0 | 2.66× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,730.0 | 1,400.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place bitwise and | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| 3D vector negation | pre-existing rows | 237.9 | 89.1 | 2.67× faster |
| nanmin | 1,024 elements, finite/NaN | 1,813.0 | 679.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.0 | 890.0 | 2.67× faster |
| nonzero | 3 elements | 436.0 | 163.0 | 2.67× faster |
| 2D vector negation | pre-existing rows | 241.3 | 89.9 | 2.68× faster |
| full | 1,024 elements | 723.0 | 269.0 | 2.69× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,820.0 | 1,420.0 | 2.69× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,900.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,055.0 | 6,320.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,700.0 | 2.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.5 | 1,200.0 | 2.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 800.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.5 | 700.0 | 2.71× faster |
| arctan2 | 1,024 elements | 8,425.0 | 3,090.7 | 2.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 284.0 | 104.0 | 2.73× faster |
| round.decimals | 3 elements | 1,600.5 | 586.0 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,140.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,850.0 | 3,600.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,450.0 | 2.74× faster |
| array equal | 1,024 elements | 1,086.5 | 396.0 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 670.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,700.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 660.0 | 2.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 470.0 | 2.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,150.0 | 1,500.0 | 2.77× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 300.0 | 2.77× faster |
| sin | 1,024 elements | 3,926.5 | 1,418.7 | 2.77× faster |
| ones | 1,024 elements | 800.7 | 289.3 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,950.0 | 4,300.0 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,030.0 | 730.0 | 2.78× faster |
| diag | 32 elements | 1,041.5 | 374.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 780.0 | 2.79× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 430.0 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| outer | 1,024 elements | 6,413.5 | 2,268.5 | 2.83× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.5 | 5,800.0 | 2.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 3,900.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| eye | 32 × 32 | 1,007.5 | 355.0 | 2.84× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 650.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 4,550.0 | 2.86× faster |
| full like | 1,024 elements | 854.0 | 298.5 | 2.86× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 290.0 | 2.86× faster |
| nanmax | 1,024 elements, finite/NaN | 1,749.0 | 611.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,295.0 | 800.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 3,570.0 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,640.0 | 570.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 835.0 | 290.0 | 2.88× faster |
| diag | 3 elements | 798.0 | 277.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,350.0 | 2,200.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 270.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.5 | 900.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| transpose | 16 × 64 | 308.0 | 106.0 | 2.91× faster |
| count nonzero | 3 elements | 238.5 | 82.0 | 2.91× faster |
| Array method: any | 3 elements | 716.0 | 245.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| transpose | 1 × 3 | 308.0 | 105.5 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,200.0 | 2.93× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,930.0 | 1,000.0 | 2.93× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,700.0 | 580.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| Array method: sum | 1,024 elements | 530.2 | 180.4 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Arguments: interp period | 512 elements | 9,555.1 | 3,245.0 | 2.94× faster |
| reshape | 3 elements | 528.5 | 179.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,000.0 | 2.97× faster |
| all | 1,024 elements | 1,316.7 | 442.2 | 2.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 750.0 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,950.5 | 4,000.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,300.0 | 3.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| Output reuse: std | 512 × 3, float64 | 15,470.0 | 5,125.0 | 3.02× faster |
| int64 | scalar 3 | 213.0 | 70.5 | 3.02× faster |
| int64 | scalar 1,024 | 213.0 | 70.5 | 3.02× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| intp | scalar 3 | 214.5 | 70.5 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 385.7 | 126.4 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,835.0 | 600.0 | 3.06× faster |
| intp | scalar 1,024 | 216.5 | 70.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| eye | 2 × 2 | 764.5 | 248.5 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 4,850.0 | 3.11× faster |
| divmod | 3 elements | 576.7 | 184.9 | 3.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,760.0 | 4,730.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,000.0 | 5,100.0 | 3.14× faster |
| isneginf | 1,024 elements | 1,103.5 | 351.5 | 3.14× faster |
| Arguments: std correction | 512 × 3, float64 | 14,845.0 | 4,715.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| stack | 1,024 elements | 1,906.4 | 604.3 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 950.0 | 3.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,650.0 | 2,100.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| array equiv | 3 elements | 1,086.0 | 342.5 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,950.0 | 3.18× faster |
| random.randint | 1,024 elements | 8,672.5 | 2,725.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 5,000.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| Array protocol: repr | 1,024 int64 elements | 17,589.5 | 5,492.7 | 3.20× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 440.0 | 3.20× faster |
| random.rand | 3 elements | 407.0 | 127.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,550.0 | 4,850.0 | 3.21× faster |
| Output reuse: stack | 8 × 3, float64 | 1,700.0 | 530.0 | 3.21× faster |
| Array protocol: iter | 3 int64 elements | 465.1 | 144.8 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,940.0 | 600.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,700.0 | 3.26× faster |
| positive | 1,024 elements | 610.1 | 187.4 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 650.0 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 385.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| argmax | 1,024 elements | 1,056.0 | 320.0 | 3.30× faster |
| Array method: sum | 3 elements | 364.5 | 110.2 | 3.31× faster |
| Output reuse: mean | 512 × 3, float64 | 5,925.0 | 1,790.0 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,500.0 | 3.31× faster |
| sort | 3 elements, non-monotonic | 571.5 | 172.0 | 3.32× faster |
| array equal | 3 elements | 854.0 | 257.0 | 3.32× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,655.0 | 4,700.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,050.0 | 3.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,250.0 | 675.0 | 3.33× faster |
| trace | 32 × 32 | 825.0 | 247.0 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,300.0 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,260.0 | 3.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,470.0 | 2,230.0 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.5 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,750.0 | 2,300.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,395.4 | 1,303.8 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 970.0 | 3.38× faster |
| Array method: prod | 1,024 elements | 1,672.5 | 493.5 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| broadcast arrays | 1,024 elements | 911.0 | 267.5 | 3.41× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| trace | 1 × 3 | 798.5 | 232.5 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 605.0 | 3.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,450.0 | 3.44× faster |
| fliplr | 3 elements | 277.0 | 80.5 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 1,900.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| integer remainder | 1,024 elements, int64 | 1,628.8 | 471.9 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,120.0 | 610.0 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 620.0 | 3.48× faster |
| log10 | 1,024 elements | 5,209.0 | 1,491.5 | 3.49× faster |
| matmul | 3 elements | 468.4 | 134.1 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,850.0 | 4,800.0 | 3.51× faster |
| integer mod | 1,024 elements, int64 | 1,709.2 | 485.2 | 3.52× faster |
| fliplr | 1,024 elements | 282.0 | 80.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 1,800.0 | 3.53× faster |
| frombuffer.offset | 3 elements | 408.5 | 115.5 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,750.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,779.5 | 500.4 | 3.56× faster |
| stack | 3 elements | 1,383.9 | 388.4 | 3.56× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,820.0 | 510.0 | 3.57× faster |
| ix  | 1,024 elements | 1,672.7 | 467.7 | 3.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 580.0 | 3.58× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.1 | 1,945.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,135.0 | 595.0 | 3.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| frombuffer.offset | 1,024 elements | 414.5 | 115.0 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.0 | 500.0 | 3.61× faster |
| ones like | 1,024 elements | 1,012.0 | 279.5 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| nonzero | 1,024 elements | 2,464.0 | 678.0 | 3.63× faster |
| 2D vector addition | existing row, tuple as left operand | 429.6 | 118.2 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| flatnonzero | 3 elements | 794.0 | 218.0 | 3.64× faster |
| Arguments: index range | 8 × 3, float64 | 1,530.0 | 420.0 | 3.64× faster |
| moveaxis | 1 × 3 | 2,023.0 | 554.0 | 3.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 460.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 1,900.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,850.0 | 1,050.0 | 3.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,500.0 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 210.0 | 3.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,835.0 | 500.0 | 3.67× faster |
| moveaxis | 16 × 64 | 2,023.0 | 551.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 516.9 | 140.4 | 3.68× faster |
| meshgrid | two 32-element vectors | 7,763.0 | 2,108.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 950.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| where | 3 elements | 485.5 | 131.7 | 3.69× faster |
| broadcast arrays | 3 elements | 929.0 | 251.5 | 3.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,220.0 | 600.0 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 517.3 | 139.3 | 3.71× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| diff | 1,024 elements | 1,713.5 | 459.5 | 3.73× faster |
| vecdot | 3 elements | 412.5 | 110.5 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.3 | 137.3 | 3.74× faster |
| squared distance | 1,024 elements | 1,254.7 | 335.5 | 3.74× faster |
| identity | 32 × 32 | 1,373.0 | 366.5 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| fromiter | 1,024 elements | 13,463.0 | 3,580.0 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 340.0 | 3.76× faster |
| Array method: any | 1,024 elements | 878.5 | 233.0 | 3.77× faster |
| ix  | 3 elements | 1,774.3 | 470.5 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.5 | 134.2 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,050.0 | 3.78× faster |
| integer operator.matmul | 3 elements, int64 | 456.6 | 120.6 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.5 | 136.6 | 3.79× faster |
| flatnonzero | 1,024 elements | 2,778.5 | 732.5 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 524.4 | 138.2 | 3.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.8 | 135.1 | 3.80× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,330.0 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,065.0 | 1,330.0 | 3.81× faster |
| where | 1,024 elements | 1,098.5 | 288.3 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 550.0 | 3.82× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,970.0 | 1,300.0 | 3.82× faster |
| ravel multi index | 3 elements | 612.0 | 160.0 | 3.82× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,035.0 | 270.0 | 3.83× faster |
| linspace: dtype=bool | 512 samples | 3,570.0 | 930.0 | 3.84× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 270.0 | 3.85× faster |
| 2D vector addition | indexed row, tuple as right operand | 517.9 | 134.4 | 3.85× faster |
| hstack | 1,024 elements | 1,327.2 | 344.4 | 3.85× faster |
| broadcast shapes | 1,024 elements | 890.5 | 231.0 | 3.85× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 795.1 | 3.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,800.0 | 465.0 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,000.0 | 1,290.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 895.0 | 230.0 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,450.0 | 2,425.0 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 530.8 | 136.2 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.0 | 550.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,050.0 | 3.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 534.9 | 136.9 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 230.0 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.4 | 136.0 | 3.91× faster |
| isposinf | 1,024 elements | 1,381.5 | 352.5 | 3.92× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 3D vector addition | indexed row, tuple as right operand | 534.4 | 136.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,750.0 | 950.0 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.2 | 107.2 | 3.96× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,900.0 | 1,490.0 | 3.96× faster |
| deg2rad | 1,024 elements | 1,186.8 | 299.0 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 545.3 | 137.0 | 3.98× faster |
| identity | 2 × 2 | 1,094.5 | 274.5 | 3.99× faster |
| 3D vector addition | existing row, tuple as right operand | 450.1 | 112.6 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 950.0 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 544.3 | 135.9 | 4.01× faster |
| diff | 3 elements | 1,512.5 | 377.0 | 4.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.0 | 107.5 | 4.02× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.1 | 2,110.0 | 4.02× faster |
| 2D vector subtraction | existing row, tuple as left operand | 431.0 | 106.7 | 4.04× faster |
| Array method: all | 3 elements | 606.2 | 150.0 | 4.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 430.0 | 4.05× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 536.0 | 132.3 | 4.05× faster |
| matmul | 1,024 elements | 890.0 | 219.5 | 4.05× faster |
| rollaxis | 16 × 64 | 503.0 | 123.5 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| Arguments: searchsorted right | 8 elements | 775.0 | 190.0 | 4.08× faster |
| Output reuse: var | 512 × 3, float64 | 14,940.0 | 3,660.0 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 559.0 | 136.3 | 4.10× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 435.7 | 106.2 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,850.0 | 4.11× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,355.0 | 330.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 590.0 | 4.12× faster |
| rollaxis | 1 × 3 | 509.0 | 123.5 | 4.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| broadcast shapes | 3 elements | 960.5 | 232.5 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 220.0 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 440.7 | 106.2 | 4.15× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 330.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 2,950.0 | 4.17× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,150.0 | 6,990.0 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,545.0 | 370.0 | 4.18× faster |
| take | 3 elements | 675.0 | 161.5 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,550.0 | 3,000.0 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.7 | 107.4 | 4.20× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.0 | 106.2 | 4.20× faster |
| argmax | 3 elements | 766.0 | 181.5 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as right operand | 444.1 | 104.9 | 4.23× faster |
| integer divide | 3 elements, int64 | 547.2 | 129.1 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,535.1 | 6,960.0 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 600.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.0 | 111.5 | 4.25× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 452.0 | 106.2 | 4.26× faster |
| Arguments: var correction | 512 × 3, float64 | 14,305.1 | 3,360.1 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,950.0 | 2,800.0 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,700.0 | 1,100.0 | 4.27× faster |
| radians | 1,024 elements | 1,249.9 | 292.1 | 4.28× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,355.0 | 3,350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.1 | 1,000.0 | 4.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 458.4 | 106.3 | 4.31× faster |
| integer true divide | 3 elements, int64 | 533.2 | 123.2 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,380.0 | 1,010.0 | 4.34× faster |
| 3D vector addition | existing row, tuple as left operand | 488.0 | 112.3 | 4.35× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 305.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| clip | 1,024 elements | 1,617.4 | 370.4 | 4.37× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.4 | 102.0 | 4.37× faster |
| cumsum | 1,024 elements | 4,399.5 | 1,007.0 | 4.37× faster |
| round | 1,024 elements | 846.5 | 193.3 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector subtraction | existing row, tuple as right operand | 487.4 | 110.7 | 4.40× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,055.0 | 1,600.0 | 4.41× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,810.0 | 410.0 | 4.41× faster |
| Array protocol: iter | 1,024 int64 elements | 23,174.0 | 5,248.4 | 4.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 600.0 | 4.42× faster |
| broadcast to | 1,024 elements | 1,592.0 | 359.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| unique: return index | 512 elements | 8,640.0 | 1,950.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,520.1 | 5,975.1 | 4.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| ptp | 1,024 elements | 1,546.0 | 347.5 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| expand dims | 1,024 elements | 1,190.0 | 267.0 | 4.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 1,200.0 | 4.46× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,155.0 | 3,380.0 | 4.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,200.0 | 935.0 | 4.49× faster |
| operator.matmul | 3 elements | 436.0 | 97.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 180.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.5 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| expand dims | 3 elements | 1,221.0 | 268.0 | 4.56× faster |
| 2D vector dot product | pre-existing rows | 352.5 | 77.1 | 4.57× faster |
| broadcast to | 3 elements | 1,601.5 | 350.0 | 4.58× faster |
| full like | 3 elements | 615.0 | 134.0 | 4.59× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 620.0 | 4.60× faster |
| repeat | 3 elements | 669.5 | 145.5 | 4.60× faster |
| 3D vector dot product | pre-existing rows | 348.5 | 75.7 | 4.60× faster |
| Array protocol: reversed | 1,024 int64 elements | 23,286.0 | 5,056.0 | 4.61× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 620.0 | 4.61× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,580.0 | 5,945.0 | 4.64× faster |
| bincount | 1,024 elements | 1,258.5 | 271.0 | 4.64× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 170.0 | 4.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 380.0 | 4.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,335.0 | 500.0 | 4.67× faster |
| distance | 1,024 elements | 1,742.1 | 372.6 | 4.68× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,590.0 | 340.0 | 4.68× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 380.0 | 4.68× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,785.0 | 380.0 | 4.70× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,000.0 | 4.70× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,185.0 | 890.0 | 4.70× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,555.0 | 330.0 | 4.71× faster |
| argwhere | 1,024 elements | 3,532.5 | 749.3 | 4.71× faster |
| interp | 1,024 elements | 3,310.0 | 701.5 | 4.72× faster |
| dot | 1,024 elements | 785.3 | 165.8 | 4.74× faster |
| integer operator.true divide | 3 elements, int64 | 555.5 | 117.1 | 4.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| array | 1,024 elements | 18,478.0 | 3,851.7 | 4.80× faster |
| Output reuse: stack | 512 × 3, float64 | 5,000.0 | 1,040.0 | 4.81× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,080.0 | 430.0 | 4.84× faster |
| inner | 1,024 elements | 897.0 | 185.0 | 4.85× faster |
| 2D vector cross product | pre-existing rows | 371.2 | 76.4 | 4.86× faster |
| operator.matmul | 1,024 elements | 871.0 | 179.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| interp | 3 elements | 554.0 | 113.5 | 4.88× faster |
| interp.unordered | 3 elements | 554.0 | 113.5 | 4.88× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,370.0 | 1,100.0 | 4.88× faster |
| full | 3 elements | 504.5 | 103.0 | 4.90× faster |
| array split | 1,024 elements | 4,774.5 | 974.0 | 4.90× faster |
| meshgrid | two 3-element vectors | 7,244.5 | 1,475.0 | 4.91× faster |
| array split | 3 elements | 4,099.0 | 834.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,400.0 | 2,300.0 | 4.96× faster |
| dot | 3 elements | 367.9 | 73.6 | 5.00× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,500.0 | 2,300.0 | 5.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| prod | 1,024 elements | 2,210.5 | 441.0 | 5.01× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 205.0 | 5.02× faster |
| degrees | 1,024 elements | 1,232.4 | 244.3 | 5.04× faster |
| Output reuse: take | 512 × 3, float64 | 2,140.0 | 420.0 | 5.10× faster |
| Array method: mean | 1,024 elements | 1,565.5 | 307.0 | 5.10× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,955.0 | 970.0 | 5.11× faster |
| zeros like: dtype=int | 512 elements | 975.0 | 190.0 | 5.13× faster |
| inner | 3 elements | 466.5 | 90.0 | 5.18× faster |
| rad2deg | 1,024 elements | 1,252.2 | 240.5 | 5.21× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,900.0 | 1,320.0 | 5.23× faster |
| determinant | 32 × 32 | 6,241.1 | 1,192.1 | 5.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,990.0 | 380.0 | 5.24× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 450.0 | 5.24× faster |
| squared length | 1,024 elements | 856.0 | 162.7 | 5.26× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,490.0 | 1,800.0 | 5.27× faster |
| std | 1,024 elements | 6,019.5 | 1,140.5 | 5.28× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 160.0 | 5.31× faster |
| 2D vector squared length | pre-existing rows | 379.1 | 71.3 | 5.32× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,940.0 | 925.0 | 5.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,020.0 | 190.0 | 5.37× faster |
| 3D vector squared length | pre-existing rows | 380.3 | 70.4 | 5.40× faster |
| amax | 1,024 elements | 1,027.5 | 189.4 | 5.43× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,335.0 | 430.0 | 5.43× faster |
| squared length | 3 elements | 399.3 | 73.4 | 5.44× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,850.0 | 340.0 | 5.44× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,560.0 | 470.0 | 5.45× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 190.0 | 5.47× faster |
| amin | 1,024 elements | 1,022.4 | 186.3 | 5.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,725.0 | 490.0 | 5.56× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 180.0 | 5.61× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,860.0 | 330.0 | 5.64× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| linalg.det | 32 × 32 | 6,712.0 | 1,184.6 | 5.67× faster |
| ravel multi index | 1,024 elements | 4,151.0 | 732.5 | 5.67× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,490.0 | 5.70× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,325.0 | 1,280.0 | 5.72× faster |
| Array method: mean | 3 elements | 1,403.0 | 242.5 | 5.79× faster |
| split | 3 elements | 5,683.0 | 980.5 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,145.0 | 540.0 | 5.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,055.1 | 2,895.0 | 5.89× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.0 | 580.0 | 5.90× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,065.0 | 180.0 | 5.92× faster |
| around | 1,024 elements | 1,218.0 | 205.5 | 5.93× faster |
| Arguments: unique options | 512 elements | 16,580.0 | 2,780.0 | 5.96× faster |
| where(condition): 2d | 512 × 2 | 9,495.1 | 1,590.0 | 5.97× faster |
| diagflat | 32 elements | 2,659.0 | 445.0 | 5.98× faster |
| hstack | 3 elements | 893.6 | 149.5 | 5.98× faster |
| Output reuse: amax | 8 × 3, float64 | 1,375.0 | 230.0 | 5.98× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,355.0 | 1,730.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.1 | 210.0 | 6.00× faster |
| isclose | 1,024 elements | 10,471.0 | 1,740.5 | 6.02× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,225.0 | 1,690.0 | 6.05× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,680.0 | 440.0 | 6.09× faster |
| Array protocol: contains | 1,024 int64 elements | 1,254.8 | 205.6 | 6.10× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,260.0 | 1,670.0 | 6.14× faster |
| ones | 3 elements | 561.4 | 89.1 | 6.30× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 210.0 | 6.33× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 205.0 | 6.34× faster |
| split | 1,024 elements | 6,576.5 | 1,037.0 | 6.34× faster |
| argmin | 1,024 elements | 1,163.0 | 183.0 | 6.36× faster |
| zeros like | 1,024 elements | 919.1 | 144.5 | 6.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| linspace | 1,024 elements | 3,145.3 | 487.7 | 6.45× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,455.1 | 2,080.0 | 6.47× faster |
| sum | 1,024 elements | 1,161.6 | 179.5 | 6.47× faster |
| around | 3 elements | 741.0 | 114.5 | 6.47× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 440.0 | 6.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,105.0 | 170.0 | 6.50× faster |
| random.uniform | 3 elements | 1,086.5 | 165.5 | 6.56× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 410.0 | 6.59× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 440.0 | 6.59× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 410.0 | 6.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,030.0 | 300.0 | 6.77× faster |
| argmin | 3 elements | 793.0 | 116.5 | 6.81× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,300.0 | 1,800.0 | 6.83× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 155.0 | 6.84× faster |
| unique: return index | 8 elements | 2,810.0 | 410.0 | 6.85× faster |
| allclose | 1,024 elements | 11,441.5 | 1,637.5 | 6.99× faster |
| outer | 3 elements | 1,079.5 | 154.0 | 7.01× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,825.0 | 260.0 | 7.02× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,700.0 | 7.03× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,345.0 | 190.0 | 7.08× faster |
| ones like | 3 elements | 786.0 | 111.0 | 7.08× faster |
| isneginf | 3 elements | 825.0 | 116.5 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| searchsorted | 3 elements | 661.0 | 93.0 | 7.11× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 245.0 | 7.14× faster |
| round | 3 elements | 666.5 | 93.3 | 7.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| argsort | 3 elements, non-monotonic | 912.0 | 126.5 | 7.21× faster |
| diagflat | 3 elements | 2,383.5 | 330.0 | 7.22× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 450.0 | 7.29× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,345.1 | 1,680.0 | 7.35× faster |
| ptp | 3 elements | 1,364.5 | 184.5 | 7.40× faster |
| linspace: dtype=float64 | 8 samples | 2,890.0 | 390.0 | 7.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 950.0 | 7.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,780.0 | 3,440.1 | 7.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| linspace: retstep=True | 8 samples | 2,660.0 | 350.0 | 7.60× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,990.1 | 3,410.0 | 7.62× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,335.1 | 3,570.0 | 7.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,000.0 | 7.70× faster |
| linspace: dtype=bool | 8 samples | 3,085.0 | 400.0 | 7.71× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 315.0 | 7.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,785.0 | 230.0 | 7.76× faster |
| zeros like | 3 elements | 680.7 | 87.7 | 7.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,520.1 | 3,490.0 | 7.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,405.1 | 3,470.0 | 7.90× faster |
| any | 3 elements | 1,221.0 | 153.5 | 7.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,535.1 | 3,450.0 | 7.98× faster |
| interp.unordered | 1,024 elements | 41,398.6 | 5,186.0 | 7.98× faster |
| tile | 1,024 elements | 2,653.5 | 331.0 | 8.02× faster |
| squared distance | 3 elements | 604.7 | 75.0 | 8.06× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 410.0 | 8.07× faster |
| 2D vector squared distance | pre-existing rows | 606.9 | 75.1 | 8.08× faster |
| cumsum | 3 elements | 1,022.0 | 126.0 | 8.11× faster |
| prod | 3 elements | 978.0 | 120.5 | 8.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,850.0 | 3,430.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,890.1 | 3,420.0 | 8.15× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,470.0 | 180.0 | 8.17× faster |
| 3D vector squared distance | pre-existing rows | 607.8 | 73.7 | 8.25× faster |
| Arguments: interp period | 8 elements | 6,090.0 | 730.0 | 8.34× faster |
| nansum | 1,024 elements, finite/NaN | 4,795.5 | 574.0 | 8.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D vector length (norm) | pre-existing rows | 735.2 | 87.4 | 8.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.5 | 800.0 | 8.50× faster |
| amax | 3 elements | 899.2 | 105.3 | 8.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 750.0 | 8.67× faster |
| linalg.norm | 3 elements | 741.1 | 85.2 | 8.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| 3D vector length (norm) | pre-existing rows | 735.6 | 84.4 | 8.72× faster |
| mean | 1,024 elements | 1,844.5 | 211.5 | 8.72× faster |
| isposinf | 3 elements | 1,022.0 | 117.0 | 8.74× faster |
| cumprod | 3 elements | 949.0 | 108.4 | 8.75× faster |
| any | 1,024 elements | 1,354.5 | 154.0 | 8.80× faster |
| amin | 3 elements | 944.6 | 106.2 | 8.89× faster |
| sum | 3 elements | 981.9 | 110.3 | 8.90× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,875.1 | 210.0 | 8.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| cross | 1,024 × 3 | 16,191.0 | 1,790.1 | 9.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 800.0 | 9.06× faster |
| indices | 2 × 2 | 1,724.5 | 189.0 | 9.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,920.0 | 210.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 530.0 | 9.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,320.1 | 250.0 | 9.28× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,680.0 | 180.0 | 9.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 800.0 | 9.38× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,345.0 | 250.0 | 9.38× faster |
| clip | 3 elements | 1,303.1 | 138.1 | 9.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| fabs | 1,024 elements | 2,146.0 | 222.0 | 9.67× faster |
| interp.periodic | 3 elements | 5,574.0 | 571.5 | 9.75× faster |
| 3D vector distance | pre-existing rows | 1,038.1 | 105.8 | 9.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| 2D vector distance | pre-existing rows | 1,073.8 | 106.6 | 10.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.1 | 320.0 | 10.16× faster |
| distance | 3 elements | 1,036.7 | 101.7 | 10.19× faster |
| Output reuse: mean | 8 × 3, float64 | 2,365.0 | 230.0 | 10.28× faster |
| Output reuse: all | 512 × 3, float64 | 5,040.0 | 490.0 | 10.29× faster |
| roll | 1,024 elements | 4,757.0 | 462.0 | 10.30× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| all | 3 elements | 1,128.1 | 109.0 | 10.35× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 190.0 | 10.58× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,912.0 | 1,867.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,390.0 | 760.0 | 11.04× faster |
| mean | 3 elements | 1,673.0 | 147.5 | 11.34× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,725.0 | 1,650.0 | 11.35× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,050.0 | 600.0 | 11.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,050.0 | 600.0 | 11.75× faster |
| nansum | 3 elements, finite/NaN | 2,470.5 | 210.0 | 11.76× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.1 | 440.0 | 12.57× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,790.0 | 220.0 | 12.68× faster |
| 3D vector normalization | pre-existing rows | 1,171.5 | 92.3 | 12.69× faster |
| 2D vector normalization | pre-existing rows | 1,168.2 | 91.9 | 12.71× faster |
| Output reuse: var | 8 × 3, float64 | 5,255.0 | 410.0 | 12.82× faster |
| linalg.det | 3 × 3 | 1,500.8 | 116.5 | 12.88× faster |
| normalize | 3 elements | 1,143.8 | 88.4 | 12.94× faster |
| determinant | 3 × 3 | 1,500.5 | 115.2 | 13.03× faster |
| random.randint | 3 elements | 2,688.0 | 200.0 | 13.44× faster |
| unique: return counts | 8 elements | 5,070.0 | 370.0 | 13.70× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,710.1 | 2,220.0 | 13.83× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,710.1 | 2,130.0 | 13.95× faster |
| argwhere | 3 elements | 1,607.9 | 112.8 | 14.25× faster |
| linspace | 3 elements | 2,604.3 | 182.3 | 14.29× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,745.0 | 1,940.0 | 14.30× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,630.0 | 2,125.0 | 14.41× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,995.1 | 1,925.0 | 14.54× faster |
| Arguments: unique equal nan | 8 elements | 5,285.0 | 360.0 | 14.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,810.0 | 530.0 | 14.74× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,170.1 | 2,105.0 | 14.81× faster |
| roll | 3 elements | 4,449.5 | 299.0 | 14.88× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,380.1 | 1,900.0 | 14.94× faster |
| nanmax | 3 elements, finite/NaN | 1,652.0 | 109.5 | 15.09× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,655.1 | 1,890.0 | 15.16× faster |
| Array protocol: contains | 3 int64 elements | 1,013.6 | 65.6 | 15.45× faster |
| Arguments: std correction | 8 × 3, float64 | 5,650.0 | 360.0 | 15.69× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,710.0 | 360.0 | 15.86× faster |
| nanmin | 3 elements, finite/NaN | 1,705.5 | 106.0 | 16.09× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,030.0 | 370.0 | 16.30× faster |
| Arguments: var correction | 8 × 3, float64 | 5,680.0 | 340.0 | 16.71× faster |
| Arguments: unique options | 8 elements | 9,295.0 | 540.0 | 17.21× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,795.1 | 1,420.0 | 18.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,235.1 | 1,495.0 | 18.22× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,855.1 | 1,470.0 | 18.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,920.0 | 320.0 | 18.50× faster |
| tile | 3 elements | 2,539.0 | 137.0 | 18.53× faster |
| unique: return index, return counts, return inverse | 8 elements | 10,620.0 | 565.0 | 18.80× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,655.0 | 300.0 | 18.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,210.1 | 1,390.0 | 19.58× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,080.0 | 850.0 | 20.09× faster |
| std | 3 elements | 5,155.5 | 209.0 | 24.67× faster |
| unique | 3 elements | 5,000.0 | 199.1 | 25.11× faster |
| unique: axis=0, return counts | 512 × 2 | 143,060.4 | 4,525.0 | 31.62× faster |
| unique: axis=0, return index | 8 × 2 | 15,915.0 | 490.0 | 32.48× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,395.0 | 620.0 | 32.90× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,780.4 | 4,520.0 | 33.36× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,345.1 | 655.0 | 35.64× faster |
| unique: axis=0, return index | 512 × 2 | 140,980.3 | 3,850.0 | 36.62× faster |
| unique: axis=0, return counts | 8 × 2 | 19,230.1 | 520.0 | 36.98× faster |
| isclose | 3 elements | 9,208.0 | 243.5 | 37.82× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,925.3 | 4,990.0 | 38.46× faster |
| allclose | 3 elements | 9,468.0 | 142.0 | 66.68× faster |
| cross | 3 elements | 10,991.0 | 92.2 | 119.21× faster |
| Array protocol: repr | 3 int64 elements | 13,554.0 | 106.8 | 126.91× faster |
| 3D vector cross product | pre-existing rows | 11,875.5 | 91.4 | 129.93× faster |
| coplanar | 4 points | 13,492.0 | 51.0 | 264.55× faster |
| coplanar | 1,024 points | 702,031.0 | 979.0 | 717.09× faster |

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
