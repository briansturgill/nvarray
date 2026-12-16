# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:55 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.59× faster** · Average nvarray vs NumPy: **4.21× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 73.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 69.5 | 72.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 71.0 | 73.0 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,169.5 | 85,873.5 | 1.03× faster |
| Array method: tolist | 3 elements | 128.1 | 123.5 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,457.1 | 15,656.1 | 1.05× faster |
| asarray | 1,024 elements | 75.5 | 71.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,990.0 | 72,109.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,225.1 | 1,125.6 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,478.0 | 65,502.5 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 223.2 | 203.9 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.7 | 87.5 | 1.11× faster |
| Array method: reshape | 1,024 elements | 164.9 | 147.8 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,593.5 | 51,446.0 | 1.12× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,394.2 | 1,218.8 | 1.14× faster |
| Array method: transpose | 3 elements | 186.5 | 163.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.5 | 190.5 | 1.17× faster |
| Array method: transpose | 1,024 elements | 187.0 | 160.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.5 | 129.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 271.0 | 224.3 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 640.0 | 1.25× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 400.0 | 1.25× faster |
| zeros | 1,024 elements | 200.5 | 159.0 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: ravel | 3 elements | 111.7 | 85.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 111.6 | 84.9 | 1.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 980.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,356.4 | 1,017.7 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 7,000.0 | 1.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 7,000.0 | 1.36× faster |
| Array method: reshape | 3 elements | 165.6 | 122.0 | 1.36× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 510.0 | 1.37× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,730.0 | 9,915.0 | 1.38× faster |
| atleast 1d | 3 elements | 215.5 | 154.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,070.0 | 9,330.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,935.0 | 9,945.0 | 1.40× faster |
| random.seed | seed value | 1,378.0 | 980.0 | 1.41× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| square | 1,024 elements | 437.0 | 306.0 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,460.0 | 5,210.0 | 1.43× faster |
| divide | 1,024 elements | 483.7 | 337.4 | 1.43× faster |
| true divide | 1,024 elements | 460.6 | 320.5 | 1.44× faster |
| count nonzero | 1,024 elements | 521.5 | 362.5 | 1.44× faster |
| maximum | 1,024 elements | 440.2 | 305.7 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| flip | 1,024 elements | 375.0 | 259.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,187.1 | 819.8 | 1.45× faster |
| minimum | 1,024 elements | 442.1 | 304.8 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| nvarray | 1,024 elements | 202.7 | 138.8 | 1.46× faster |
| logical xor | 1,024 elements | 856.1 | 586.2 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 790.0 | 540.0 | 1.46× faster |
| sqrt | 1,024 elements | 582.6 | 396.3 | 1.47× faster |
| atleast 1d | 1,024 elements | 222.0 | 151.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 610.0 | 1.48× faster |
| empty | 1,024 elements | 152.6 | 103.4 | 1.48× faster |
| iterable | 1,024 elements | 111.5 | 75.0 | 1.49× faster |
| add | 1,024 elements | 437.4 | 292.2 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,218.3 | 813.2 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| empty | 3 elements | 124.9 | 83.2 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,330.0 | 1.50× faster |
| nvarray | 3 elements | 129.8 | 86.1 | 1.51× faster |
| bitwise or | 1,024 elements | 499.3 | 330.5 | 1.51× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 8,000.0 | 1.51× faster |
| Output reuse: isfinite | 512 × 3, float64 | 455.0 | 300.0 | 1.52× faster |
| integer divmod | 1,024 elements, int64 | 1,880.1 | 1,239.2 | 1.52× faster |
| arcsin | 1,024 elements | 4,110.0 | 2,699.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,655.0 | 1.53× faster |
| zeros | 3 elements | 129.2 | 84.2 | 1.53× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,205.0 | 1,430.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,932.5 | 1,252.6 | 1.54× faster |
| arctan | 1,024 elements | 3,430.5 | 2,220.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 450.0 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| iterable | 3 elements | 117.5 | 75.5 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,170.0 | 3,960.0 | 1.56× faster |
| Array method: copy | 1,024 elements | 315.7 | 202.6 | 1.56× faster |
| random.rand | 1,024 elements | 3,903.0 | 2,501.5 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 2,410.0 | 1.56× faster |
| isnan | 1,024 elements | 411.5 | 263.0 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,230.0 | 3,980.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| where(condition): 1d | 8 elements | 330.0 | 210.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,150.0 | 1.57× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 260.0 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,850.0 | 1.58× faster |
| frombuffer.writable | 3 elements | 191.5 | 121.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,000.0 | 1.58× faster |
| isinf | 1,024 elements | 414.5 | 261.5 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 192.0 | 121.0 | 1.59× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,907.1 | 1,831.6 | 1.59× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| multiply | 1,024 elements | 445.8 | 280.2 | 1.59× faster |
| var | 1,024 elements | 5,797.0 | 3,640.0 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| add | 3 elements | 243.3 | 152.7 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,450.0 | 5,900.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 403.2 | 251.1 | 1.61× faster |
| Arguments: bincount weights | 512 elements | 980.0 | 610.0 | 1.61× faster |
| var | 3 elements | 5,130.5 | 3,184.5 | 1.61× faster |
| floor divide | 1,024 elements | 4,821.5 | 2,985.4 | 1.62× faster |
| pow | 1,024 elements | 7,191.5 | 4,451.6 | 1.62× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,280.0 | 9,450.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 409.5 | 252.9 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 424.0 | 261.8 | 1.62× faster |
| float64 | scalar 3 | 130.5 | 80.5 | 1.62× faster |
| float64 | scalar 1,024 | 130.5 | 80.5 | 1.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 370.0 | 1.62× faster |
| greater | 1,024 elements | 403.2 | 248.4 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer less | 1,024 elements, int64 | 406.1 | 249.5 | 1.63× faster |
| flip | 3 elements | 428.5 | 263.0 | 1.63× faster |
| less equal | 1,024 elements | 403.1 | 247.3 | 1.63× faster |
| indices | 32 × 32 | 2,494.5 | 1,529.5 | 1.63× faster |
| equal | 1,024 elements | 403.2 | 247.0 | 1.63× faster |
| less | 1,024 elements | 408.6 | 250.2 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 428.3 | 262.1 | 1.63× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,160.0 | 3,750.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Array method: all | 1,024 elements | 786.0 | 478.4 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 410.5 | 249.8 | 1.64× faster |
| array | 3 elements | 218.5 | 132.9 | 1.64× faster |
| Output reuse: subtract | 512 × 3, float64 | 675.0 | 410.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| bincount | 3 elements | 262.5 | 159.0 | 1.65× faster |
| around.decimals | 1,024 elements | 2,224.0 | 1,347.0 | 1.65× faster |
| Array method: copy | 3 elements | 166.0 | 100.3 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| round.decimals | 1,024 elements | 2,223.5 | 1,341.5 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 7,100.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 770.0 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 616.6 | 367.7 | 1.68× faster |
| integer subtract | 1,024 elements, int64 | 489.0 | 291.6 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,494.4 | 1,484.0 | 1.68× faster |
| Array method: flatten | 3 elements | 180.2 | 107.2 | 1.68× faster |
| fmin | 1,024 elements | 475.0 | 282.5 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| radians | 3 elements | 225.9 | 133.8 | 1.69× faster |
| rad2deg | 3 elements | 215.2 | 127.4 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,500.0 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,950.0 | 4,110.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| take | 1,024 elements | 1,382.0 | 815.5 | 1.69× faster |
| bitwise xor | 1,024 elements | 474.0 | 279.4 | 1.70× faster |
| greater equal | 1,024 elements | 425.9 | 250.6 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| power | 1,024 elements | 7,188.8 | 4,222.9 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 492.6 | 288.9 | 1.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,600.0 | 1.71× faster |
| degrees | 3 elements | 216.7 | 126.9 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,500.0 | 1.71× faster |
| arcsinh | 1,024 elements | 6,928.0 | 4,047.0 | 1.71× faster |
| integer operator.greater | 1,024 elements, int64 | 457.3 | 267.1 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,600.0 | 1.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,600.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 490.0 | 1.71× faster |
| fmax | 1,024 elements | 479.0 | 279.0 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,610.0 | 4,430.0 | 1.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 500.0 | 1.72× faster |
| subtract | 3 elements | 246.0 | 143.0 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 453.3 | 263.3 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 451.9 | 262.2 | 1.72× faster |
| logical and | 1,024 elements | 755.0 | 437.9 | 1.72× faster |
| Array method: flatten | 1,024 elements | 337.7 | 195.2 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.6 | 295.0 | 1.73× faster |
| Array method: astype | 1,024 elements | 487.0 | 281.3 | 1.73× faster |
| operator.xor | 1,024 elements | 484.2 | 279.5 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,250.0 | 5,900.0 | 1.74× faster |
| multiply | 3 elements | 247.0 | 142.1 | 1.74× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 230.0 | 1.74× faster |
| integer operator.equal | 1,024 elements, int64 | 459.9 | 263.9 | 1.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,050.0 | 600.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| deg2rad | 3 elements | 224.1 | 127.8 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 498.5 | 283.9 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 330.0 | 1.76× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| isfinite | 1,024 elements | 400.0 | 226.5 | 1.77× faster |
| remainder | 3 elements | 263.9 | 149.3 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 461.1 | 260.8 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| trunc | 3 elements | 258.0 | 145.5 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,535.0 | 5,940.0 | 1.77× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,250.0 | 6,900.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,350.0 | 1.78× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 315.0 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| not equal | 1,024 elements | 462.9 | 260.2 | 1.78× faster |
| integer operator.multiply | 1,024 elements, int64 | 669.7 | 376.1 | 1.78× faster |
| mod | 3 elements | 255.7 | 143.5 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 280.0 | 1.79× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 700.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,190.0 | 2,346.0 | 1.79× faster |
| fmin.different | 1,024 elements | 446.0 | 249.5 | 1.79× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,050.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 1,000.0 | 1.80× faster |
| atleast 2d | 1,024 elements | 403.0 | 223.5 | 1.80× faster |
| bitwise and | 1,024 elements | 505.1 | 279.8 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| ndim | 1,024 elements | 162.5 | 89.5 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| signbit | 1,024 elements | 378.5 | 208.0 | 1.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 335.0 | 1.82× faster |
| logical or | 1,024 elements | 756.2 | 414.4 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| concatenate | 1,024 elements | 754.0 | 412.5 | 1.83× faster |
| unique: return counts | 512 elements | 7,250.0 | 3,965.0 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 410.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,520.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| ndim | 3 elements | 173.0 | 94.0 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| trunc | 1,024 elements | 407.5 | 221.0 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.8 | 120.1 | 1.85× faster |
| fabs | 3 elements | 268.0 | 144.5 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 490.2 | 263.9 | 1.86× faster |
| fmax | 3 elements | 286.0 | 153.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 3,120.0 | 1.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| atleast 2d | 3 elements | 415.5 | 222.0 | 1.87× faster |
| 3D vector addition | pre-existing rows | 267.9 | 143.0 | 1.87× faster |
| integer add | 1,024 elements, int64 | 501.2 | 267.4 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| rint | 1,024 elements | 398.0 | 212.0 | 1.88× faster |
| squeeze | 1 × 16 × 64 | 239.5 | 127.0 | 1.89× faster |
| fmin | 3 elements | 291.5 | 154.5 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 262.6 | 139.0 | 1.89× faster |
| integer add | 3 elements, int64 | 241.6 | 127.5 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,630.0 | 860.0 | 1.90× faster |
| 2D vector addition | pre-existing rows | 269.5 | 142.1 | 1.90× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 195.0 | 1.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,070.0 | 1,090.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| arcsinh | 3 elements | 268.0 | 141.0 | 1.90× faster |
| Array method: astype | 3 elements | 223.5 | 117.5 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 555.0 | 290.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| integer operator.add | 1,024 elements, int64 | 484.6 | 252.8 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 269.4 | 140.2 | 1.92× faster |
| 2D vector subtraction | pre-existing rows | 267.6 | 139.2 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,650.0 | 1.92× faster |
| Output reuse: arctan | 8 × 3, float64 | 385.0 | 200.0 | 1.93× faster |
| exp | 1,024 elements | 3,169.0 | 1,643.5 | 1.93× faster |
| fromiter | 3 elements | 466.0 | 241.5 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,255.5 | 650.4 | 1.93× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fmin | 512 × 3, float64 | 855.0 | 440.0 | 1.94× faster |
| sinh | 3 elements | 267.5 | 137.5 | 1.95× faster |
| integer maximum | 1,024 elements, int64 | 437.4 | 224.6 | 1.95× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| concatenate | 3 elements | 431.0 | 221.0 | 1.95× faster |
| floor | 1,024 elements | 370.4 | 189.9 | 1.95× faster |
| integer true divide | 1,024 elements, int64 | 1,229.6 | 630.0 | 1.95× faster |
| random.uniform | 1,024 elements | 4,937.0 | 2,527.5 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.8 | 142.1 | 1.95× faster |
| integer minimum | 1,024 elements, int64 | 444.4 | 227.3 | 1.96× faster |
| divide | 3 elements | 238.5 | 121.8 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| subtract | 1,024 elements | 475.1 | 242.0 | 1.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,500.0 | 1.97× faster |
| Output reuse: square | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| integer divide | 1,024 elements, int64 | 1,236.3 | 627.2 | 1.97× faster |
| integer negative | 1,024 elements, int64 | 369.0 | 187.1 | 1.97× faster |
| absolute | 1,024 elements | 381.4 | 193.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,500.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 5,600.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 600.0 | 1.98× faster |
| logical not | 1,024 elements | 702.6 | 353.7 | 1.99× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 795.0 | 400.0 | 1.99× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,100.0 | 8,100.0 | 1.99× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 6,100.0 | 1.99× faster |
| abs | 1,024 elements | 371.6 | 186.3 | 1.99× faster |
| arctan2 | 3 elements | 264.9 | 132.7 | 2.00× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,350.0 | 3,680.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| integer multiply | 3 elements, int64 | 239.6 | 119.8 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 145.0 | 2.00× faster |
| empty like | 3 elements | 236.0 | 118.0 | 2.00× faster |
| rint | 3 elements | 249.5 | 124.5 | 2.00× faster |
| log1p | 1,024 elements | 4,985.5 | 2,485.0 | 2.01× faster |
| fmin.different | 3 elements | 253.0 | 126.0 | 2.01× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 470.0 | 2.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| column stack | 1,024 elements | 1,792.5 | 885.5 | 2.02× faster |
| logical xor | 3 elements | 245.0 | 121.0 | 2.02× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| integer subtract | 3 elements, int64 | 244.3 | 120.6 | 2.03× faster |
| Array method: max | 1,024 elements | 449.8 | 222.0 | 2.03× faster |
| log1p | 3 elements | 262.5 | 129.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,150.0 | 5,500.0 | 2.03× faster |
| Array method: min | 1,024 elements | 450.6 | 222.2 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| floor divide | 3 elements | 254.8 | 125.5 | 2.03× faster |
| arcsin | 3 elements | 261.5 | 128.5 | 2.04× faster |
| Output reuse: signbit | 8 × 3, float64 | 285.0 | 140.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 5,500.0 | 2.04× faster |
| logical or | 3 elements | 248.3 | 121.9 | 2.04× faster |
| operator.divmod | 3 elements | 572.7 | 281.1 | 2.04× faster |
| log10 | 3 elements | 267.0 | 131.0 | 2.04× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 500.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,800.2 | 1,861.5 | 2.04× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 381.0 | 186.5 | 2.04× faster |
| expm1 | 3 elements | 259.5 | 127.0 | 2.04× faster |
| copy | 1,024 elements | 502.5 | 245.5 | 2.05× faster |
| arctan | 3 elements | 257.5 | 125.5 | 2.05× faster |
| true divide | 3 elements | 251.0 | 122.3 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,300.0 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 244.0 | 118.5 | 2.06× faster |
| isnan | 3 elements | 271.0 | 131.5 | 2.06× faster |
| log | 3 elements | 255.0 | 123.5 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| integer pow | 3 elements, int64 | 239.5 | 115.6 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,110.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,200.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 720.0 | 2.08× faster |
| integer power | 3 elements, int64 | 240.9 | 115.6 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,210.0 | 580.0 | 2.09× faster |
| size | 3 elements | 202.5 | 97.0 | 2.09× faster |
| isinf | 3 elements | 272.5 | 130.5 | 2.09× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,510.0 | 720.0 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| exp | 3 elements | 262.5 | 125.0 | 2.10× faster |
| tan | 3 elements | 219.6 | 104.5 | 2.10× faster |
| sign | 1,024 elements | 709.9 | 337.8 | 2.10× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| log2 | 3 elements | 260.5 | 123.5 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| tan | 1,024 elements | 4,583.1 | 2,172.5 | 2.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 450.0 | 2.11× faster |
| expm1 | 1,024 elements | 3,880.5 | 1,837.5 | 2.11× faster |
| signbit | 3 elements | 272.5 | 129.0 | 2.11× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 4,800.0 | 2.11× faster |
| right shift | 3 elements | 242.3 | 114.5 | 2.12× faster |
| integer divmod | 3 elements, int64 | 569.3 | 268.8 | 2.12× faster |
| isscalar | 1,024 elements | 532.0 | 251.0 | 2.12× faster |
| hypot | 3 elements | 246.2 | 116.1 | 2.12× faster |
| integer operator.multiply | 3 elements, int64 | 265.0 | 124.5 | 2.13× faster |
| isscalar | 3 elements | 532.5 | 250.0 | 2.13× faster |
| integer positive | 3 elements, int64 | 214.1 | 100.5 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| isfinite | 3 elements | 276.5 | 129.5 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| left shift | 3 elements | 255.4 | 119.0 | 2.15× faster |
| logical not | 3 elements | 231.8 | 108.0 | 2.15× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 270.0 | 2.15× faster |
| integer greater | 3 elements, int64 | 245.7 | 114.3 | 2.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| ceil | 1,024 elements | 375.5 | 174.6 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,299.5 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| square | 3 elements | 277.5 | 128.5 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,250.0 | 2.16× faster |
| bitwise or | 3 elements | 243.5 | 112.7 | 2.16× faster |
| empty like | 1,024 elements | 261.5 | 121.0 | 2.16× faster |
| copy | 3 elements | 328.0 | 151.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| right shift | 1,024 elements | 543.6 | 250.2 | 2.17× faster |
| cos | 3 elements | 220.2 | 101.3 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 305.0 | 140.0 | 2.18× faster |
| Output reuse: floor divide | 8 × 3, float64 | 545.0 | 250.0 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,500.0 | 2.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| integer operator.negative | 1,024 elements, int64 | 401.3 | 183.9 | 2.18× faster |
| left shift | 1,024 elements | 510.7 | 234.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,050.0 | 2.19× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,520.0 | 2.19× faster |
| integer not equal | 3 elements, int64 | 247.8 | 113.1 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| negative | 1,024 elements | 403.5 | 183.9 | 2.19× faster |
| bitwise xor | 3 elements | 245.6 | 111.8 | 2.20× faster |
| sin | 3 elements | 220.6 | 100.3 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| operator.right shift | 3 elements | 265.1 | 120.3 | 2.20× faster |
| arccos | 3 elements | 219.1 | 99.4 | 2.20× faster |
| bitwise and | 3 elements | 247.0 | 112.0 | 2.21× faster |
| greater equal | 3 elements | 248.4 | 112.5 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| integer less equal | 3 elements, int64 | 244.1 | 110.0 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 500.0 | 2.22× faster |
| 2D vector component-wise division | pre-existing rows | 258.8 | 116.5 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 5,350.0 | 2.22× faster |
| size | 1,024 elements | 212.5 | 95.5 | 2.23× faster |
| interp.periodic | 1,024 elements | 24,962.0 | 11,203.5 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,850.0 | 5,300.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| logical and | 3 elements | 249.4 | 111.3 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 257.3 | 114.8 | 2.24× faster |
| bitwise not | 3 elements | 213.5 | 95.2 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 315.0 | 140.0 | 2.25× faster |
| integer remainder | 3 elements, int64 | 245.4 | 109.0 | 2.25× faster |
| copysign | 1,024 elements | 733.5 | 325.0 | 2.26× faster |
| sign | 3 elements | 218.7 | 96.7 | 2.26× faster |
| integer negative | 3 elements, int64 | 214.1 | 94.6 | 2.26× faster |
| integer mod | 3 elements, int64 | 247.2 | 109.2 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| 3D vector component-wise division | pre-existing rows | 265.2 | 116.9 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,300.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 5,200.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,200.0 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| positive | 3 elements | 216.7 | 95.4 | 2.27× faster |
| invert | 3 elements | 225.0 | 99.0 | 2.27× faster |
| integer less | 3 elements, int64 | 251.4 | 110.6 | 2.27× faster |
| integer operator.add | 3 elements, int64 | 281.9 | 124.0 | 2.27× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,280.0 | 2.28× faster |
| operator.right shift | 1,024 elements | 591.7 | 259.3 | 2.28× faster |
| hypot | 1,024 elements | 4,227.1 | 1,849.7 | 2.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 490.0 | 2.29× faster |
| in-place floor divide | 3 elements | 800.0 | 350.0 | 2.29× faster |
| Output reuse: log10 | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| integer operator.subtract | 3 elements, int64 | 272.0 | 118.8 | 2.29× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,680.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,400.0 | 2.30× faster |
| integer minimum | 3 elements, int64 | 243.1 | 105.7 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| integer equal | 3 elements, int64 | 251.9 | 109.4 | 2.30× faster |
| operator.left shift | 1,024 elements | 528.3 | 229.1 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| equal | 3 elements | 247.4 | 107.2 | 2.31× faster |
| less | 3 elements | 248.8 | 107.8 | 2.31× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| vstack | 1,024 elements | 1,724.5 | 746.0 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| Arguments: tobytes order | 512 × 3, float64 | 815.0 | 350.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,010.0 | 4,720.0 | 2.33× faster |
| minimum | 3 elements | 257.1 | 110.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 180.0 | 2.33× faster |
| greater | 3 elements | 248.6 | 106.3 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,000.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,000.0 | 2.34× faster |
| arccos | 1,024 elements | 4,291.7 | 1,830.5 | 2.34× faster |
| not equal | 3 elements | 261.7 | 111.6 | 2.34× faster |
| less equal | 3 elements | 247.8 | 105.5 | 2.35× faster |
| maximum | 3 elements | 246.3 | 104.8 | 2.35× faster |
| bitwise invert | 3 elements | 224.5 | 95.3 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 220.3 | 93.3 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| sqrt | 3 elements | 211.8 | 89.6 | 2.36× faster |
| integer operator.power | 3 elements, int64 | 286.0 | 120.9 | 2.37× faster |
| operator.floordiv | 3 elements | 275.1 | 116.0 | 2.37× faster |
| integer abs | 1,024 elements, int64 | 441.2 | 185.8 | 2.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| integer abs | 3 elements, int64 | 221.3 | 93.1 | 2.38× faster |
| operator.left shift | 3 elements | 268.3 | 112.8 | 2.38× faster |
| result type | 1,024 elements | 164.2 | 68.9 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.3 | 113.0 | 2.40× faster |
| integer operator.positive | 3 elements, int64 | 237.4 | 98.7 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 4,400.0 | 2.41× faster |
| result type | 3 elements | 164.1 | 68.1 | 2.41× faster |
| reshape | 1,024 elements | 519.5 | 215.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 240.0 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 446.0 | 184.5 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| negative | 3 elements | 216.8 | 89.5 | 2.42× faster |
| integer maximum | 3 elements, int64 | 254.5 | 105.0 | 2.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| column stack | 3 elements | 1,245.5 | 512.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,177.0 | 3,768.5 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,800.0 | 2.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,100.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.greater equal | 3 elements, int64 | 278.9 | 114.3 | 2.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 283.7 | 116.2 | 2.44× faster |
| integer operator.less equal | 3 elements, int64 | 280.9 | 115.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 280.7 | 113.8 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer positive | 1,024 elements, int64 | 469.3 | 189.7 | 2.47× faster |
| divmod | 1,024 elements | 5,190.7 | 2,097.2 | 2.48× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,400.0 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 267.3 | 107.7 | 2.48× faster |
| integer operator.less | 3 elements, int64 | 283.7 | 114.1 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| repeat | 1,024 elements | 2,000.0 | 802.5 | 2.49× faster |
| bitwise invert | 1,024 elements | 445.0 | 178.4 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 222.0 | 88.9 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 233.1 | 93.3 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 244.0 | 97.3 | 2.51× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,775.0 | 2,700.0 | 2.51× faster |
| integer operator.greater | 3 elements, int64 | 282.8 | 112.7 | 2.51× faster |
| operator.xor | 3 elements | 278.1 | 110.6 | 2.51× faster |
| Array method: max | 3 elements | 355.8 | 141.5 | 2.51× faster |
| floor | 3 elements | 218.6 | 86.9 | 2.52× faster |
| Output reuse: log | 512 × 3, float64 | 5,285.0 | 2,100.0 | 2.52× faster |
| bitwise not | 1,024 elements | 450.4 | 178.6 | 2.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,050.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,199.5 | 2.52× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,565.0 | 620.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| arange | 3 elements | 270.1 | 106.9 | 2.53× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,285.0 | 2,090.0 | 2.53× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,545.0 | 1,400.0 | 2.53× faster |
| ceil | 3 elements | 219.3 | 86.5 | 2.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.not equal | 3 elements, int64 | 288.6 | 113.6 | 2.54× faster |
| unravel index | 1,024 elements | 1,852.5 | 728.0 | 2.54× faster |
| around.decimals | 3 elements | 1,658.0 | 651.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 4,200.0 | 2.55× faster |
| diag | 32 elements | 1,032.0 | 405.0 | 2.55× faster |
| Array method: min | 3 elements | 356.0 | 139.7 | 2.55× faster |
| invert | 1,024 elements | 479.9 | 188.3 | 2.55× faster |
| nonzero | 3 elements | 435.0 | 170.5 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,400.0 | 2,900.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| pow | 3 elements | 273.5 | 107.0 | 2.56× faster |
| integer operator.positive | 1,024 elements, int64 | 501.4 | 195.9 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 236.7 | 92.4 | 2.56× faster |
| log2 | 1,024 elements | 3,667.5 | 1,431.5 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| frombuffer | 1,024 elements | 225.5 | 88.0 | 2.56× faster |
| Arguments: index range | 512 × 3, float64 | 17,075.0 | 6,660.0 | 2.56× faster |
| power | 3 elements | 274.7 | 107.1 | 2.56× faster |
| abs | 3 elements | 229.1 | 89.3 | 2.57× faster |
| unravel index | 3 elements | 545.5 | 212.5 | 2.57× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,105.0 | 430.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.absolute | 3 elements, int64 | 236.5 | 91.9 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| 2D vector absolute value | pre-existing rows | 227.6 | 88.2 | 2.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| sinh | 1,024 elements | 6,434.5 | 2,483.0 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 6,950.0 | 2,680.0 | 2.59× faster |
| absolute | 3 elements | 231.0 | 89.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 3D vector negation | pre-existing rows | 235.3 | 90.5 | 2.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 496.8 | 190.8 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,735.0 | 2,970.0 | 2.60× faster |
| array equiv | 1,024 elements | 1,320.5 | 507.0 | 2.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,370.0 | 2.61× faster |
| vstack | 3 elements | 1,364.0 | 523.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| cos | 1,024 elements | 4,210.8 | 1,607.0 | 2.62× faster |
| frombuffer | 3 elements | 229.5 | 87.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,200.0 | 2.62× faster |
| Array method: prod | 3 elements | 485.0 | 184.5 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| copysign | 3 elements | 295.0 | 112.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,380.0 | 1,660.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,600.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 3,600.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| round.decimals | 3 elements | 1,675.5 | 633.5 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 5,995.0 | 2,265.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 600.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 300.0 | 2.67× faster |
| shape | 1,024 elements | 196.0 | 73.5 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,550.0 | 1,700.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,200.0 | 2.69× faster |
| transpose | 1 × 3 | 313.5 | 116.5 | 2.69× faster |
| sin out | 512 elements | 2,240.0 | 830.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 290.5 | 107.5 | 2.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 840.0 | 2.70× faster |
| diag | 3 elements | 825.0 | 305.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,975.0 | 730.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| integer operator.invert | 1,024 elements, int64 | 504.5 | 186.3 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| shape | 3 elements | 196.5 | 72.5 | 2.71× faster |
| transpose | 16 × 64 | 314.5 | 116.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 4,200.0 | 2.71× faster |
| full | 1,024 elements | 810.5 | 298.5 | 2.72× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 930.0 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,920.0 | 1,440.0 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 264.8 | 96.9 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,900.0 | 2.74× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 410.0 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| sin | 1,024 elements | 3,915.4 | 1,419.1 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,900.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,220.0 | 440.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 655.0 | 2.78× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,000.0 | 2.78× faster |
| diagonal | 1 × 3 | 514.5 | 185.0 | 2.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 780.0 | 2.78× faster |
| reshape | 3 elements | 566.5 | 203.5 | 2.78× faster |
| bool | scalar 3 | 200.5 | 72.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,375.2 | 3,006.4 | 2.79× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 430.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| bool | scalar 1,024 | 201.0 | 72.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| diagonal | 32 × 32 | 519.5 | 185.0 | 2.81× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,300.0 | 2.81× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,990.0 | 3,550.0 | 2.81× faster |
| outer | 1,024 elements | 6,409.0 | 2,276.0 | 2.82× faster |
| eye | 32 × 32 | 1,126.5 | 400.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 275.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| log | 1,024 elements | 4,081.0 | 1,429.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| ones | 1,024 elements | 788.2 | 275.8 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,300.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| 2D vector negation | pre-existing rows | 250.1 | 86.5 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| Array method: any | 3 elements | 764.0 | 262.5 | 2.91× faster |
| array equal | 1,024 elements | 1,205.5 | 414.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,950.0 | 4,100.0 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,050.0 | 4,100.0 | 2.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.5 | 128.3 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| count nonzero | 3 elements | 234.5 | 79.5 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 2,150.0 | 2.95× faster |
| full like | 1,024 elements | 947.0 | 320.5 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,250.0 | 2.96× faster |
| stack | 1,024 elements | 1,746.2 | 587.1 | 2.97× faster |
| Array method: sum | 1,024 elements | 502.6 | 168.5 | 2.98× faster |
| sort | 3 elements, non-monotonic | 612.5 | 205.0 | 2.99× faster |
| eye | 2 × 2 | 855.0 | 285.5 | 2.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,500.0 | 4,500.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 330.0 | 3.00× faster |
| array equiv | 3 elements | 1,122.0 | 371.0 | 3.02× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| integer pow | 1,024 elements, int64 | 1,500.3 | 493.6 | 3.04× faster |
| Output reuse: sum | 512 × 3, float64 | 5,189.9 | 1,700.0 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,855.0 | 5,180.0 | 3.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 770.0 | 3.06× faster |
| normalize | 1,024 elements | 1,883.8 | 614.1 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 5,000.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| squeeze | 1 × 3 | 235.0 | 76.0 | 3.09× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,510.0 | 810.0 | 3.10× faster |
| all | 1,024 elements | 1,383.0 | 446.1 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| nanmax | 1,024 elements, finite/NaN | 1,910.0 | 611.5 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 530.0 | 3.15× faster |
| arange | 1,024 elements | 657.2 | 208.0 | 3.16× faster |
| integer power | 1,024 elements, int64 | 1,480.7 | 467.6 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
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
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,800.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| fliplr | 1,024 elements | 294.5 | 93.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 4,700.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| fliplr | 3 elements | 295.5 | 93.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| nanmin | 1,024 elements, finite/NaN | 1,946.5 | 611.5 | 3.18× faster |
| trace | 32 × 32 | 807.5 | 253.5 | 3.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 470.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 15,800.0 | 4,940.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,250.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 880.0 | 275.0 | 3.20× faster |
| cumprod | 1,024 elements | 4,409.6 | 1,374.4 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 570.0 | 3.21× faster |
| integer operator.power | 1,024 elements, int64 | 1,590.0 | 494.9 | 3.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 700.0 | 3.21× faster |
| frombuffer.offset | 3 elements | 421.0 | 130.5 | 3.23× faster |
| moveaxis | 1 × 3 | 2,069.5 | 640.5 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,516.0 | 5,416.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| Output reuse: std | 512 × 3, float64 | 15,725.0 | 4,845.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 520.0 | 160.0 | 3.25× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 660.0 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,700.0 | 4,500.0 | 3.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,900.0 | 1,500.0 | 3.27× faster |
| positive | 1,024 elements | 613.6 | 187.5 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,600.0 | 3.28× faster |
| divmod | 3 elements | 578.8 | 175.8 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 4,500.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 380.0 | 3.32× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,685.0 | 4,730.0 | 3.32× faster |
| isneginf | 1,024 elements | 1,259.0 | 379.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,661.1 | 497.6 | 3.34× faster |
| trace | 1 × 3 | 809.5 | 242.0 | 3.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 2,115.0 | 3.35× faster |
| int64 | scalar 1,024 | 238.0 | 71.0 | 3.35× faster |
| frombuffer.offset | 1,024 elements | 440.5 | 131.0 | 3.36× faster |
| flatnonzero | 3 elements | 774.5 | 230.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| intp | scalar 3 | 237.5 | 70.5 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 503.4 | 149.4 | 3.37× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 970.0 | 3.37× faster |
| random.randint | 1,024 elements | 9,333.0 | 2,765.5 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| int64 | scalar 3 | 238.5 | 70.5 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| intp | scalar 1,024 | 239.0 | 70.5 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,150.0 | 3.40× faster |
| Array method: prod | 1,024 elements | 1,687.0 | 496.5 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 350.0 | 3.40× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 625.0 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 2,220.0 | 3.41× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,060.0 | 310.0 | 3.42× faster |
| array equal | 3 elements | 961.0 | 281.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| matmul | 3 elements | 455.6 | 133.1 | 3.42× faster |
| integer mod | 1,024 elements, int64 | 1,615.4 | 471.8 | 3.42× faster |
| mod | 1,024 elements | 4,887.1 | 1,426.2 | 3.43× faster |
| Array method: any | 1,024 elements | 901.0 | 262.5 | 3.43× faster |
| integer remainder | 1,024 elements, int64 | 1,618.0 | 470.8 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 275.0 | 3.45× faster |
| diff | 1,024 elements | 1,727.0 | 499.5 | 3.46× faster |
| broadcast arrays | 3 elements | 997.5 | 288.0 | 3.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,750.0 | 3.49× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 550.0 | 3.49× faster |
| identity | 32 × 32 | 1,508.0 | 431.5 | 3.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 595.0 | 3.50× faster |
| stack | 3 elements | 1,314.8 | 375.8 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 300.0 | 3.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 180.0 | 3.50× faster |
| Array protocol: iter | 3 int64 elements | 472.5 | 134.9 | 3.50× faster |
| argmax | 1,024 elements | 1,082.5 | 309.0 | 3.50× faster |
| ix  | 1,024 elements | 1,669.3 | 476.4 | 3.50× faster |
| log10 | 1,024 elements | 5,267.0 | 1,501.0 | 3.51× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,655.0 | 1,605.0 | 3.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 610.0 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 505.0 | 3.52× faster |
| meshgrid | two 32-element vectors | 8,072.5 | 2,288.0 | 3.53× faster |
| Array method: sum | 3 elements | 371.2 | 105.2 | 3.53× faster |
| diff | 3 elements | 1,482.5 | 420.0 | 3.53× faster |
| moveaxis | 16 × 64 | 2,061.0 | 581.5 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| random.rand | 3 elements | 462.5 | 130.0 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| Arguments: index range | 8 × 3, float64 | 1,500.0 | 420.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,050.0 | 1,410.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,450.0 | 1,800.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: fromiter count | 512 Python integers | 6,965.0 | 1,940.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 275.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 1,900.0 | 3.61× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,010.0 | 280.0 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 496.4 | 137.5 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 490.0 | 3.61× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,400.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 506.2 | 139.7 | 3.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,175.0 | 600.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| nonzero | 1,024 elements | 2,329.5 | 641.5 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.0 | 490.0 | 3.63× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 506.7 | 138.9 | 3.65× faster |
| remainder | 1,024 elements | 4,951.8 | 1,357.0 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 517.1 | 141.6 | 3.65× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,085.0 | 1,940.0 | 3.65× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.2 | 138.6 | 3.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 470.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| Output reuse: mean | 512 × 3, float64 | 6,320.0 | 1,710.0 | 3.70× faster |
| 3D vector addition | indexed row, tuple as left operand | 519.8 | 140.5 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 200.0 | 3.70× faster |
| broadcast arrays | 1,024 elements | 1,059.5 | 285.5 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.7 | 136.5 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.0 | 136.7 | 3.72× faster |
| Arguments: interp period | 512 elements | 11,549.9 | 3,100.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 522.8 | 140.1 | 3.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.3 | 134.5 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| ix  | 3 elements | 1,678.8 | 446.5 | 3.76× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 810.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.1 | 139.3 | 3.78× faster |
| linspace: dtype=int64 | 512 samples | 3,940.0 | 1,040.0 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 435.2 | 114.8 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 524.9 | 138.4 | 3.79× faster |
| where | 1,024 elements | 1,056.1 | 278.2 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 4,500.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 546.7 | 143.2 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.6 | 137.8 | 3.82× faster |
| flatnonzero | 1,024 elements | 2,699.5 | 705.0 | 3.83× faster |
| ones like | 1,024 elements | 1,149.0 | 300.0 | 3.83× faster |
| linalg.norm | 1,024 elements | 1,193.4 | 311.5 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,730.0 | 1,230.0 | 3.85× faster |
| Arguments: ones like shape | 8 × 3, float64 | 885.0 | 230.0 | 3.85× faster |
| linspace: dtype=bool | 512 samples | 3,810.0 | 990.0 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,770.0 | 1,235.0 | 3.86× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 850.0 | 220.0 | 3.86× faster |
| squared distance | 1,024 elements | 1,265.8 | 327.4 | 3.87× faster |
| integer operator.matmul | 3 elements, int64 | 478.6 | 123.6 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 800.0 | 3.88× faster |
| take | 3 elements | 698.5 | 180.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,309.9 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 210.0 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 412.4 | 105.6 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| rollaxis | 1 × 3 | 527.5 | 134.5 | 3.92× faster |
| 2D vector addition | existing row, tuple as right operand | 430.1 | 109.6 | 3.92× faster |
| identity | 2 × 2 | 1,208.0 | 307.5 | 3.93× faster |
| where | 3 elements | 492.0 | 125.2 | 3.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 570.0 | 3.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 419.8 | 106.8 | 3.93× faster |
| 3D vector addition | existing row, tuple as left operand | 449.1 | 113.7 | 3.95× faster |
| broadcast shapes | 1,024 elements | 978.5 | 247.5 | 3.95× faster |
| rollaxis | 16 × 64 | 533.0 | 134.5 | 3.96× faster |
| hstack | 1,024 elements | 1,370.0 | 345.2 | 3.97× faster |
| ravel multi index | 3 elements | 689.0 | 173.5 | 3.97× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,470.0 | 370.0 | 3.97× faster |
| 2D vector addition | existing row, tuple as left operand | 449.2 | 112.9 | 3.98× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.0 | 560.0 | 3.98× faster |
| 3D vector subtraction | existing row, tuple as left operand | 460.8 | 115.5 | 3.99× faster |
| 2D vector addition | indexed row, tuple as left operand | 553.5 | 138.6 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,250.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 550.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.1 | 107.3 | 4.03× faster |
| vecdot | 3 elements | 443.0 | 110.0 | 4.03× faster |
| expand dims | 1,024 elements | 1,180.5 | 293.0 | 4.03× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,780.0 | 7,140.0 | 4.03× faster |
| broadcast shapes | 3 elements | 994.0 | 246.5 | 4.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 441.0 | 109.1 | 4.04× faster |
| Output reuse: argmax | 8 × 3, float64 | 850.0 | 210.0 | 4.05× faster |
| deg2rad | 1,024 elements | 1,184.2 | 292.0 | 4.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 436.7 | 107.5 | 4.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 700.0 | 4.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 431.4 | 105.5 | 4.09× faster |
| matmul | 1,024 elements | 930.6 | 227.2 | 4.10× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,808.0 | 5,312.8 | 4.10× faster |
| fromiter | 1,024 elements | 14,662.0 | 3,568.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.5 | 105.4 | 4.11× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 800.0 | 4.12× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,820.0 | 7,455.0 | 4.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,300.0 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 442.1 | 106.4 | 4.16× faster |
| 3D vector addition | existing row, tuple as right operand | 446.4 | 107.4 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| isposinf | 1,024 elements | 1,583.0 | 378.0 | 4.19× faster |
| integer divide | 3 elements, int64 | 509.0 | 121.5 | 4.19× faster |
| Array method: all | 3 elements | 602.7 | 143.8 | 4.19× faster |
| expand dims | 3 elements | 1,221.0 | 290.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,310.0 | 310.0 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.7 | 106.0 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,510.0 | 2,005.0 | 4.24× faster |
| bincount | 1,024 elements | 1,261.5 | 297.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,150.0 | 4.26× faster |
| radians | 1,024 elements | 1,251.7 | 293.5 | 4.26× faster |
| broadcast to | 3 elements | 1,713.0 | 401.0 | 4.27× faster |
| integer true divide | 3 elements, int64 | 518.6 | 121.2 | 4.28× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,300.0 | 3,575.0 | 4.28× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.8 | 102.7 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,350.0 | 1,015.0 | 4.29× faster |
| Output reuse: argmin | 8 × 3, float64 | 860.0 | 200.0 | 4.30× faster |
| Output reuse: var | 512 × 3, float64 | 14,920.0 | 3,465.0 | 4.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,250.0 | 4.31× faster |
| zeros like: dtype=bool | 8 elements | 820.0 | 190.0 | 4.32× faster |
| Arguments: var correction | 512 × 3, float64 | 15,195.0 | 3,520.0 | 4.32× faster |
| 2D vector cross product | pre-existing rows | 333.7 | 77.3 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 560.0 | 4.34× faster |
| broadcast to | 1,024 elements | 1,758.5 | 404.0 | 4.35× faster |
| unique: return index | 512 elements | 8,665.0 | 1,990.0 | 4.35× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,204.9 | 5,980.0 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.0 | 390.0 | 4.41× faster |
| cumsum | 1,024 elements | 4,707.5 | 1,066.5 | 4.41× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 200.0 | 4.45× faster |
| array split | 1,024 elements | 4,800.0 | 1,074.5 | 4.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,055.0 | 4.47× faster |
| argwhere | 1,024 elements | 3,453.6 | 770.5 | 4.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,965.0 | 880.0 | 4.51× faster |
| around | 1,024 elements | 930.5 | 206.5 | 4.51× faster |
| Array protocol: iter | 1,024 int64 elements | 22,200.0 | 4,918.8 | 4.51× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,020.0 | 890.0 | 4.52× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 280.0 | 4.54× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,475.0 | 325.0 | 4.54× faster |
| full like | 3 elements | 685.5 | 151.0 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,055.0 | 5,950.0 | 4.55× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 620.0 | 4.55× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,845.0 | 1,065.0 | 4.55× faster |
| clip | 1,024 elements | 1,618.6 | 354.9 | 4.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| Output reuse: stack | 512 × 3, float64 | 4,745.0 | 1,040.0 | 4.56× faster |
| full | 3 elements | 556.0 | 121.5 | 4.58× faster |
| ptp | 1,024 elements | 1,789.0 | 389.5 | 4.59× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,370.0 | 3,345.0 | 4.59× faster |
| array split | 3 elements | 4,137.5 | 899.5 | 4.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,150.0 | 900.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| split | 3 elements | 4,805.5 | 1,038.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 500.0 | 4.66× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 180.0 | 4.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,895.0 | 620.0 | 4.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,495.0 | 320.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 650.0 | 4.69× faster |
| zeros like: dtype=float | 512 elements | 1,010.0 | 215.0 | 4.70× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 385.0 | 4.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 850.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: prod | 512 × 3, float64 | 4,480.0 | 950.0 | 4.72× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 180.0 | 4.72× faster |
| split | 1,024 elements | 5,416.0 | 1,146.0 | 4.73× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,215.0 | 1,100.0 | 4.74× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 310.0 | 4.74× faster |
| meshgrid | two 3-element vectors | 7,672.0 | 1,617.5 | 4.74× faster |
| Output reuse: take | 512 × 3, float64 | 2,040.0 | 430.0 | 4.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,805.0 | 380.0 | 4.75× faster |
| interp.unordered | 3 elements | 575.0 | 121.0 | 4.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,045.0 | 430.0 | 4.76× faster |
| integer operator.true divide | 3 elements, int64 | 582.9 | 122.3 | 4.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| interp | 1,024 elements | 3,330.5 | 697.0 | 4.78× faster |
| round | 1,024 elements | 880.1 | 184.1 | 4.78× faster |
| operator.matmul | 3 elements | 481.0 | 100.0 | 4.81× faster |
| 2D vector dot product | pre-existing rows | 356.7 | 74.0 | 4.82× faster |
| interp | 3 elements | 577.5 | 119.5 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,400.0 | 4.83× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 210.0 | 4.86× faster |
| vecdot | 1,024 elements | 884.5 | 181.5 | 4.87× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,400.0 | 4.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| distance | 1,024 elements | 1,850.1 | 379.2 | 4.88× faster |
| repeat | 3 elements | 727.0 | 148.5 | 4.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 210.0 | 4.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.0 | 800.0 | 4.94× faster |
| dot | 3 elements | 369.6 | 74.5 | 4.96× faster |
| prod | 1,024 elements | 2,336.5 | 470.5 | 4.97× faster |
| array | 1,024 elements | 18,525.0 | 3,724.3 | 4.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 800.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| operator.matmul | 1,024 elements | 910.0 | 182.0 | 5.00× faster |
| 3D vector dot product | pre-existing rows | 374.4 | 74.7 | 5.01× faster |
| Array method: mean | 1,024 elements | 1,641.0 | 326.0 | 5.03× faster |
| dot | 1,024 elements | 791.3 | 156.1 | 5.07× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,775.0 | 350.0 | 5.07× faster |
| degrees | 1,024 elements | 1,187.5 | 233.6 | 5.08× faster |
| rad2deg | 1,024 elements | 1,192.7 | 233.4 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 340.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| inner | 1,024 elements | 920.5 | 178.0 | 5.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,410.0 | 460.0 | 5.24× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 470.0 | 5.26× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 150.0 | 5.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,700.0 | 5.31× faster |
| squared length | 1,024 elements | 823.0 | 154.1 | 5.34× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 440.0 | 5.34× faster |
| determinant | 32 × 32 | 6,264.3 | 1,169.7 | 5.36× faster |
| std | 1,024 elements | 6,239.0 | 1,162.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| inner | 3 elements | 504.0 | 93.5 | 5.39× faster |
| linalg.det | 32 × 32 | 6,373.3 | 1,172.2 | 5.44× faster |
| diagflat | 32 elements | 3,001.5 | 549.0 | 5.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,445.0 | 630.0 | 5.47× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,755.0 | 320.0 | 5.48× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| 3D vector squared length | pre-existing rows | 389.0 | 70.7 | 5.50× faster |
| 2D vector squared length | pre-existing rows | 386.2 | 69.8 | 5.53× faster |
| squared length | 3 elements | 388.6 | 69.8 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 280.0 | 5.57× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.0 | 530.0 | 5.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Array method: mean | 3 elements | 1,475.0 | 261.5 | 5.64× faster |
| amax | 1,024 elements | 1,118.5 | 197.9 | 5.65× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,325.0 | 1,285.0 | 5.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,360.0 | 930.0 | 5.76× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| argmin | 1,024 elements | 1,087.0 | 187.5 | 5.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,295.0 | 1,250.0 | 5.84× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 440.0 | 5.86× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| ravel multi index | 1,024 elements | 3,803.5 | 644.0 | 5.91× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,005.0 | 170.0 | 5.91× faster |
| amin | 1,024 elements | 1,111.6 | 187.1 | 5.94× faster |
| hstack | 3 elements | 892.4 | 149.5 | 5.97× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,925.0 | 2,830.0 | 5.98× faster |
| Arguments: unique options | 512 elements | 16,755.0 | 2,800.0 | 5.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,520.0 | 1,410.0 | 6.04× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Array protocol: contains | 1,024 int64 elements | 1,244.7 | 205.6 | 6.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,850.0 | 470.0 | 6.06× faster |
| Output reuse: prod | 8 × 3, float64 | 1,275.0 | 210.0 | 6.07× faster |
| Output reuse: take | 8 × 3, float64 | 1,095.0 | 180.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,630.0 | 1,740.0 | 6.11× faster |
| isclose | 1,024 elements | 10,819.5 | 1,770.0 | 6.11× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,595.0 | 1,730.0 | 6.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,985.0 | 1,785.0 | 6.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| ones | 3 elements | 570.7 | 91.3 | 6.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,010.0 | 480.0 | 6.27× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,350.0 | 1,800.0 | 6.31× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,955.0 | 310.0 | 6.31× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,720.0 | 270.0 | 6.37× faster |
| linspace | 1,024 elements | 3,120.4 | 489.4 | 6.38× faster |
| argmax | 3 elements | 797.0 | 125.0 | 6.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,080.0 | 2,200.0 | 6.40× faster |
| Output reuse: sum | 8 × 3, float64 | 1,410.0 | 220.0 | 6.41× faster |
| around | 3 elements | 768.0 | 119.5 | 6.43× faster |
| argmin | 3 elements | 807.5 | 124.0 | 6.51× faster |
| Output reuse: isneginf | 8 × 3, float64 | 915.0 | 140.0 | 6.54× faster |
| zeros like | 1,024 elements | 964.8 | 146.9 | 6.57× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 440.0 | 6.57× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,910.0 | 440.0 | 6.61× faster |
| Output reuse: any | 8 × 3, float64 | 1,455.0 | 220.0 | 6.61× faster |
| sum | 1,024 elements | 1,143.4 | 170.5 | 6.71× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,889.9 | 430.0 | 6.72× faster |
| outer | 3 elements | 1,138.0 | 169.0 | 6.73× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 200.0 | 6.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| Output reuse: amin | 8 × 3, float64 | 1,510.0 | 220.0 | 6.86× faster |
| unique: return index | 8 elements | 2,820.0 | 410.0 | 6.88× faster |
| Output reuse: all | 8 × 3, float64 | 1,450.0 | 210.0 | 6.90× faster |
| linspace: dtype=float64 | 8 samples | 2,840.0 | 410.0 | 6.93× faster |
| tile | 1,024 elements | 2,408.5 | 347.0 | 6.94× faster |
| random.uniform | 3 elements | 1,225.5 | 176.5 | 6.94× faster |
| searchsorted | 3 elements | 678.5 | 97.5 | 6.96× faster |
| ones like | 3 elements | 877.0 | 126.0 | 6.96× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,700.0 | 7.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,330.0 | 190.0 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 922.0 | 131.5 | 7.01× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,650.0 | 1,800.0 | 7.03× faster |
| round | 3 elements | 666.0 | 94.4 | 7.06× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 150.0 | 7.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,659.9 | 4,000.0 | 7.16× faster |
| allclose | 1,024 elements | 11,840.5 | 1,651.5 | 7.17× faster |
| diagflat | 3 elements | 2,675.0 | 372.5 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,130.0 | 4,035.0 | 7.22× faster |
| linspace: dtype=int64 | 8 samples | 3,260.0 | 450.0 | 7.24× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,235.0 | 4,165.0 | 7.26× faster |
| isneginf | 3 elements | 942.0 | 129.0 | 7.30× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,035.0 | 1,760.0 | 7.41× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,340.0 | 180.0 | 7.44× faster |
| any | 3 elements | 1,326.0 | 176.0 | 7.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 350.0 | 7.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 950.0 | 7.58× faster |
| ptp | 3 elements | 1,563.5 | 205.0 | 7.63× faster |
| zeros like | 3 elements | 720.7 | 93.4 | 7.72× faster |
| linspace: dtype=bool | 8 samples | 3,250.0 | 420.0 | 7.74× faster |
| interp.unordered | 1,024 elements | 42,785.5 | 5,485.5 | 7.80× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,600.0 | 7.81× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,880.0 | 240.0 | 7.83× faster |
| cumsum | 3 elements | 1,118.0 | 142.5 | 7.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 700.0 | 7.86× faster |
| Arguments: interp period | 8 elements | 5,834.9 | 740.0 | 7.88× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,490.0 | 440.0 | 7.93× faster |
| prod | 3 elements | 1,050.0 | 132.0 | 7.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,080.0 | 3,625.0 | 8.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,905.0 | 3,600.0 | 8.03× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,850.0 | 230.0 | 8.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 180.0 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 800.0 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| nansum | 1,024 elements, finite/NaN | 4,791.5 | 588.5 | 8.14× faster |
| amax | 3 elements | 918.8 | 112.5 | 8.17× faster |
| linspace: endpoint=False | 8 samples | 2,535.0 | 310.0 | 8.18× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,910.0 | 230.0 | 8.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,835.0 | 3,470.0 | 8.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,255.0 | 3,390.0 | 8.33× faster |
| 2D vector squared distance | pre-existing rows | 608.7 | 73.0 | 8.34× faster |
| indices | 2 × 2 | 1,783.5 | 211.5 | 8.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,140.0 | 3,440.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| any | 1,024 elements | 1,506.5 | 175.0 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| cumprod | 3 elements | 946.1 | 108.5 | 8.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| amin | 3 elements | 969.4 | 110.2 | 8.80× faster |
| 3D vector squared distance | pre-existing rows | 642.5 | 72.9 | 8.81× faster |
| interp.periodic | 3 elements | 5,883.5 | 666.0 | 8.83× faster |
| mean | 1,024 elements | 2,049.0 | 231.0 | 8.87× faster |
| squared distance | 3 elements | 640.5 | 72.1 | 8.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| cross | 1,024 × 3 | 16,090.0 | 1,786.6 | 9.01× faster |
| isposinf | 3 elements | 1,165.0 | 129.0 | 9.03× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,465.0 | 270.0 | 9.13× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| sum | 3 elements | 1,004.0 | 109.6 | 9.16× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,480.0 | 270.0 | 9.19× faster |
| roll | 1,024 elements | 4,932.5 | 533.5 | 9.25× faster |
| clip | 3 elements | 1,310.8 | 140.8 | 9.31× faster |
| fabs | 1,024 elements | 2,275.5 | 240.5 | 9.46× faster |
| linalg.norm | 3 elements | 760.1 | 79.9 | 9.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: any | 512 × 3, float64 | 4,935.0 | 510.0 | 9.68× faster |
| 3D vector length (norm) | pre-existing rows | 775.9 | 79.9 | 9.71× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,040.0 | 210.0 | 9.71× faster |
| 2D vector length (norm) | pre-existing rows | 794.5 | 80.2 | 9.91× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,685.0 | 170.0 | 9.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 3D vector distance | pre-existing rows | 1,045.1 | 101.9 | 10.26× faster |
| distance | 3 elements | 1,043.9 | 101.7 | 10.26× faster |
| 2D vector distance | pre-existing rows | 1,056.1 | 102.0 | 10.35× faster |
| Output reuse: mean | 8 × 3, float64 | 2,385.0 | 230.0 | 10.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,526.0 | 1,866.5 | 10.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| all | 3 elements | 1,146.2 | 109.1 | 10.51× faster |
| Output reuse: all | 512 × 3, float64 | 5,065.0 | 480.0 | 10.55× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,890.0 | 800.0 | 11.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,115.0 | 190.0 | 11.13× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,750.0 | 600.0 | 11.25× faster |
| nansum | 3 elements, finite/NaN | 2,561.0 | 226.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,921.5 | 1,666.0 | 11.36× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 280.0 | 11.57× faster |
| mean | 3 elements | 1,894.0 | 163.5 | 11.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,250.0 | 600.0 | 12.08× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,350.0 | 600.0 | 12.25× faster |
| random.randint | 3 elements | 2,892.5 | 228.5 | 12.66× faster |
| determinant | 3 × 3 | 1,491.6 | 116.5 | 12.80× faster |
| linalg.det | 3 × 3 | 1,509.7 | 116.3 | 12.98× faster |
| 3D vector normalization | pre-existing rows | 1,193.4 | 91.5 | 13.04× faster |
| linspace | 3 elements | 2,431.0 | 184.9 | 13.15× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,010.0 | 2,130.0 | 13.15× faster |
| normalize | 3 elements | 1,163.1 | 88.3 | 13.17× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,920.0 | 220.0 | 13.27× faster |
| 2D vector normalization | pre-existing rows | 1,198.2 | 90.0 | 13.31× faster |
| Arguments: unique equal nan | 8 elements | 5,000.0 | 370.0 | 13.51× faster |
| roll | 3 elements | 4,645.0 | 341.5 | 13.60× faster |
| Output reuse: std | 8 × 3, float64 | 6,055.0 | 440.0 | 13.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,095.0 | 2,110.0 | 13.79× faster |
| Output reuse: var | 8 × 3, float64 | 5,695.0 | 410.0 | 13.89× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,365.0 | 2,140.0 | 14.19× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,970.0 | 2,090.0 | 14.34× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,954.9 | 2,080.0 | 14.40× faster |
| unique: return counts | 8 elements | 5,190.0 | 360.0 | 14.42× faster |
| mean function: out | 512 × 4 × 3, float64 | 31,660.0 | 2,170.0 | 14.59× faster |
| tile | 3 elements | 2,134.5 | 146.0 | 14.62× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 31,650.0 | 2,160.0 | 14.65× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,594.9 | 2,210.0 | 14.75× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,320.0 | 560.0 | 14.86× faster |
| argwhere | 3 elements | 1,644.4 | 109.4 | 15.03× faster |
| Arguments: unique options | 8 elements | 8,840.0 | 580.0 | 15.24× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,415.0 | 350.0 | 15.47× faster |
| Array protocol: contains | 3 int64 elements | 1,068.2 | 66.4 | 16.09× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,690.0 | 350.0 | 16.26× faster |
| nanmax | 3 elements, finite/NaN | 1,762.0 | 108.0 | 16.31× faster |
| Arguments: var correction | 8 × 3, float64 | 5,405.0 | 330.0 | 16.38× faster |
| nanmin | 3 elements, finite/NaN | 1,788.5 | 108.5 | 16.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,340.0 | 560.0 | 16.68× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 330.0 | 16.97× faster |
| Arguments: std correction | 8 × 3, float64 | 5,650.0 | 330.0 | 17.12× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,380.0 | 310.0 | 17.35× faster |
| sum method: out | 512 × 4 × 3, float64 | 29,079.9 | 1,650.0 | 17.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 28,220.0 | 1,565.0 | 18.03× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 30,465.0 | 1,640.0 | 18.58× faster |
| sum function: out | 512 × 4 × 3, float64 | 29,015.0 | 1,545.0 | 18.78× faster |
| unique | 1,024 elements | 8,213.3 | 423.8 | 19.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,280.0 | 800.0 | 20.35× faster |
| std | 3 elements | 5,439.5 | 221.5 | 24.56× faster |
| unique | 3 elements | 5,000.0 | 202.8 | 24.65× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,740.0 | 650.0 | 30.37× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,230.0 | 4,750.0 | 31.00× faster |
| unique: axis=0, return counts | 512 × 2 | 133,514.9 | 4,290.0 | 31.12× faster |
| isclose | 3 elements | 8,792.5 | 268.5 | 32.75× faster |
| unique: axis=0, return index | 8 × 2 | 16,060.0 | 470.0 | 34.17× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,935.0 | 620.0 | 35.38× faster |
| unique: axis=0, return index | 512 × 2 | 138,844.9 | 3,890.0 | 35.69× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,044.9 | 5,020.0 | 37.46× faster |
| unique: axis=0, return counts | 8 × 2 | 18,230.0 | 480.0 | 37.98× faster |
| allclose | 3 elements | 9,902.0 | 150.0 | 66.01× faster |
| cross | 3 elements | 11,191.5 | 95.7 | 116.94× faster |
| 3D vector cross product | pre-existing rows | 10,961.5 | 92.1 | 119.02× faster |
| Array protocol: repr | 3 int64 elements | 13,505.0 | 103.8 | 130.11× faster |
| coplanar | 4 points | 13,850.0 | 50.5 | 274.26× faster |
| coplanar | 1,024 points | 764,433.4 | 1,030.0 | 742.17× faster |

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
