# nvarray full benchmark (aarch64, linux)

**2026-12-16 02:05 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.34× faster** · Average nvarray vs NumPy: **3.96× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 74.0 | 1.11× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 69.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 69.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 68.0 | 1.03× slower |
| Array method: tolist **NumPy wins** | 3 elements | 132.3 | 132.5 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Array protocol: len | 3 int64 elements | 56.4 | 54.5 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 221.7 | 214.2 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,995.0 | 83,976.5 | 1.05× faster |
| Array method: tolist | 1,024 elements | 17,124.5 | 15,913.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,936.0 | 71,114.5 | 1.08× faster |
| Array method: tobytes | 3 elements | 102.0 | 93.4 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,148.5 | 64,521.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,361.5 | 50,603.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,220.1 | 1,071.2 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,414.6 | 1,226.2 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 286.2 | 246.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.5 | 191.0 | 1.16× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 500.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 187.5 | 154.5 | 1.21× faster |
| zeros | 1,024 elements | 200.1 | 164.2 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 5,690.0 | 1.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,055.0 | 10,640.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 111.9 | 90.7 | 1.23× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 153.0 | 124.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 165.7 | 133.4 | 1.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,020.0 | 10,440.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,696.0 | 1,347.5 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 1,015.0 | 1.26× faster |
| Array method: ravel | 3 elements | 111.1 | 88.0 | 1.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,230.0 | 10,440.0 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 630.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,200.0 | 1.27× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| Array method: transpose | 3 elements | 200.0 | 155.5 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| nvarray | 3 elements | 128.7 | 97.7 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 235.0 | 1.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,200.0 | 1.32× faster |
| maximum | 1,024 elements | 438.0 | 330.9 | 1.32× faster |
| true divide | 1,024 elements | 480.9 | 361.6 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| minimum | 1,024 elements | 456.4 | 341.7 | 1.34× faster |
| unique | 1,024 elements | 8,197.4 | 6,134.1 | 1.34× faster |
| empty | 1,024 elements | 149.7 | 111.9 | 1.34× faster |
| Output reuse: isfinite | 512 × 3, float64 | 455.0 | 340.0 | 1.34× faster |
| divide | 1,024 elements | 454.7 | 338.6 | 1.34× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| arange | 1,024 elements | 626.7 | 460.2 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| nvarray | 1,024 elements | 200.8 | 146.5 | 1.37× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,570.0 | 2,600.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,472.0 | 1,068.7 | 1.38× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 225.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 500.0 | 1.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 340.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| add | 1,024 elements | 434.3 | 312.5 | 1.39× faster |
| fromiter | 1,024 elements | 13,457.0 | 9,652.5 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| random.seed | seed value | 1,333.0 | 951.5 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,950.0 | 2,100.0 | 1.40× faster |
| zeros | 3 elements | 128.7 | 91.6 | 1.41× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,170.0 | 830.0 | 1.41× faster |
| count nonzero | 1,024 elements | 510.5 | 362.0 | 1.41× faster |
| empty | 3 elements | 123.5 | 87.3 | 1.41× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| logical xor | 1,024 elements | 853.1 | 600.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,600.0 | 1.42× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| Output reuse: log1p | 8 × 3, float64 | 385.0 | 270.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 490.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 6,600.0 | 1.43× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 390.0 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,192.8 | 826.2 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.0 | 630.0 | 1.44× faster |
| concatenate | 1,024 elements | 685.5 | 473.5 | 1.45× faster |
| atleast 1d | 3 elements | 202.5 | 139.5 | 1.45× faster |
| operator.floordiv | 1,024 elements | 1,202.3 | 821.5 | 1.46× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 430.0 | 1.47× faster |
| Array method: reshape | 3 elements | 166.2 | 113.3 | 1.47× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,490.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 635.0 | 430.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 270.0 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 445.0 | 300.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,771.9 | 1,866.0 | 1.49× faster |
| integer greater equal | 1,024 elements, int64 | 409.8 | 275.7 | 1.49× faster |
| integer equal | 1,024 elements, int64 | 399.8 | 268.9 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| flip | 1,024 elements | 369.5 | 247.5 | 1.49× faster |
| isinf | 1,024 elements | 361.5 | 242.0 | 1.49× faster |
| squeeze | 1 × 3 | 245.0 | 164.0 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,350.0 | 900.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 330.0 | 220.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 200.0 | 1.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,860.0 | 5,240.0 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 3,865.0 | 1.50× faster |
| random.rand | 1,024 elements | 3,832.0 | 2,549.0 | 1.50× faster |
| isnan | 1,024 elements | 365.0 | 242.0 | 1.51× faster |
| floor divide | 1,024 elements | 4,878.1 | 3,232.8 | 1.51× faster |
| mod | 1,024 elements | 5,273.1 | 3,494.4 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,795.0 | 3,840.0 | 1.51× faster |
| Arguments: take clip | 512 × 3, float64 | 1,950.0 | 1,290.0 | 1.51× faster |
| operator.divmod | 1,024 elements | 1,938.4 | 1,279.7 | 1.51× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,700.0 | 1.52× faster |
| Array method: copy | 1,024 elements | 306.6 | 202.3 | 1.52× faster |
| array | 3 elements | 224.5 | 148.1 | 1.52× faster |
| mod | 3 elements | 262.4 | 173.0 | 1.52× faster |
| float64 | scalar 3 | 123.0 | 81.0 | 1.52× faster |
| float64 | scalar 1,024 | 123.0 | 81.0 | 1.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 395.0 | 1.52× faster |
| flip | 3 elements | 372.5 | 245.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,679.9 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 1,985.1 | 1,300.5 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,637.9 | 1,071.2 | 1.53× faster |
| integer less | 1,024 elements, int64 | 396.8 | 259.2 | 1.53× faster |
| remainder | 3 elements | 262.7 | 171.5 | 1.53× faster |
| greater | 1,024 elements | 402.2 | 262.4 | 1.53× faster |
| Array method: flatten | 3 elements | 173.1 | 112.9 | 1.53× faster |
| multiply | 1,024 elements | 455.7 | 297.2 | 1.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 6,000.0 | 1.53× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| integer remainder | 1,024 elements, int64 | 1,643.1 | 1,071.4 | 1.53× faster |
| sqrt | 1,024 elements | 607.6 | 395.8 | 1.54× faster |
| radians | 3 elements | 224.2 | 146.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,400.0 | 1.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 650.0 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 398.1 | 258.3 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 6,000.0 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 2,300.0 | 1.54× faster |
| pow | 3 elements | 259.0 | 167.7 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.0 | 550.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| Array method: flatten | 1,024 elements | 324.1 | 209.7 | 1.55× faster |
| greater equal | 1,024 elements | 425.2 | 275.1 | 1.55× faster |
| sqrt out | 512 elements | 480.0 | 310.0 | 1.55× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,651.6 | 1,066.5 | 1.55× faster |
| iterable | 3 elements | 115.5 | 74.5 | 1.55× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 6,050.0 | 1.55× faster |
| power | 1,024 elements | 6,800.7 | 4,376.3 | 1.55× faster |
| power | 3 elements | 257.2 | 165.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| Array method: astype | 1,024 elements | 475.4 | 305.4 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| less equal | 1,024 elements | 406.4 | 259.8 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| arctan | 1,024 elements | 3,561.5 | 2,274.5 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 530.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 6,000.0 | 1.57× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 600.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| equal | 1,024 elements | 404.0 | 257.7 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,265.0 | 3,340.0 | 1.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.0 | 520.0 | 1.58× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| var | 3 elements | 4,825.5 | 3,056.0 | 1.58× faster |
| var | 1,024 elements | 5,660.5 | 3,582.5 | 1.58× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 810.0 | 1.58× faster |
| subtract | 3 elements | 243.2 | 153.9 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 418.5 | 264.8 | 1.58× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| iterable | 1,024 elements | 117.0 | 74.0 | 1.58× faster |
| deg2rad | 3 elements | 220.8 | 139.5 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,000.0 | 1.58× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| concatenate | 3 elements | 425.0 | 268.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| less | 1,024 elements | 409.6 | 257.7 | 1.59× faster |
| rad2deg | 3 elements | 220.0 | 138.3 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| integer operator.subtract | 1,024 elements, int64 | 482.2 | 301.6 | 1.60× faster |
| add | 3 elements | 243.1 | 152.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Array method: copy | 3 elements | 172.1 | 107.4 | 1.60× faster |
| Array method: all | 1,024 elements | 782.7 | 487.4 | 1.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 7,900.0 | 1.61× faster |
| integer operator.less equal | 1,024 elements, int64 | 419.0 | 260.4 | 1.61× faster |
| multiply | 3 elements | 262.4 | 163.0 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 417.3 | 259.2 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 418.6 | 259.7 | 1.61× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 310.0 | 1.61× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 520.0 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 840.0 | 520.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 480.0 | 1.62× faster |
| fmax | 1,024 elements | 444.5 | 273.5 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 495.4 | 304.1 | 1.63× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| integer operator.less | 1,024 elements, int64 | 423.3 | 259.3 | 1.63× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| bitwise and | 1,024 elements | 469.8 | 287.4 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 608.0 | 371.1 | 1.64× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.1 | 360.0 | 1.64× faster |
| Output reuse: sqrt | 8 × 3, float64 | 295.1 | 180.0 | 1.64× faster |
| Output reuse: round | 512 × 3, float64 | 985.0 | 600.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 310.0 | 1.65× faster |
| floor divide | 3 elements | 252.0 | 153.1 | 1.65× faster |
| round.decimals | 1,024 elements | 2,190.0 | 1,327.5 | 1.65× faster |
| degrees | 3 elements | 229.8 | 139.2 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| bincount | 3 elements | 242.0 | 146.5 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,500.0 | 1.65× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,910.0 | 4,170.0 | 1.66× faster |
| pow | 1,024 elements | 7,187.5 | 4,332.3 | 1.66× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| indices | 32 × 32 | 2,408.5 | 1,446.5 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| prod | 1,024 elements | 2,199.0 | 1,318.0 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,340.1 | 9,190.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 437.8 | 262.2 | 1.67× faster |
| take | 1,024 elements | 1,351.5 | 807.5 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 920.0 | 1.67× faster |
| around.decimals | 1,024 elements | 2,136.0 | 1,276.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 215.0 | 1.67× faster |
| fmin | 1,024 elements | 450.5 | 268.5 | 1.68× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.3 | 157.8 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| arcsinh | 1,024 elements | 6,851.0 | 4,064.0 | 1.69× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 640.0 | 1.69× faster |
| arcsin | 1,024 elements | 4,097.0 | 2,427.5 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 434.7 | 257.4 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,200.0 | 1.69× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,200.0 | 1.69× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 295.0 | 1.69× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,950.0 | 1.69× faster |
| remainder | 1,024 elements | 5,059.6 | 2,985.0 | 1.70× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| operator.xor | 1,024 elements | 489.2 | 288.4 | 1.70× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 560.0 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,628.0 | 1,547.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 375.0 | 220.0 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 170.0 | 1.71× faster |
| logical and | 1,024 elements | 751.0 | 440.2 | 1.71× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,235.1 | 3,060.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| not equal | 1,024 elements | 447.5 | 260.8 | 1.72× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 3,075.0 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 522.7 | 303.7 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| bitwise xor | 1,024 elements | 499.3 | 289.3 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| operator.left shift | 1,024 elements | 527.0 | 305.1 | 1.73× faster |
| repeat | 1,024 elements | 1,911.5 | 1,106.5 | 1.73× faster |
| integer maximum | 1,024 elements, int64 | 425.3 | 246.1 | 1.73× faster |
| signbit | 1,024 elements | 330.5 | 191.0 | 1.73× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,215.1 | 1,280.0 | 1.73× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.1 | 127.0 | 1.73× faster |
| right shift | 1,024 elements | 551.5 | 318.0 | 1.73× faster |
| log | 1,024 elements | 3,649.5 | 2,103.0 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| subtract | 1,024 elements | 435.6 | 250.8 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 2,900.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| isfinite | 1,024 elements | 360.0 | 206.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 1,120.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 430.7 | 245.7 | 1.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 790.0 | 450.0 | 1.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,600.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,150.0 | 5,200.0 | 1.76× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.9 | 259.6 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 658.7 | 374.2 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,491.7 | 2,550.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| fabs | 3 elements | 232.0 | 131.5 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 510.0 | 1.76× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 530.0 | 1.77× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 310.1 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 517.2 | 291.2 | 1.78× faster |
| log2 | 1,024 elements | 3,651.5 | 2,055.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,350.0 | 1.78× faster |
| ceil | 1,024 elements | 389.0 | 218.0 | 1.78× faster |
| integer subtract | 3 elements, int64 | 244.2 | 136.8 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 103.0 | 1.79× faster |
| ndim | 3 elements | 160.0 | 89.5 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| trunc | 3 elements | 253.0 | 141.0 | 1.79× faster |
| fmin.different | 1,024 elements | 418.5 | 233.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| fromiter | 3 elements | 431.5 | 239.5 | 1.80× faster |
| integer add | 1,024 elements, int64 | 464.2 | 257.5 | 1.80× faster |
| frombuffer.writable | 3 elements | 187.0 | 103.5 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 3,070.0 | 1.81× faster |
| logical or | 1,024 elements | 784.6 | 432.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| square | 3 elements | 235.0 | 129.0 | 1.82× faster |
| left shift | 1,024 elements | 551.8 | 302.8 | 1.82× faster |
| divide | 3 elements | 235.7 | 129.3 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| ndim | 1,024 elements | 168.0 | 92.0 | 1.83× faster |
| arctan2 | 3 elements | 270.4 | 147.9 | 1.83× faster |
| trunc | 1,024 elements | 412.5 | 225.5 | 1.83× faster |
| vecdot | 1,024 elements | 869.0 | 474.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 3,560.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,250.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| logical or | 3 elements | 248.6 | 134.8 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 6,100.0 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,150.0 | 1.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| fmin | 3 elements | 266.0 | 144.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| bitwise or | 1,024 elements | 534.4 | 289.0 | 1.85× faster |
| 3D vector subtraction | pre-existing rows | 278.6 | 150.6 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,140.0 | 1.85× faster |
| integer operator.power | 1,024 elements, int64 | 1,507.7 | 814.6 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 6,050.0 | 1.85× faster |
| random.uniform | 1,024 elements | 4,812.0 | 2,597.0 | 1.85× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,100.0 | 5,989.9 | 1.85× faster |
| floor | 1,024 elements | 385.2 | 207.5 | 1.86× faster |
| unique: return counts | 512 elements | 7,140.0 | 3,845.0 | 1.86× faster |
| integer divmod | 3 elements, int64 | 562.7 | 303.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| copysign | 3 elements | 260.0 | 140.0 | 1.86× faster |
| 2D vector subtraction | pre-existing rows | 276.6 | 148.9 | 1.86× faster |
| abs | 1,024 elements | 373.7 | 200.7 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,450.0 | 1.86× faster |
| integer multiply | 3 elements, int64 | 240.3 | 129.0 | 1.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 660.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,900.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 278.4 | 149.3 | 1.86× faster |
| operator.right shift | 1,024 elements | 592.8 | 317.8 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| operator.divmod | 3 elements | 567.7 | 304.1 | 1.87× faster |
| integer add | 3 elements, int64 | 243.1 | 130.2 | 1.87× faster |
| 3D vector addition | pre-existing rows | 278.1 | 148.7 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,600.0 | 6,200.0 | 1.87× faster |
| arange | 3 elements | 281.9 | 150.6 | 1.87× faster |
| integer negative | 1,024 elements, int64 | 357.3 | 190.7 | 1.87× faster |
| rint | 1,024 elements | 387.0 | 206.5 | 1.87× faster |
| logical xor | 3 elements | 246.3 | 131.4 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 6,400.0 | 1.88× faster |
| square | 1,024 elements | 406.0 | 216.5 | 1.88× faster |
| sinh | 3 elements | 251.5 | 134.0 | 1.88× faster |
| fmax | 3 elements | 270.5 | 144.0 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.4 | 149.1 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,100.0 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,920.1 | 4,200.0 | 1.89× faster |
| arcsinh | 3 elements | 255.0 | 135.0 | 1.89× faster |
| floor | 3 elements | 215.7 | 114.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,100.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| Output reuse: greater | 512 × 3, float64 | 645.1 | 340.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,900.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| Array method: min | 1,024 elements | 444.1 | 233.5 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 1,225.1 | 643.5 | 1.90× faster |
| integer true divide | 1,024 elements, int64 | 1,224.4 | 642.1 | 1.91× faster |
| Array method: max | 1,024 elements | 450.6 | 236.1 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| true divide | 3 elements | 251.7 | 131.4 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,950.0 | 5,700.0 | 1.92× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,600.0 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,493.7 | 775.5 | 1.93× faster |
| logical not | 1,024 elements | 671.5 | 348.6 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 1,492.8 | 772.6 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: clip | 512 × 3, float64 | 1,895.0 | 980.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 6,200.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 520.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,250.0 | 6,300.0 | 1.94× faster |
| rint | 3 elements | 233.5 | 120.0 | 1.95× faster |
| copy | 1,024 elements | 482.0 | 247.5 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 5,950.0 | 1.95× faster |
| log1p | 1,024 elements | 4,970.5 | 2,533.5 | 1.96× faster |
| log10 | 3 elements | 244.5 | 124.5 | 1.96× faster |
| absolute | 1,024 elements | 378.6 | 192.7 | 1.96× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,950.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,500.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 6,100.0 | 1.97× faster |
| Array method: astype | 3 elements | 223.9 | 113.8 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 493.7 | 249.8 | 1.98× faster |
| Output reuse: fmin | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| linalg.norm | 1,024 elements | 1,185.7 | 599.3 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,500.0 | 1.98× faster |
| minimum | 3 elements | 253.9 | 127.9 | 1.99× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,490.0 | 750.0 | 1.99× faster |
| where(condition): 1d | 512 elements | 1,135.0 | 570.0 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,550.0 | 5,800.0 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 239.5 | 120.2 | 1.99× faster |
| atleast 2d | 1,024 elements | 396.0 | 198.5 | 1.99× faster |
| signbit | 3 elements | 232.5 | 116.5 | 2.00× faster |
| integer less equal | 3 elements, int64 | 242.2 | 121.3 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| ceil | 3 elements | 229.5 | 114.7 | 2.00× faster |
| log1p | 3 elements | 244.5 | 122.0 | 2.00× faster |
| maximum | 3 elements | 255.8 | 127.6 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,881.3 | 1,935.9 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,450.0 | 6,200.0 | 2.01× faster |
| normalize | 1,024 elements | 1,869.0 | 929.9 | 2.01× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,284.8 | 639.2 | 2.01× faster |
| integer power | 3 elements, int64 | 240.1 | 119.4 | 2.01× faster |
| expm1 | 3 elements | 242.5 | 120.5 | 2.01× faster |
| empty like | 3 elements | 217.0 | 107.5 | 2.02× faster |
| right shift | 3 elements | 245.9 | 121.8 | 2.02× faster |
| sign | 1,024 elements | 696.9 | 344.7 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| bitwise or | 3 elements | 240.6 | 118.5 | 2.03× faster |
| integer pow | 3 elements, int64 | 241.4 | 118.8 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| bitwise and | 3 elements | 241.8 | 118.7 | 2.04× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| less equal | 3 elements | 250.4 | 122.8 | 2.04× faster |
| logical and | 3 elements | 247.4 | 121.2 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| positive | 3 elements | 215.7 | 105.6 | 2.04× faster |
| Output reuse: fmax | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| log | 3 elements | 240.5 | 117.5 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| sin | 3 elements | 218.0 | 106.4 | 2.05× faster |
| exp | 1,024 elements | 3,208.5 | 1,565.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 200.0 | 2.05× faster |
| arccos | 3 elements | 218.5 | 106.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| arcsin | 3 elements | 245.5 | 119.5 | 2.05× faster |
| cos | 3 elements | 229.5 | 111.7 | 2.05× faster |
| integer operator.multiply | 3 elements, int64 | 263.8 | 128.1 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 330.0 | 2.06× faster |
| integer mod | 3 elements, int64 | 242.9 | 117.8 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| isnan | 3 elements | 242.5 | 117.5 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 6,100.0 | 2.07× faster |
| log2 | 3 elements | 244.0 | 118.0 | 2.07× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,350.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,800.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 290.0 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.0 | 182.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| integer remainder | 3 elements, int64 | 253.4 | 122.2 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,500.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| arctan | 3 elements | 241.0 | 116.0 | 2.08× faster |
| atleast 2d | 3 elements | 547.5 | 263.5 | 2.08× faster |
| integer operator.negative | 1,024 elements, int64 | 405.4 | 195.1 | 2.08× faster |
| negative | 1,024 elements | 394.1 | 189.5 | 2.08× faster |
| left shift | 3 elements | 261.9 | 125.8 | 2.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.0 | 3,710.0 | 2.08× faster |
| tan | 1,024 elements | 4,358.2 | 2,090.8 | 2.08× faster |
| diagonal | 1 × 3 | 530.0 | 254.0 | 2.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,920.0 | 920.0 | 2.09× faster |
| bitwise xor | 3 elements | 248.1 | 118.7 | 2.09× faster |
| integer less | 3 elements, int64 | 241.9 | 115.7 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,350.0 | 5,900.0 | 2.09× faster |
| integer greater | 3 elements, int64 | 243.1 | 116.1 | 2.09× faster |
| isfinite | 3 elements | 244.0 | 116.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| less | 3 elements | 248.5 | 118.4 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| integer not equal | 3 elements, int64 | 243.1 | 115.5 | 2.10× faster |
| integer operator.add | 3 elements, int64 | 264.6 | 125.7 | 2.11× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,550.0 | 2.11× faster |
| isinf | 3 elements | 242.5 | 115.0 | 2.11× faster |
| hypot | 3 elements | 271.6 | 128.7 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| exp | 3 elements | 246.0 | 116.5 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 245.1 | 115.7 | 2.12× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 5,900.0 | 2.12× faster |
| integer equal | 3 elements, int64 | 246.6 | 116.2 | 2.12× faster |
| expm1 | 1,024 elements | 3,891.0 | 1,832.5 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,085.0 | 510.0 | 2.13× faster |
| bitwise invert | 3 elements | 212.1 | 99.6 | 2.13× faster |
| integer positive | 1,024 elements, int64 | 439.6 | 206.4 | 2.13× faster |
| greater | 3 elements | 263.5 | 123.7 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| fmin.different | 3 elements | 240.0 | 112.5 | 2.13× faster |
| not equal | 3 elements | 259.2 | 121.4 | 2.14× faster |
| diagonal | 32 × 32 | 536.0 | 251.0 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 1,800.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| bitwise not | 3 elements | 224.8 | 105.0 | 2.14× faster |
| copy | 3 elements | 315.0 | 147.0 | 2.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 690.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 257.4 | 120.0 | 2.15× faster |
| equal | 3 elements | 246.4 | 114.7 | 2.15× faster |
| isscalar | 3 elements | 532.0 | 247.5 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 1,000.0 | 2.15× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| size | 1,024 elements | 207.5 | 96.5 | 2.15× faster |
| invert | 3 elements | 227.4 | 105.6 | 2.15× faster |
| empty like | 1,024 elements | 231.5 | 107.5 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,500.0 | 2.16× faster |
| size | 3 elements | 207.0 | 96.0 | 2.16× faster |
| sqrt | 3 elements | 210.0 | 97.3 | 2.16× faster |
| integer positive | 3 elements, int64 | 217.0 | 100.4 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| integer negative | 3 elements, int64 | 213.1 | 98.3 | 2.17× faster |
| sign | 3 elements | 219.7 | 101.3 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 272.0 | 125.3 | 2.17× faster |
| frombuffer | 3 elements | 220.5 | 101.5 | 2.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,850.0 | 1,310.0 | 2.18× faster |
| squeeze | 1 × 16 × 64 | 246.0 | 113.0 | 2.18× faster |
| frombuffer | 1,024 elements | 221.0 | 101.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,500.0 | 2.18× faster |
| greater equal | 3 elements | 265.9 | 121.8 | 2.18× faster |
| integer operator.equal | 3 elements, int64 | 264.6 | 121.2 | 2.18× faster |
| logical not | 3 elements | 218.5 | 99.9 | 2.19× faster |
| operator.floordiv | 3 elements | 260.0 | 118.7 | 2.19× faster |
| 2D vector component-wise division | pre-existing rows | 272.5 | 124.4 | 2.19× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 470.0 | 2.19× faster |
| tan | 3 elements | 231.7 | 105.5 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer operator.bitwise or | 3 elements, int64 | 278.4 | 126.3 | 2.20× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 5,800.0 | 2.21× faster |
| Output reuse: take | 512 × 3, float64 | 2,175.0 | 985.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,050.0 | 5,000.0 | 2.21× faster |
| integer operator.subtract | 3 elements, int64 | 278.4 | 125.9 | 2.21× faster |
| Output reuse: power | 512 × 3, float64 | 10,665.0 | 4,820.0 | 2.21× faster |
| 2D vector absolute value | pre-existing rows | 216.0 | 97.4 | 2.22× faster |
| column stack | 1,024 elements | 1,723.5 | 776.5 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,350.0 | 6,000.0 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 690.0 | 310.0 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 280.7 | 125.9 | 2.23× faster |
| integer maximum | 3 elements, int64 | 244.1 | 109.3 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,050.0 | 4,500.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,700.0 | 2.23× faster |
| operator.right shift | 3 elements | 280.1 | 125.2 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 330.0 | 2.24× faster |
| abs | 3 elements | 218.0 | 97.2 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,100.0 | 490.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,450.0 | 4,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,720.0 | 2.26× faster |
| integer operator.greater equal | 3 elements, int64 | 263.9 | 116.9 | 2.26× faster |
| integer operator.less | 3 elements, int64 | 263.0 | 116.4 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer absolute | 3 elements, int64 | 216.7 | 95.7 | 2.26× faster |
| integer operator.not equal | 3 elements, int64 | 265.4 | 117.1 | 2.27× faster |
| operator.xor | 3 elements | 269.7 | 118.9 | 2.27× faster |
| full | 1,024 elements | 742.5 | 327.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,700.0 | 2.28× faster |
| operator.left shift | 3 elements | 274.5 | 120.5 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 3,200.0 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,410.0 | 2.29× faster |
| copysign | 1,024 elements | 705.0 | 308.0 | 2.29× faster |
| bitwise invert | 1,024 elements | 447.8 | 195.6 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| bitwise not | 1,024 elements | 464.9 | 203.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,900.0 | 1,260.0 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 266.6 | 115.7 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| invert | 1,024 elements | 444.5 | 192.3 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer minimum | 3 elements, int64 | 252.8 | 109.3 | 2.31× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,500.0 | 5,400.0 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| Array method: min | 3 elements | 356.4 | 152.9 | 2.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| integer operator.less equal | 3 elements, int64 | 282.0 | 120.8 | 2.33× faster |
| interp.periodic | 1,024 elements | 25,928.0 | 11,083.5 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 439.9 | 187.9 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 217.1 | 92.7 | 2.34× faster |
| integer operator.remainder | 3 elements, int64 | 276.2 | 117.8 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 441.2 | 188.1 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| negative | 3 elements | 218.6 | 93.1 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 2,000.0 | 2.35× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,270.0 | 540.0 | 2.35× faster |
| integer operator.absolute | 1,024 elements, int64 | 463.6 | 197.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 550.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,719.9 | 2.37× faster |
| arccos | 1,024 elements | 4,290.3 | 1,810.9 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 231.7 | 97.7 | 2.37× faster |
| Output reuse: stack | 512 × 3, float64 | 5,005.0 | 2,110.0 | 2.37× faster |
| integer operator.positive | 3 elements, int64 | 233.2 | 98.2 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,605.0 | 3,200.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 457.3 | 192.2 | 2.38× faster |
| hypot | 1,024 elements | 4,371.4 | 1,834.9 | 2.38× faster |
| Array method: max | 3 elements | 360.2 | 151.1 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 640.0 | 2.39× faster |
| result type | 3 elements | 164.7 | 68.8 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| result type | 1,024 elements | 164.8 | 68.8 | 2.40× faster |
| integer abs | 3 elements, int64 | 229.5 | 95.8 | 2.40× faster |
| 2D vector unary plus | pre-existing rows | 245.2 | 102.2 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D vector negation | pre-existing rows | 237.4 | 98.7 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,100.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 1,475.0 | 2.41× faster |
| vstack | 1,024 elements | 1,614.0 | 668.5 | 2.41× faster |
| integer operator.absolute | 3 elements, int64 | 231.1 | 95.7 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| log10 | 1,024 elements | 5,297.0 | 2,190.0 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,010.0 | 830.0 | 2.42× faster |
| divmod | 1,024 elements | 5,192.6 | 2,140.2 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 650.0 | 2.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,205.0 | 495.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,800.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| absolute | 3 elements | 229.6 | 94.1 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,350.0 | 3,000.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,250.0 | 5,000.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,635.0 | 4,730.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 3,240.0 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 970.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,900.0 | 2.47× faster |
| integer operator.negative | 3 elements, int64 | 246.8 | 99.9 | 2.47× faster |
| integer operator.invert | 1,024 elements, int64 | 479.5 | 194.0 | 2.47× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,115.0 | 450.0 | 2.48× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 6,500.0 | 2.49× faster |
| 3D vector unary plus | pre-existing rows | 245.5 | 98.2 | 2.50× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,200.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| cos | 1,024 elements | 4,251.4 | 1,700.1 | 2.50× faster |
| searchsorted | 1,024 elements | 9,420.0 | 3,759.5 | 2.51× faster |
| 3D vector negation | pre-existing rows | 250.2 | 99.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,650.0 | 5,000.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,700.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| unravel index | 3 elements | 508.0 | 197.5 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,350.0 | 1,300.0 | 2.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| column stack | 3 elements | 1,109.5 | 428.5 | 2.59× faster |
| bool | scalar 3 | 185.5 | 71.5 | 2.59× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| shape | 1,024 elements | 182.0 | 70.0 | 2.60× faster |
| Array method: prod | 3 elements | 451.5 | 173.5 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,300.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,450.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| Arguments: unique equal nan | 512 elements | 6,910.0 | 2,640.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 475.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,250.0 | 2.64× faster |
| shape | 3 elements | 183.5 | 69.5 | 2.64× faster |
| bool | scalar 1,024 | 187.5 | 71.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,150.0 | 4,600.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,740.0 | 1,410.0 | 2.65× faster |
| diag | 32 elements | 965.0 | 363.0 | 2.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 820.0 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 690.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,050.0 | 6,370.0 | 2.68× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| around.decimals | 3 elements | 1,607.5 | 597.5 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 680.0 | 2.69× faster |
| array equiv | 1,024 elements | 1,275.0 | 473.5 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 840.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,550.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,400.0 | 2.70× faster |
| sin out | 512 elements | 2,245.0 | 830.0 | 2.70× faster |
| reshape | 1,024 elements | 527.5 | 195.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,800.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 800.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| round.decimals | 3 elements | 1,613.0 | 590.5 | 2.73× faster |
| sinh | 1,024 elements | 6,879.5 | 2,518.0 | 2.73× faster |
| atleast 1d | 1,024 elements | 378.5 | 138.5 | 2.73× faster |
| nonzero | 3 elements | 415.5 | 152.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,140.0 | 2.73× faster |
| unravel index | 1,024 elements | 1,974.5 | 722.0 | 2.73× faster |
| ones | 1,024 elements | 778.2 | 283.8 | 2.74× faster |
| vstack | 3 elements | 1,248.0 | 454.5 | 2.75× faster |
| isscalar | 1,024 elements | 673.0 | 245.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: left shift | 8 × 3, int64 | 495.0 | 180.0 | 2.75× faster |
| array equal | 1,024 elements | 1,078.0 | 392.0 | 2.75× faster |
| sin | 1,024 elements | 3,912.3 | 1,422.0 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 815.0 | 295.0 | 2.76× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 371.9 | 133.7 | 2.78× faster |
| divmod | 3 elements | 547.3 | 196.7 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 289.5 | 104.0 | 2.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,950.0 | 700.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,392.5 | 3,012.6 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,050.0 | 5,400.0 | 2.79× faster |
| diag | 3 elements | 736.0 | 263.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,250.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.0 | 600.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,300.0 | 2.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,405.0 | 500.0 | 2.81× faster |
| nanmax | 1,024 elements, finite/NaN | 1,728.5 | 615.0 | 2.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 295.0 | 2.81× faster |
| full like | 1,024 elements | 843.0 | 299.0 | 2.82× faster |
| eye | 32 × 32 | 1,007.5 | 357.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 5,300.0 | 2.85× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,905.0 | 1,720.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,200.0 | 2.87× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,155.0 | 1,450.0 | 2.87× faster |
| stack | 1,024 elements | 1,778.4 | 620.5 | 2.87× faster |
| count nonzero | 3 elements | 221.0 | 77.0 | 2.87× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.1 | 3,569.9 | 2.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,250.0 | 2.88× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 170.0 | 2.88× faster |
| Array method: sum | 1,024 elements | 513.0 | 177.7 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,350.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| Array method: any | 3 elements | 730.0 | 252.0 | 2.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| transpose | 16 × 64 | 327.0 | 112.5 | 2.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,786.0 | 614.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| outer | 1,024 elements | 6,581.0 | 2,260.5 | 2.91× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 2,600.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 5,400.0 | 2.94× faster |
| array equiv | 3 elements | 1,011.5 | 343.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 770.0 | 2.95× faster |
| Arguments: interp period | 512 elements | 9,380.0 | 3,180.1 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,300.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| transpose | 1 × 3 | 336.0 | 112.0 | 3.00× faster |
| Array protocol: iter | 3 int64 elements | 483.2 | 160.6 | 3.01× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,250.0 | 3.02× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,595.0 | 1,515.0 | 3.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| eye | 2 × 2 | 751.0 | 246.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| all | 1,024 elements | 1,391.4 | 456.0 | 3.05× faster |
| intp | scalar 3 | 216.0 | 70.5 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,250.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 2,000.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 685.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,220.0 | 720.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| intp | scalar 1,024 | 216.5 | 70.0 | 3.09× faster |
| isneginf | 1,024 elements | 1,089.0 | 352.0 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 4,800.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,050.0 | 1,300.0 | 3.12× faster |
| positive | 1,024 elements | 641.3 | 205.3 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 4,900.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,850.0 | 590.0 | 3.14× faster |
| int64 | scalar 1,024 | 219.5 | 70.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| random.randint | 1,024 elements | 8,786.0 | 2,799.5 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 460.0 | 3.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,150.0 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,720.0 | 4,965.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 4,700.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| trace | 32 × 32 | 751.0 | 236.0 | 3.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 600.0 | 3.18× faster |
| reshape | 3 elements | 569.0 | 178.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| sort | 3 elements, non-monotonic | 606.5 | 188.5 | 3.22× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 18,413.0 | 5,714.1 | 3.22× faster |
| int64 | scalar 3 | 224.0 | 69.5 | 3.22× faster |
| linspace: dtype=float64 | 512 samples | 3,420.0 | 1,060.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| Output reuse: sum | 512 × 3, float64 | 5,525.0 | 1,710.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.3 | 155.9 | 3.24× faster |
| random.rand | 3 elements | 407.0 | 125.5 | 3.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,250.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| array equal | 3 elements | 851.5 | 262.0 | 3.25× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.3 | 155.9 | 3.25× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.9 | 155.8 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,275.0 | 390.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 320.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 630.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| argmax | 1,024 elements | 1,057.5 | 319.5 | 3.31× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,670.1 | 4,730.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| Arguments: std correction | 512 × 3, float64 | 15,690.0 | 4,720.0 | 3.32× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 520.5 | 156.4 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.4 | 153.2 | 3.34× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 230.0 | 3.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 645.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,386.7 | 1,309.4 | 3.35× faster |
| 3D vector addition | indexed row, tuple as left operand | 523.5 | 156.2 | 3.35× faster |
| stack | 3 elements | 1,373.9 | 409.8 | 3.35× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 531.2 | 157.4 | 3.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| Output reuse: std | 512 × 3, float64 | 16,535.0 | 4,890.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 985.0 | 290.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 290.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 600.0 | 3.42× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.0 | 154.5 | 3.42× faster |
| matmul | 3 elements | 482.6 | 141.1 | 3.42× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,290.0 | 2,130.0 | 3.42× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 260.0 | 3.42× faster |
| fliplr | 1,024 elements | 277.5 | 81.0 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.7 | 147.6 | 3.43× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| Array method: any | 1,024 elements | 861.5 | 250.5 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| trace | 1 × 3 | 770.5 | 223.5 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| ix  | 3 elements | 1,642.3 | 474.6 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.7 | 146.8 | 3.47× faster |
| ix  | 1,024 elements | 1,658.4 | 478.2 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.2 | 147.6 | 3.48× faster |
| linspace: dtype=int64 | 512 samples | 4,150.0 | 1,190.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as right operand | 534.6 | 152.4 | 3.51× faster |
| where | 3 elements | 480.6 | 136.9 | 3.51× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 390.0 | 3.51× faster |
| Array method: sum | 3 elements | 373.5 | 105.6 | 3.54× faster |
| nonzero | 1,024 elements | 2,292.5 | 647.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 521.8 | 146.5 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 515.3 | 144.6 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.1 | 142.8 | 3.57× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 115.5 | 3.57× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 524.3 | 146.5 | 3.58× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| flatnonzero | 3 elements | 747.5 | 208.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D vector addition | existing row, tuple as left operand | 429.3 | 118.7 | 3.62× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 500.0 | 3.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 429.4 | 118.5 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 590.0 | 3.63× faster |
| moveaxis | 16 × 64 | 2,121.0 | 584.0 | 3.63× faster |
| integer true divide | 3 elements, int64 | 511.7 | 140.3 | 3.65× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 200.0 | 3.65× faster |
| moveaxis | 1 × 3 | 2,135.5 | 584.0 | 3.66× faster |
| diff | 1,024 elements | 1,618.5 | 442.5 | 3.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,890.0 | 1,610.0 | 3.66× faster |
| fliplr | 3 elements | 296.5 | 81.0 | 3.66× faster |
| vecdot | 3 elements | 405.0 | 110.5 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| ones like | 1,024 elements | 1,025.0 | 279.0 | 3.67× faster |
| frombuffer.offset | 3 elements | 421.0 | 114.5 | 3.68× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,770.0 | 480.0 | 3.69× faster |
| Arguments: ones like shape | 8 × 3, float64 | 885.0 | 240.0 | 3.69× faster |
| squared distance | 1,024 elements | 1,279.0 | 346.7 | 3.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 650.0 | 3.69× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 650.0 | 3.69× faster |
| broadcast arrays | 3 elements | 964.0 | 261.0 | 3.69× faster |
| broadcast arrays | 1,024 elements | 971.0 | 262.5 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| integer divide | 3 elements, int64 | 519.6 | 140.4 | 3.70× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 370.0 | 3.70× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,030.0 | 1,350.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,000.0 | 1,340.0 | 3.73× faster |
| where | 1,024 elements | 1,065.7 | 285.6 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,210.0 | 860.0 | 3.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 570.0 | 3.74× faster |
| integer operator.matmul | 3 elements, int64 | 488.9 | 130.6 | 3.74× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| hstack | 1,024 elements | 1,342.3 | 355.0 | 3.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.0 | 112.3 | 3.78× faster |
| deg2rad | 1,024 elements | 1,180.0 | 310.6 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.0 | 111.5 | 3.80× faster |
| broadcast shapes | 1,024 elements | 930.0 | 244.5 | 3.80× faster |
| 3D vector addition | existing row, tuple as left operand | 442.3 | 116.0 | 3.81× faster |
| 2D vector addition | existing row, tuple as right operand | 426.1 | 111.7 | 3.81× faster |
| flatnonzero | 1,024 elements | 2,678.0 | 702.0 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 431.4 | 112.5 | 3.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 435.3 | 113.4 | 3.84× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,230.0 | 320.0 | 3.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 330.0 | 3.85× faster |
| radians | 1,024 elements | 1,180.5 | 306.5 | 3.85× faster |
| meshgrid | two 32-element vectors | 7,917.0 | 2,051.5 | 3.86× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,240.0 | 580.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| linspace: dtype=bool | 512 samples | 3,760.0 | 970.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 850.0 | 3.88× faster |
| isposinf | 1,024 elements | 1,371.5 | 352.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,880.0 | 480.0 | 3.92× faster |
| integer operator.true divide | 3 elements, int64 | 564.5 | 144.1 | 3.92× faster |
| ravel multi index | 3 elements | 668.5 | 170.5 | 3.92× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| identity | 32 × 32 | 1,480.0 | 376.0 | 3.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,990.0 | 1,265.0 | 3.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 950.0 | 3.95× faster |
| Output reuse: mean | 512 × 3, float64 | 6,775.0 | 1,710.0 | 3.96× faster |
| 3D vector addition | existing row, tuple as right operand | 444.4 | 112.1 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.5 | 112.3 | 3.98× faster |
| diff | 3 elements | 1,409.0 | 354.0 | 3.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,400.0 | 4.00× faster |
| rollaxis | 1 × 3 | 522.0 | 130.5 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.1 | 112.2 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as left operand | 452.7 | 112.9 | 4.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| matmul | 1,024 elements | 891.3 | 221.5 | 4.02× faster |
| Array method: all | 3 elements | 607.5 | 150.8 | 4.03× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,950.0 | 980.0 | 4.03× faster |
| rollaxis | 16 × 64 | 527.0 | 130.5 | 4.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,450.0 | 1,100.0 | 4.05× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.6 | 109.2 | 4.05× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.9 | 109.7 | 4.06× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,990.0 | 980.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,835.0 | 695.0 | 4.08× faster |
| broadcast shapes | 3 elements | 967.0 | 237.0 | 4.08× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,265.1 | 3,725.0 | 4.10× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,475.1 | 2,310.0 | 4.10× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,847.0 | 5,323.3 | 4.10× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,875.0 | 7,025.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,550.0 | 1,100.0 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 466.2 | 112.7 | 4.14× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 200.0 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 491.2 | 118.3 | 4.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| identity | 2 × 2 | 1,114.5 | 267.5 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,380.0 | 1,050.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,850.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,335.0 | 6,960.0 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| take | 3 elements | 678.0 | 160.5 | 4.22× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,590.0 | 375.0 | 4.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,040.1 | 1,660.0 | 4.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 200.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| Arguments: var correction | 512 × 3, float64 | 15,210.0 | 3,510.0 | 4.33× faster |
| unique: return index | 512 elements | 8,550.0 | 1,970.0 | 4.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,195.0 | 3,490.0 | 4.35× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 440.0 | 4.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,325.0 | 530.0 | 4.39× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,545.0 | 580.0 | 4.39× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 180.0 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 410.0 | 4.39× faster |
| ptp | 1,024 elements | 1,555.5 | 354.0 | 4.39× faster |
| clip | 1,024 elements | 1,601.4 | 364.2 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: var | 512 × 3, float64 | 16,020.1 | 3,635.0 | 4.41× faster |
| linspace: endpoint=False | 512 samples | 2,985.0 | 675.0 | 4.42× faster |
| cumsum | 1,024 elements | 4,468.5 | 1,007.5 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 330.0 | 4.45× faster |
| expand dims | 1,024 elements | 1,246.5 | 279.5 | 4.46× faster |
| round | 1,024 elements | 843.8 | 189.0 | 4.46× faster |
| Output reuse: amax | 512 × 3, float64 | 8,995.0 | 2,010.0 | 4.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| array | 1,024 elements | 18,592.0 | 4,125.0 | 4.51× faster |
| 2D vector cross product | pre-existing rows | 345.4 | 76.5 | 4.52× faster |
| Array protocol: iter | 1,024 int64 elements | 23,443.0 | 5,188.5 | 4.52× faster |
| operator.matmul | 3 elements | 441.5 | 97.5 | 4.53× faster |
| around | 1,024 elements | 906.5 | 200.0 | 4.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,405.0 | 5,805.0 | 4.55× faster |
| expand dims | 3 elements | 1,274.5 | 280.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,020.0 | 4.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,205.0 | 1,120.0 | 4.65× faster |
| broadcast to | 1,024 elements | 1,695.5 | 364.5 | 4.65× faster |
| 3D vector dot product | pre-existing rows | 346.5 | 74.3 | 4.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| degrees | 1,024 elements | 1,186.5 | 254.2 | 4.67× faster |
| bincount | 1,024 elements | 1,263.5 | 270.5 | 4.67× faster |
| dot | 3 elements | 349.7 | 74.6 | 4.69× faster |
| 2D vector dot product | pre-existing rows | 344.3 | 73.4 | 4.69× faster |
| broadcast to | 3 elements | 1,713.5 | 365.0 | 4.69× faster |
| Output reuse: prod | 512 × 3, float64 | 4,530.0 | 960.0 | 4.72× faster |
| full | 3 elements | 484.5 | 102.5 | 4.73× faster |
| argwhere | 1,024 elements | 3,692.1 | 780.5 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 520.0 | 4.75× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,125.0 | 5,675.0 | 4.78× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 370.0 | 4.78× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 370.0 | 4.78× faster |
| distance | 1,024 elements | 1,761.9 | 367.1 | 4.80× faster |
| interp.unordered | 3 elements | 552.0 | 115.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 2,300.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,050.0 | 2,300.0 | 4.80× faster |
| interp | 3 elements | 545.5 | 113.5 | 4.81× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,595.0 | 330.0 | 4.83× faster |
| operator.matmul | 1,024 elements | 868.0 | 179.5 | 4.84× faster |
| array split | 1,024 elements | 4,494.5 | 929.0 | 4.84× faster |
| repeat | 3 elements | 637.5 | 131.5 | 4.85× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 210.0 | 4.86× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,020.0 | 210.0 | 4.86× faster |
| interp | 1,024 elements | 3,350.0 | 688.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 470.0 | 4.89× faster |
| Array method: mean | 1,024 elements | 1,537.5 | 314.0 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,355.0 | 480.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 195.0 | 4.92× faster |
| rad2deg | 1,024 elements | 1,243.5 | 252.1 | 4.93× faster |
| inner | 3 elements | 452.0 | 91.5 | 4.94× faster |
| split | 1,024 elements | 5,191.5 | 1,042.5 | 4.98× faster |
| array split | 3 elements | 4,015.0 | 803.5 | 5.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 170.0 | 5.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,970.0 | 590.0 | 5.03× faster |
| inner | 1,024 elements | 891.5 | 175.0 | 5.09× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,070.0 | 210.0 | 5.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,020.0 | 200.0 | 5.10× faster |
| dot | 1,024 elements | 783.5 | 153.6 | 5.10× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,740.0 | 340.0 | 5.12× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,745.0 | 340.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,295.0 | 640.0 | 5.15× faster |
| amax | 1,024 elements | 1,062.5 | 205.3 | 5.18× faster |
| split | 3 elements | 4,658.0 | 899.5 | 5.18× faster |
| amin | 1,024 elements | 1,030.9 | 195.6 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 240.0 | 5.29× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,550.0 | 480.0 | 5.31× faster |
| meshgrid | two 3-element vectors | 7,601.0 | 1,429.5 | 5.32× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.0 | 250.0 | 5.32× faster |
| 2D vector squared length | pre-existing rows | 380.5 | 71.5 | 5.32× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 3D vector squared length | pre-existing rows | 379.7 | 69.9 | 5.43× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 230.0 | 5.48× faster |
| Array method: mean | 3 elements | 1,445.5 | 263.0 | 5.50× faster |
| determinant | 32 × 32 | 6,515.9 | 1,179.6 | 5.52× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,295.0 | 1,320.0 | 5.53× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,480.0 | 1,715.0 | 5.53× faster |
| squared length | 3 elements | 406.0 | 73.4 | 5.53× faster |
| linalg.det | 32 × 32 | 6,576.9 | 1,185.8 | 5.55× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 360.0 | 5.56× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| Output reuse: all | 8 × 3, float64 | 1,280.0 | 230.0 | 5.57× faster |
| hstack | 3 elements | 926.1 | 166.4 | 5.57× faster |
| squared length | 1,024 elements | 860.2 | 154.3 | 5.57× faster |
| Output reuse: amin | 8 × 3, float64 | 1,405.0 | 250.0 | 5.62× faster |
| std | 1,024 elements | 6,173.5 | 1,097.5 | 5.63× faster |
| Arguments: unique options | 512 elements | 16,445.0 | 2,890.0 | 5.69× faster |
| Array protocol: contains | 1,024 int64 elements | 1,180.9 | 205.2 | 5.75× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,870.0 | 2,915.0 | 5.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,335.0 | 1,775.0 | 5.82× faster |
| argmin | 1,024 elements | 1,064.0 | 182.0 | 5.85× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,870.0 | 490.0 | 5.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,080.0 | 1,720.0 | 5.86× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.0 | 1,720.0 | 5.86× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 225.0 | 5.87× faster |
| ravel multi index | 1,024 elements | 3,937.5 | 668.0 | 5.89× faster |
| diagflat | 32 elements | 2,568.0 | 435.0 | 5.90× faster |
| around | 3 elements | 726.5 | 123.0 | 5.91× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,730.0 | 460.0 | 5.93× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,900.0 | 320.0 | 5.94× faster |
| ones | 3 elements | 543.3 | 91.5 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| where(condition): 2d | 512 × 2 | 9,525.0 | 1,600.0 | 5.95× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,535.0 | 925.0 | 5.98× faster |
| isclose | 1,024 elements | 10,538.0 | 1,734.0 | 6.08× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,320.0 | 2,190.0 | 6.08× faster |
| zeros like | 1,024 elements | 916.8 | 150.1 | 6.11× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,775.0 | 1,270.0 | 6.12× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 475.0 | 6.13× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,765.0 | 450.0 | 6.14× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| linspace | 1,024 elements | 3,120.9 | 502.5 | 6.21× faster |
| linspace: dtype=int64 | 8 samples | 3,420.0 | 550.0 | 6.22× faster |
| unique: return index | 8 elements | 2,800.0 | 450.0 | 6.22× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 270.0 | 6.26× faster |
| Output reuse: amin | 512 × 3, float64 | 8,950.0 | 1,420.0 | 6.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| sum | 1,024 elements | 1,117.0 | 174.3 | 6.41× faster |
| argmax | 3 elements | 779.0 | 121.0 | 6.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 200.0 | 6.55× faster |
| linspace: dtype=float64 | 8 samples | 3,005.0 | 450.0 | 6.68× faster |
| ones like | 3 elements | 766.0 | 114.5 | 6.69× faster |
| argmin | 3 elements | 791.0 | 117.0 | 6.76× faster |
| random.uniform | 3 elements | 1,096.5 | 162.0 | 6.77× faster |
| searchsorted | 3 elements | 631.0 | 93.0 | 6.78× faster |
| round | 3 elements | 650.1 | 95.8 | 6.79× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,765.0 | 260.0 | 6.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 190.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| tile | 1,024 elements | 2,359.0 | 344.5 | 6.85× faster |
| linspace: dtype=bool | 8 samples | 3,220.0 | 465.0 | 6.92× faster |
| outer | 3 elements | 1,082.5 | 156.0 | 6.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,650.0 | 1,100.0 | 6.95× faster |
| allclose | 1,024 elements | 11,582.0 | 1,642.0 | 7.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 1,100.0 | 7.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,775.0 | 250.0 | 7.10× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,195.0 | 1,710.0 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,150.0 | 1,000.0 | 7.15× faster |
| linspace: retstep=True | 8 samples | 2,790.0 | 390.0 | 7.15× faster |
| isneginf | 3 elements | 830.0 | 116.0 | 7.16× faster |
| Arguments: interp period | 8 elements | 5,740.0 | 800.0 | 7.18× faster |
| zeros like | 3 elements | 676.7 | 94.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| full like | 3 elements | 969.0 | 134.5 | 7.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,250.0 | 1,700.0 | 7.21× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,390.0 | 190.0 | 7.32× faster |
| linspace: endpoint=False | 8 samples | 2,575.0 | 350.0 | 7.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 900.0 | 7.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,180.0 | 4,040.0 | 7.47× faster |
| ptp | 3 elements | 1,379.5 | 184.5 | 7.48× faster |
| argsort | 3 elements, non-monotonic | 920.5 | 123.0 | 7.48× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,295.0 | 440.0 | 7.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| diagflat | 3 elements | 2,391.5 | 310.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,405.0 | 180.0 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,386.5 | 561.0 | 7.82× faster |
| 3D vector squared distance | pre-existing rows | 607.4 | 76.6 | 7.93× faster |
| any | 3 elements | 1,236.5 | 155.0 | 7.98× faster |
| amax | 3 elements | 909.6 | 114.0 | 7.98× faster |
| prod | 3 elements | 994.5 | 124.5 | 7.99× faster |
| cumprod | 3 elements | 939.0 | 116.0 | 8.09× faster |
| cumsum | 3 elements | 1,025.0 | 126.5 | 8.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,320.0 | 3,485.0 | 8.13× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,335.0 | 3,450.0 | 8.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 230.0 | 8.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,815.0 | 220.0 | 8.25× faster |
| squared distance | 3 elements | 638.2 | 76.6 | 8.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,965.0 | 3,440.0 | 8.42× faster |
| interp.unordered | 1,024 elements | 42,920.5 | 5,062.5 | 8.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 10,025.0 | 1,180.0 | 8.50× faster |
| amin | 3 elements | 958.9 | 112.6 | 8.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,830.0 | 3,500.0 | 8.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| sum | 3 elements | 939.6 | 109.7 | 8.57× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,950.0 | 3,495.0 | 8.57× faster |
| 2D vector squared distance | pre-existing rows | 631.4 | 73.4 | 8.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| any | 1,024 elements | 1,354.5 | 157.0 | 8.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,025.0 | 3,470.0 | 8.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| mean | 1,024 elements | 1,889.0 | 214.5 | 8.81× faster |
| isposinf | 3 elements | 1,017.5 | 115.5 | 8.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 30,645.0 | 3,425.0 | 8.95× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 260.0 | 8.96× faster |
| clip | 3 elements | 1,303.3 | 144.9 | 8.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| cross | 1,024 × 3 | 16,208.0 | 1,793.6 | 9.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| indices | 2 × 2 | 1,722.0 | 187.5 | 9.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 800.0 | 9.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| 3D vector length (norm) | pre-existing rows | 786.0 | 84.0 | 9.36× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 250.0 | 9.40× faster |
| linalg.norm | 3 elements | 755.1 | 79.5 | 9.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,915.0 | 200.0 | 9.58× faster |
| interp.periodic | 3 elements | 5,637.0 | 583.0 | 9.67× faster |
| roll | 1,024 elements | 4,602.5 | 476.0 | 9.67× faster |
| fabs | 1,024 elements | 2,149.5 | 222.0 | 9.68× faster |
| 2D vector distance | pre-existing rows | 1,039.8 | 106.9 | 9.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,370.0 | 860.0 | 9.73× faster |
| 2D vector length (norm) | pre-existing rows | 779.4 | 79.6 | 9.79× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,675.0 | 170.0 | 9.85× faster |
| distance | 3 elements | 1,032.8 | 103.6 | 9.97× faster |
| Output reuse: any | 512 × 3, float64 | 5,190.1 | 520.0 | 9.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 650.0 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| 3D vector distance | pre-existing rows | 1,043.4 | 104.2 | 10.01× faster |
| all | 3 elements | 1,176.7 | 117.5 | 10.01× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,150.0 | 600.0 | 10.25× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,830.0 | 1,928.0 | 10.29× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 290.0 | 10.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,280.0 | 480.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 180.0 | 11.06× faster |
| mean | 3 elements | 1,769.5 | 158.0 | 11.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 245.0 | 11.22× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 490.0 | 11.24× faster |
| determinant | 3 × 3 | 1,505.0 | 132.5 | 11.36× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.0 | 455.0 | 11.52× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,007.5 | 1,648.5 | 11.53× faster |
| linalg.det | 3 × 3 | 1,566.8 | 135.7 | 11.55× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,050.0 | 600.0 | 11.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 600.0 | 11.83× faster |
| linspace | 3 elements | 2,413.8 | 201.9 | 11.96× faster |
| nansum | 3 elements, finite/NaN | 2,459.0 | 204.5 | 12.02× faster |
| unique: return counts | 8 elements | 5,060.0 | 420.0 | 12.05× faster |
| Arguments: unique equal nan | 8 elements | 4,940.0 | 390.0 | 12.67× faster |
| normalize | 3 elements | 1,156.0 | 90.8 | 12.73× faster |
| 3D vector normalization | pre-existing rows | 1,174.8 | 91.2 | 12.88× faster |
| random.randint | 3 elements | 2,712.5 | 209.5 | 12.95× faster |
| 2D vector normalization | pre-existing rows | 1,240.6 | 95.7 | 12.96× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,195.0 | 2,160.0 | 13.05× faster |
| argwhere | 3 elements | 1,561.6 | 116.5 | 13.40× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,850.0 | 580.0 | 13.53× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,885.0 | 2,130.0 | 13.56× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,580.0 | 2,170.0 | 14.09× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,105.0 | 1,950.0 | 14.41× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,135.0 | 1,950.0 | 14.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,125.0 | 630.0 | 14.48× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,005.0 | 2,140.0 | 14.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,380.0 | 370.0 | 14.54× faster |
| roll | 3 elements | 4,367.0 | 293.0 | 14.90× faster |
| tile | 3 elements | 2,122.5 | 142.0 | 14.95× faster |
| Arguments: unique options | 8 elements | 8,750.0 | 580.0 | 15.09× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,975.0 | 1,920.0 | 15.09× faster |
| nanmin | 3 elements, finite/NaN | 1,645.0 | 108.5 | 15.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,970.0 | 1,910.0 | 15.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,695.0 | 370.0 | 15.39× faster |
| nanmax | 3 elements, finite/NaN | 1,702.0 | 109.5 | 15.54× faster |
| Arguments: var correction | 8 × 3, float64 | 5,340.0 | 340.0 | 15.71× faster |
| Array protocol: contains | 3 int64 elements | 1,054.5 | 65.9 | 16.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 340.0 | 16.41× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 340.0 | 16.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,305.0 | 320.0 | 16.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,055.0 | 1,530.0 | 17.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,410.0 | 1,450.0 | 18.21× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,210.0 | 1,430.0 | 19.03× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,545.0 | 1,500.0 | 19.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,120.1 | 810.0 | 21.14× faster |
| unique | 3 elements | 4,800.0 | 224.1 | 21.42× faster |
| std | 3 elements | 5,620.5 | 226.5 | 24.81× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,860.0 | 670.0 | 29.64× faster |
| unique: axis=0, return counts | 512 × 2 | 142,705.0 | 4,590.0 | 31.09× faster |
| unique: axis=0, return index | 8 × 2 | 16,105.0 | 510.0 | 31.58× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,920.0 | 4,870.0 | 32.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,245.0 | 700.0 | 33.21× faster |
| unique: axis=0, return counts | 8 × 2 | 18,200.0 | 530.0 | 34.34× faster |
| isclose | 3 elements | 8,395.0 | 244.0 | 34.41× faster |
| unique: axis=0, return index | 512 × 2 | 139,820.0 | 3,920.0 | 35.67× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 190,935.2 | 5,050.0 | 37.81× faster |
| allclose | 3 elements | 9,564.0 | 142.5 | 67.12× faster |
| cross | 3 elements | 11,611.0 | 100.1 | 115.99× faster |
| 3D vector cross product | pre-existing rows | 11,550.0 | 98.0 | 117.86× faster |
| Array protocol: repr | 3 int64 elements | 12,775.5 | 107.9 | 118.40× faster |
| coplanar | 4 points | 13,468.5 | 51.5 | 261.52× faster |
| coplanar | 1,024 points | 709,320.2 | 1,029.5 | 688.99× faster |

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
