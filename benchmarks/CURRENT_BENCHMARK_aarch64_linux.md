# nvarray full benchmark (aarch64, linux)

**2026-12-16 02:21 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.39× faster** · Average nvarray vs NumPy: **3.97× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 70.5 | 74.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 69.5 | 72.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.5 | 73.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 70.0 | 72.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 54.9 | 55.4 | 1.01× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 213.1 | 214.8 | 1.01× slower |
| zeros **NumPy wins** | 1,024 elements | 207.9 | 208.3 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 56.3 | 56.2 | 1.00× faster |
| Array method: tolist | 3 elements | 135.3 | 134.5 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,984.1 | 72,167.1 | 1.01× faster |
| Array method: tolist | 1,024 elements | 17,282.0 | 17,020.0 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,973.5 | 83,487.6 | 1.04× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,194.1 | 67,980.6 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: transpose | 1,024 elements | 186.5 | 173.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array method: transpose | 3 elements | 187.0 | 164.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 273.9 | 239.4 | 1.14× faster |
| Array method: tobytes | 3 elements | 101.7 | 88.6 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,554.1 | 50,821.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.5 | 195.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.0 | 123.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,281.4 | 1,073.5 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.4 | 1,232.2 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| fromiter | 1,024 elements | 13,453.5 | 11,101.5 | 1.21× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 5,680.0 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 650.0 | 1.23× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,015.0 | 10,570.0 | 1.23× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,800.0 | 1.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,955.0 | 10,395.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,696.0 | 1,355.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 166.8 | 132.2 | 1.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,235.0 | 10,435.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 111.1 | 87.4 | 1.27× faster |
| Array method: ravel | 3 elements | 111.6 | 87.1 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.0 | 140.0 | 1.29× faster |
| true divide | 1,024 elements | 459.6 | 356.5 | 1.29× faster |
| concatenate | 3 elements | 404.0 | 313.0 | 1.29× faster |
| Output reuse: isfinite | 512 × 3, float64 | 465.0 | 360.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,300.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| unique | 1,024 elements | 8,212.3 | 6,273.6 | 1.31× faster |
| empty | 1,024 elements | 150.5 | 113.5 | 1.33× faster |
| squeeze | 1 × 3 | 233.0 | 175.5 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| nvarray | 3 elements | 130.1 | 97.5 | 1.33× faster |
| divide | 1,024 elements | 455.0 | 338.8 | 1.34× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 260.0 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 520.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| arange | 1,024 elements | 662.3 | 485.5 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,387.2 | 1,014.6 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 400.0 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 610.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| nvarray | 1,024 elements | 202.4 | 145.6 | 1.39× faster |
| maximum | 1,024 elements | 473.5 | 340.5 | 1.39× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 345.0 | 1.39× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 280.0 | 1.39× faster |
| flip | 1,024 elements | 344.5 | 246.5 | 1.40× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,580.0 | 2,560.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 300.0 | 1.40× faster |
| count nonzero | 1,024 elements | 507.0 | 362.0 | 1.40× faster |
| Arguments: fromiter count | 8 Python integers | 575.0 | 410.0 | 1.40× faster |
| atleast 1d | 3 elements | 215.0 | 153.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,435.0 | 5,270.0 | 1.41× faster |
| minimum | 1,024 elements | 458.4 | 324.7 | 1.41× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 340.0 | 1.41× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 450.0 | 1.42× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,345.0 | 945.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,600.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| logical xor | 1,024 elements | 853.5 | 596.6 | 1.43× faster |
| empty | 3 elements | 125.2 | 87.4 | 1.43× faster |
| flip | 3 elements | 350.5 | 244.5 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| atleast 1d | 1,024 elements | 221.0 | 154.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,300.0 | 1.44× faster |
| concatenate | 1,024 elements | 740.0 | 514.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| zeros | 3 elements | 129.8 | 89.7 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,195.9 | 825.8 | 1.45× faster |
| isinf | 1,024 elements | 358.5 | 247.5 | 1.45× faster |
| var | 3 elements | 4,751.0 | 3,274.0 | 1.45× faster |
| multiply | 1,024 elements | 429.3 | 295.8 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 800.0 | 550.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 6,600.0 | 1.45× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 480.0 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 650.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,860.1 | 1,954.0 | 1.46× faster |
| random.seed | seed value | 1,398.0 | 951.0 | 1.47× faster |
| isnan | 1,024 elements | 363.5 | 247.0 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,209.7 | 821.3 | 1.47× faster |
| Array method: copy | 3 elements | 167.3 | 113.4 | 1.48× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,210.0 | 1,490.0 | 1.48× faster |
| Array method: reshape | 3 elements | 168.4 | 113.5 | 1.48× faster |
| add | 1,024 elements | 443.8 | 298.8 | 1.49× faster |
| deg2rad | 3 elements | 214.3 | 144.0 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 530.0 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,340.0 | 1.49× faster |
| mod | 3 elements | 254.2 | 169.7 | 1.50× faster |
| power | 1,024 elements | 6,853.7 | 4,570.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| frombuffer.writable | 3 elements | 185.0 | 123.0 | 1.50× faster |
| var | 1,024 elements | 5,468.0 | 3,634.0 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 2,006.7 | 1,330.7 | 1.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 785.0 | 520.0 | 1.51× faster |
| Arguments: take clip | 8 × 3, float64 | 770.0 | 510.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,815.0 | 3,850.0 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 635.0 | 420.0 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,800.0 | 3,830.0 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 455.0 | 300.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| sqrt | 1,024 elements | 605.1 | 397.6 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| where(condition): 1d | 8 elements | 305.0 | 200.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,670.0 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,270.0 | 830.0 | 1.53× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 620.0 | 1.53× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 417.4 | 272.2 | 1.53× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 119.5 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 401.9 | 261.5 | 1.54× faster |
| pow | 3 elements | 256.5 | 166.8 | 1.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,717.8 | 1,116.9 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,637.5 | 1,064.4 | 1.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| integer less | 1,024 elements, int64 | 401.6 | 260.9 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,640.8 | 1,065.7 | 1.54× faster |
| float64 | scalar 3 | 124.0 | 80.5 | 1.54× faster |
| random.rand | 1,024 elements | 3,863.5 | 2,501.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 2,100.0 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| float64 | scalar 1,024 | 124.0 | 80.0 | 1.55× faster |
| Array method: copy | 1,024 elements | 316.4 | 203.9 | 1.55× faster |
| power | 3 elements | 257.9 | 166.1 | 1.55× faster |
| bincount | 3 elements | 250.0 | 161.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| greater | 1,024 elements | 402.3 | 258.6 | 1.56× faster |
| radians | 3 elements | 214.7 | 137.8 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| less | 1,024 elements | 404.3 | 258.8 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 375.0 | 240.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,850.0 | 3,100.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| pow | 1,024 elements | 6,799.3 | 4,340.5 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 609.2 | 388.8 | 1.57× faster |
| equal | 1,024 elements | 405.1 | 258.1 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 409.4 | 260.6 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| take | 1,024 elements | 1,303.5 | 829.0 | 1.57× faster |
| Array method: flatten | 1,024 elements | 332.4 | 210.5 | 1.58× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 810.0 | 1.58× faster |
| degrees | 3 elements | 215.4 | 136.3 | 1.58× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| array | 3 elements | 230.7 | 145.8 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 600.0 | 1.58× faster |
| iterable | 3 elements | 111.0 | 70.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| fromiter | 3 elements | 430.0 | 270.5 | 1.59× faster |
| floor divide | 1,024 elements | 4,820.6 | 3,026.0 | 1.59× faster |
| Output reuse: floor | 512 × 3, float64 | 495.0 | 310.0 | 1.60× faster |
| remainder | 3 elements | 256.5 | 160.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 225.0 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 414.1 | 258.6 | 1.60× faster |
| rad2deg | 3 elements | 216.1 | 134.9 | 1.60× faster |
| iterable | 1,024 elements | 113.0 | 70.5 | 1.60× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 385.0 | 240.0 | 1.60× faster |
| fmax | 1,024 elements | 450.0 | 280.5 | 1.60× faster |
| Array method: all | 1,024 elements | 777.1 | 484.1 | 1.61× faster |
| operator.divmod | 1,024 elements | 2,117.7 | 1,319.2 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 439.0 | 273.1 | 1.61× faster |
| Array method: flatten | 3 elements | 183.8 | 114.3 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,200.0 | 1.61× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,250.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| Array method: astype | 1,024 elements | 469.5 | 291.2 | 1.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,500.0 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 439.2 | 272.1 | 1.61× faster |
| subtract | 3 elements | 243.8 | 150.7 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 425.8 | 262.8 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 424.4 | 261.9 | 1.62× faster |
| add | 3 elements | 243.0 | 149.6 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| fmin | 1,024 elements | 449.0 | 276.0 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 487.5 | 299.3 | 1.63× faster |
| remainder | 1,024 elements | 5,115.7 | 3,136.5 | 1.63× faster |
| round.decimals | 1,024 elements | 2,205.5 | 1,352.0 | 1.63× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.3 | 305.1 | 1.64× faster |
| bitwise xor | 1,024 elements | 480.2 | 293.2 | 1.64× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| mod | 1,024 elements | 4,897.6 | 2,981.8 | 1.64× faster |
| less equal | 1,024 elements | 428.3 | 260.7 | 1.64× faster |
| bitwise and | 1,024 elements | 474.3 | 288.5 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 425.0 | 1.65× faster |
| bitwise or | 1,024 elements | 479.3 | 290.8 | 1.65× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 493.2 | 299.1 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,650.0 | 1,000.0 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 496.7 | 300.7 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 431.5 | 261.2 | 1.65× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 230.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| operator.xor | 1,024 elements | 506.0 | 305.8 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,750.0 | 7,100.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| integer not equal | 1,024 elements, int64 | 438.6 | 264.5 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| arctan | 1,024 elements | 3,436.0 | 2,068.5 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 920.0 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,544.7 | 1,528.6 | 1.66× faster |
| greater equal | 1,024 elements | 428.6 | 257.4 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 480.0 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| multiply | 3 elements | 250.9 | 150.5 | 1.67× faster |
| arcsin | 1,024 elements | 4,077.0 | 2,443.5 | 1.67× faster |
| integer minimum | 1,024 elements, int64 | 429.4 | 257.2 | 1.67× faster |
| around.decimals | 1,024 elements | 2,213.5 | 1,323.0 | 1.67× faster |
| Output reuse: log1p | 8 × 3, float64 | 385.0 | 230.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,150.0 | 1.67× faster |
| isfinite | 1,024 elements | 354.0 | 211.0 | 1.68× faster |
| atleast 2d | 1,024 elements | 398.5 | 237.5 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| trunc | 3 elements | 241.0 | 143.5 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 658.4 | 391.9 | 1.68× faster |
| prod | 1,024 elements | 2,187.0 | 1,300.5 | 1.68× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 555.0 | 330.0 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| vecdot | 1,024 elements | 843.5 | 500.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| signbit | 1,024 elements | 333.0 | 197.0 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,500.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| arcsinh | 1,024 elements | 6,887.5 | 4,062.0 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: astype dtype | 8 × 3, float64 | 255.0 | 150.0 | 1.70× faster |
| fmin.different | 1,024 elements | 416.5 | 244.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,750.0 | 2,200.0 | 1.70× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.9 | 155.9 | 1.71× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,800.0 | 1.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| logical or | 1,024 elements | 752.0 | 440.3 | 1.71× faster |
| fabs | 3 elements | 235.0 | 137.5 | 1.71× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 310.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,950.0 | 2,300.0 | 1.72× faster |
| not equal | 1,024 elements | 441.3 | 256.9 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 290.0 | 1.72× faster |
| floor divide | 3 elements | 252.0 | 146.1 | 1.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 550.0 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| trunc | 1,024 elements | 381.0 | 220.5 | 1.73× faster |
| atleast 2d | 3 elements | 394.5 | 228.0 | 1.73× faster |
| left shift | 1,024 elements | 519.4 | 299.9 | 1.73× faster |
| right shift | 1,024 elements | 552.6 | 318.9 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 520.0 | 300.0 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 1,120.0 | 1.74× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 570.0 | 1.74× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 305.0 | 1.74× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 345.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,050.0 | 5,200.0 | 1.74× faster |
| integer operator.not equal | 1,024 elements, int64 | 466.4 | 267.8 | 1.74× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 3,750.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 385.0 | 220.0 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 427.0 | 243.8 | 1.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.8 | 127.2 | 1.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,085.0 | 9,170.0 | 1.75× faster |
| operator.left shift | 1,024 elements | 527.1 | 300.1 | 1.76× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,325.0 | 4,170.0 | 1.76× faster |
| ceil | 1,024 elements | 379.3 | 215.9 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,379.2 | 2,492.2 | 1.76× faster |
| indices | 32 × 32 | 2,370.0 | 1,348.5 | 1.76× faster |
| copysign | 3 elements | 261.0 | 148.5 | 1.76× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 6,300.0 | 1.76× faster |
| square | 3 elements | 239.5 | 136.0 | 1.76× faster |
| operator.right shift | 1,024 elements | 561.6 | 318.8 | 1.76× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| logical and | 1,024 elements | 755.6 | 428.1 | 1.77× faster |
| square | 1,024 elements | 392.0 | 222.0 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| subtract | 1,024 elements | 450.3 | 254.2 | 1.77× faster |
| 2D vector addition | pre-existing rows | 264.0 | 149.0 | 1.77× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.8 | 157.2 | 1.77× faster |
| diagonal | 1 × 3 | 508.0 | 286.0 | 1.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,400.0 | 1.78× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| diagonal | 32 × 32 | 506.0 | 284.0 | 1.78× faster |
| rint | 1,024 elements | 377.0 | 211.5 | 1.78× faster |
| fmin | 3 elements | 269.5 | 151.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 335.0 | 1.79× faster |
| 3D vector subtraction | pre-existing rows | 270.0 | 150.5 | 1.79× faster |
| floor | 1,024 elements | 373.7 | 207.8 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 6,150.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 6,300.0 | 1.81× faster |
| fmax | 3 elements | 275.5 | 152.0 | 1.81× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D vector subtraction | pre-existing rows | 270.8 | 148.7 | 1.82× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 170.0 | 1.82× faster |
| empty like | 3 elements | 212.5 | 116.5 | 1.82× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,450.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,150.0 | 6,100.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 5,900.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 980.0 | 1.84× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,645.0 | 1.84× faster |
| arcsinh | 3 elements | 255.5 | 139.0 | 1.84× faster |
| Output reuse: positive | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| ndim | 3 elements | 160.5 | 87.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,850.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 3D vector addition | pre-existing rows | 279.5 | 151.3 | 1.85× faster |
| sinh | 3 elements | 250.5 | 135.5 | 1.85× faster |
| exp | 1,024 elements | 3,146.0 | 1,701.0 | 1.85× faster |
| ndim | 1,024 elements | 162.0 | 87.5 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,300.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,200.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| arctan2 | 3 elements | 274.2 | 147.6 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| divide | 3 elements | 236.0 | 126.6 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| sqrt out | 8 elements | 280.0 | 150.0 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| Output reuse: negative | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,140.0 | 3,810.0 | 1.87× faster |
| integer add | 1,024 elements, int64 | 471.2 | 251.4 | 1.87× faster |
| integer multiply | 3 elements, int64 | 241.6 | 128.9 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| random.uniform | 1,024 elements | 4,851.5 | 2,584.5 | 1.88× faster |
| copy | 1,024 elements | 455.5 | 242.5 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| integer divmod | 3 elements, int64 | 553.8 | 294.3 | 1.88× faster |
| logical xor | 3 elements | 243.8 | 129.3 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,850.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 5,800.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,800.0 | 1.90× faster |
| frombuffer | 3 elements | 229.5 | 121.0 | 1.90× faster |
| integer subtract | 3 elements, int64 | 241.1 | 127.0 | 1.90× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 790.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| arange | 3 elements | 272.5 | 143.4 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: trunc | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 960.0 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 515.0 | 270.0 | 1.91× faster |
| integer negative | 1,024 elements, int64 | 369.5 | 193.7 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,600.0 | 1.91× faster |
| frombuffer | 1,024 elements | 221.0 | 115.5 | 1.91× faster |
| true divide | 3 elements | 246.4 | 128.7 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,250.0 | 1.92× faster |
| Array method: min | 1,024 elements | 445.4 | 231.8 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,563.4 | 812.9 | 1.92× faster |
| ceil | 3 elements | 220.8 | 114.7 | 1.93× faster |
| logical or | 3 elements | 245.7 | 127.6 | 1.93× faster |
| log10 | 3 elements | 247.5 | 128.5 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,293.3 | 671.2 | 1.93× faster |
| Array method: max | 1,024 elements | 448.1 | 232.5 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 1,502.7 | 778.6 | 1.93× faster |
| operator.divmod | 3 elements | 587.0 | 304.1 | 1.93× faster |
| normalize | 1,024 elements | 1,919.9 | 994.3 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| logical not | 1,024 elements | 709.5 | 366.3 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| arctan | 3 elements | 239.5 | 123.5 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 165.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 340.0 | 1.94× faster |
| rint | 3 elements | 235.0 | 121.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 580.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,509.5 | 774.2 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,210.0 | 620.0 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 229.5 | 117.5 | 1.95× faster |
| abs | 1,024 elements | 368.2 | 188.5 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| maximum | 3 elements | 251.9 | 128.7 | 1.96× faster |
| expm1 | 3 elements | 244.5 | 124.5 | 1.96× faster |
| arcsin | 3 elements | 247.5 | 126.0 | 1.96× faster |
| log1p | 3 elements | 249.5 | 127.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,850.0 | 1.96× faster |
| integer add | 3 elements, int64 | 250.2 | 127.3 | 1.97× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 290.0 | 1.97× faster |
| signbit | 3 elements | 238.0 | 121.0 | 1.97× faster |
| log | 3 elements | 243.0 | 123.5 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: isnan | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| log2 | 3 elements | 238.5 | 121.0 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 517.8 | 262.0 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,315.0 | 4,205.0 | 1.98× faster |
| isfinite | 3 elements | 239.5 | 121.0 | 1.98× faster |
| isnan | 3 elements | 241.5 | 122.0 | 1.98× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 515.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,500.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 3,895.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,650.0 | 2,850.0 | 1.98× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,257.0 | 633.8 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 372.0 | 187.5 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,938.4 | 1,981.2 | 1.99× faster |
| copy | 3 elements | 300.5 | 151.0 | 1.99× faster |
| Array method: astype | 3 elements | 227.0 | 113.9 | 1.99× faster |
| log1p | 1,024 elements | 4,958.0 | 2,482.5 | 2.00× faster |
| column stack | 1,024 elements | 1,769.0 | 885.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 5,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,200.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| bitwise xor | 3 elements | 252.9 | 126.3 | 2.00× faster |
| bitwise or | 3 elements | 244.3 | 121.3 | 2.01× faster |
| right shift | 3 elements | 245.6 | 121.9 | 2.01× faster |
| empty like | 1,024 elements | 242.0 | 120.0 | 2.02× faster |
| exp | 3 elements | 241.0 | 119.5 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 5,900.0 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| isinf | 3 elements | 246.5 | 122.0 | 2.02× faster |
| left shift | 3 elements | 244.2 | 120.7 | 2.02× faster |
| minimum | 3 elements | 259.6 | 128.1 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| integer divide | 1,024 elements, int64 | 1,291.6 | 636.1 | 2.03× faster |
| hypot | 3 elements | 245.5 | 120.7 | 2.03× faster |
| fmin.different | 3 elements | 239.0 | 117.5 | 2.03× faster |
| isscalar | 1,024 elements | 529.5 | 260.0 | 2.04× faster |
| bitwise and | 3 elements | 247.3 | 121.3 | 2.04× faster |
| logical and | 3 elements | 245.3 | 120.3 | 2.04× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 4,950.0 | 2.04× faster |
| integer operator.multiply | 3 elements, int64 | 268.4 | 131.2 | 2.05× faster |
| linalg.norm | 1,024 elements | 1,268.2 | 618.1 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 5,650.0 | 2.05× faster |
| absolute | 1,024 elements | 396.1 | 192.4 | 2.06× faster |
| less equal | 3 elements | 248.3 | 120.5 | 2.06× faster |
| integer operator.negative | 1,024 elements, int64 | 390.8 | 189.6 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,350.0 | 1,140.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,800.0 | 2.07× faster |
| isscalar | 3 elements | 533.0 | 257.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 5,600.0 | 2.07× faster |
| sign | 1,024 elements | 707.5 | 341.5 | 2.07× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,380.0 | 2.07× faster |
| integer pow | 3 elements, int64 | 250.7 | 120.9 | 2.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 530.0 | 2.08× faster |
| integer less equal | 3 elements, int64 | 245.3 | 118.0 | 2.08× faster |
| tan | 1,024 elements | 4,371.8 | 2,102.7 | 2.08× faster |
| expm1 | 1,024 elements | 3,841.0 | 1,847.0 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 263.3 | 126.5 | 2.08× faster |
| sin | 3 elements | 219.2 | 105.3 | 2.08× faster |
| integer less | 3 elements, int64 | 244.2 | 117.3 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| integer power | 3 elements, int64 | 253.3 | 121.5 | 2.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 490.0 | 235.0 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 263.3 | 126.2 | 2.09× faster |
| floor | 3 elements | 228.9 | 109.7 | 2.09× faster |
| tan | 3 elements | 232.5 | 111.4 | 2.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 5,700.0 | 2.09× faster |
| integer remainder | 3 elements, int64 | 241.8 | 115.7 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| negative | 1,024 elements | 393.7 | 188.2 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| arccos | 3 elements | 231.2 | 110.0 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 254.9 | 121.2 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,750.0 | 2.10× faster |
| integer equal | 3 elements, int64 | 246.7 | 117.2 | 2.10× faster |
| cos | 3 elements | 220.2 | 104.6 | 2.11× faster |
| not equal | 3 elements | 250.9 | 118.9 | 2.11× faster |
| integer mod | 3 elements, int64 | 242.3 | 114.8 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,050.0 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 247.7 | 116.9 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,250.0 | 2,000.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,400.0 | 2.12× faster |
| size | 1,024 elements | 197.0 | 92.5 | 2.13× faster |
| integer operator.add | 3 elements, int64 | 270.4 | 126.9 | 2.13× faster |
| integer greater | 3 elements, int64 | 248.5 | 116.6 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,870.0 | 2.14× faster |
| greater | 3 elements | 248.5 | 116.0 | 2.14× faster |
| positive | 3 elements | 216.2 | 100.6 | 2.15× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| integer minimum | 3 elements, int64 | 241.4 | 112.2 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer operator.subtract | 3 elements, int64 | 274.5 | 127.3 | 2.16× faster |
| greater equal | 3 elements | 248.0 | 115.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,250.0 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 5,500.0 | 2.16× faster |
| integer operator.power | 3 elements, int64 | 262.7 | 121.4 | 2.16× faster |
| integer not equal | 3 elements, int64 | 255.3 | 117.9 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: power | 8 × 3, float64 | 585.0 | 270.0 | 2.17× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 520.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,250.0 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| operator.right shift | 3 elements | 265.2 | 121.5 | 2.18× faster |
| bitwise invert | 3 elements | 214.2 | 98.1 | 2.18× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 415.0 | 190.0 | 2.18× faster |
| invert | 3 elements | 214.3 | 98.0 | 2.19× faster |
| size | 3 elements | 199.0 | 91.0 | 2.19× faster |
| operator.xor | 3 elements | 265.7 | 121.5 | 2.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,000.0 | 3,200.0 | 2.19× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,270.0 | 2.19× faster |
| integer negative | 3 elements, int64 | 217.6 | 99.4 | 2.19× faster |
| bitwise not | 3 elements | 215.7 | 98.4 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 200.0 | 2.20× faster |
| integer maximum | 3 elements, int64 | 246.6 | 111.9 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,400.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,300.0 | 2.21× faster |
| less | 3 elements | 264.1 | 119.4 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 6,000.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| equal | 3 elements | 260.4 | 117.1 | 2.22× faster |
| operator.floordiv | 3 elements | 263.4 | 118.1 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.1 | 122.4 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,850.0 | 5,300.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,200.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.0 | 4,400.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,050.0 | 9,400.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 276.7 | 123.5 | 2.24× faster |
| interp.periodic | 1,024 elements | 25,009.0 | 11,159.0 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,650.0 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 277.1 | 123.5 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,550.0 | 690.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,450.0 | 4,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| absolute | 3 elements | 219.0 | 97.2 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 267.7 | 118.8 | 2.25× faster |
| copysign | 1,024 elements | 711.5 | 315.0 | 2.26× faster |
| vstack | 1,024 elements | 1,696.0 | 750.0 | 2.26× faster |
| integer positive | 3 elements, int64 | 227.1 | 100.4 | 2.26× faster |
| hypot | 1,024 elements | 4,225.2 | 1,866.0 | 2.26× faster |
| integer operator.equal | 3 elements, int64 | 266.0 | 117.4 | 2.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 470.0 | 2.28× faster |
| integer operator.greater equal | 3 elements, int64 | 267.3 | 117.1 | 2.28× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,650.0 | 3,350.0 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,540.0 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| sign | 3 elements | 230.2 | 100.4 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 340.0 | 2.29× faster |
| logical not | 3 elements | 228.3 | 99.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| column stack | 3 elements | 1,179.5 | 512.5 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 269.1 | 116.8 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 269.1 | 116.7 | 2.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| sqrt | 3 elements | 224.1 | 97.1 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 740.0 | 320.0 | 2.31× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,230.0 | 530.0 | 2.32× faster |
| integer absolute | 3 elements, int64 | 222.1 | 95.7 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 465.0 | 200.0 | 2.33× faster |
| operator.left shift | 3 elements | 282.6 | 121.4 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,730.0 | 2.33× faster |
| integer operator.positive | 1,024 elements, int64 | 470.0 | 201.5 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 450.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,300.0 | 2.34× faster |
| divmod | 1,024 elements | 5,304.1 | 2,255.8 | 2.35× faster |
| integer abs | 3 elements, int64 | 225.1 | 95.6 | 2.35× faster |
| bitwise not | 1,024 elements | 457.6 | 194.3 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 670.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| 3D vector unary plus | pre-existing rows | 235.8 | 99.6 | 2.37× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| abs | 3 elements | 219.2 | 92.5 | 2.37× faster |
| Array method: max | 3 elements | 352.7 | 148.7 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 463.5 | 195.3 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,790.0 | 2,860.0 | 2.37× faster |
| integer operator.not equal | 3 elements, int64 | 281.2 | 118.4 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| arccos | 1,024 elements | 4,358.4 | 1,832.7 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 465.0 | 195.0 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,550.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| integer operator.positive | 3 elements, int64 | 233.2 | 97.6 | 2.39× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,990.0 | 830.0 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,610.0 | 670.0 | 2.40× faster |
| unravel index | 3 elements | 514.5 | 214.0 | 2.40× faster |
| result type | 1,024 elements | 166.7 | 69.1 | 2.41× faster |
| invert | 1,024 elements | 447.8 | 185.6 | 2.41× faster |
| integer abs | 1,024 elements, int64 | 454.1 | 188.1 | 2.41× faster |
| result type | 3 elements | 166.5 | 68.9 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 430.0 | 2.42× faster |
| negative | 3 elements | 225.5 | 93.1 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| Array method: min | 3 elements | 354.0 | 145.8 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 224.6 | 92.5 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,150.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,250.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| integer operator.negative | 3 elements, int64 | 237.9 | 97.3 | 2.45× faster |
| Array method: prod | 3 elements | 450.0 | 184.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| bitwise invert | 1,024 elements | 450.4 | 183.6 | 2.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,055.0 | 430.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| repeat | 1,024 elements | 1,864.0 | 759.0 | 2.46× faster |
| 2D vector absolute value | pre-existing rows | 227.8 | 92.7 | 2.46× faster |
| nonzero | 3 elements | 407.0 | 165.5 | 2.46× faster |
| searchsorted | 1,024 elements | 9,248.0 | 3,759.0 | 2.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,300.0 | 2.46× faster |
| integer absolute | 1,024 elements, int64 | 461.1 | 187.3 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 970.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| unravel index | 1,024 elements | 1,785.0 | 722.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 474.6 | 191.1 | 2.48× faster |
| diag | 32 elements | 983.5 | 396.0 | 2.48× faster |
| array equiv | 1,024 elements | 1,256.0 | 505.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,900.0 | 2.49× faster |
| 2D vector negation | pre-existing rows | 237.4 | 95.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,420.0 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 246.4 | 98.3 | 2.51× faster |
| round.decimals | 3 elements | 1,591.5 | 634.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,800.0 | 4,700.0 | 2.51× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 310.0 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 247.9 | 98.4 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.0 | 2,400.0 | 2.52× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| vstack | 3 elements | 1,339.5 | 530.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,700.0 | 2.53× faster |
| full | 1,024 elements | 748.0 | 295.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.absolute | 3 elements, int64 | 252.4 | 99.4 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,650.0 | 3,800.0 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 330.0 | 2.55× faster |
| log2 | 1,024 elements | 3,634.0 | 1,424.5 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,250.0 | 4,800.0 | 2.55× faster |
| diag | 3 elements | 755.5 | 296.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,100.0 | 2.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,760.0 | 1,460.0 | 2.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,165.0 | 840.0 | 2.58× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 2,160.0 | 2.58× faster |
| bool | scalar 1,024 | 184.5 | 71.5 | 2.58× faster |
| integer operator.invert | 1,024 elements, int64 | 503.5 | 194.6 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 2,150.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| bool | scalar 3 | 185.5 | 71.5 | 2.59× faster |
| shape | 1,024 elements | 182.0 | 70.0 | 2.60× faster |
| log | 1,024 elements | 3,710.5 | 1,425.0 | 2.60× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,250.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| around.decimals | 3 elements | 1,640.5 | 628.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| sinh | 1,024 elements | 6,436.0 | 2,460.5 | 2.62× faster |
| arctan2 | 1,024 elements | 8,382.2 | 3,195.0 | 2.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| Arguments: unique equal nan | 512 elements | 6,930.0 | 2,640.0 | 2.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 700.0 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 485.0 | 2.64× faster |
| cos | 1,024 elements | 4,232.1 | 1,603.0 | 2.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 295.0 | 2.64× faster |
| reshape | 1,024 elements | 510.5 | 193.0 | 2.65× faster |
| Arguments: reshape copy | 8 × 3, float64 | 820.0 | 310.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 3D vector negation | pre-existing rows | 251.2 | 94.7 | 2.65× faster |
| shape | 3 elements | 182.0 | 68.5 | 2.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 860.0 | 2.66× faster |
| transpose | 16 × 64 | 306.5 | 115.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 690.0 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 810.0 | 2.67× faster |
| Output reuse: equal | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| transpose | 1 × 3 | 307.0 | 115.0 | 2.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,335.0 | 500.0 | 2.67× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 302.0 | 113.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,150.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 4,100.0 | 2.71× faster |
| eye | 32 × 32 | 1,073.0 | 395.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,265.0 | 3,770.0 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,450.0 | 2.72× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 290.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 950.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 950.0 | 2.74× faster |
| divmod | 3 elements | 545.2 | 199.2 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,350.0 | 4,500.0 | 2.74× faster |
| array equal | 1,024 elements | 1,116.5 | 406.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,500.0 | 2.76× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,185.0 | 430.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| sin | 1,024 elements | 4,160.0 | 1,500.4 | 2.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,950.0 | 2.77× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,165.0 | 420.0 | 2.77× faster |
| outer | 1,024 elements | 6,444.5 | 2,322.5 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 5,400.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: sum | 512 × 3, float64 | 4,750.0 | 1,710.0 | 2.78× faster |
| stack | 1,024 elements | 1,839.1 | 661.0 | 2.78× faster |
| eye | 2 × 2 | 796.5 | 286.0 | 2.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,650.0 | 950.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| array equiv | 3 elements | 1,016.5 | 362.5 | 2.80× faster |
| fliplr | 3 elements | 281.0 | 100.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| full like | 1,024 elements | 899.5 | 319.5 | 2.82× faster |
| Arguments: interp period | 512 elements | 9,440.0 | 3,350.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,400.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 900.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 18,025.0 | 6,360.0 | 2.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,675.0 | 590.0 | 2.84× faster |
| count nonzero | 3 elements | 221.5 | 78.0 | 2.84× faster |
| ones | 1,024 elements | 821.2 | 288.3 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 5,300.0 | 2.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 381.3 | 132.7 | 2.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,767.5 | 613.5 | 2.88× faster |
| Array method: any | 3 elements | 753.5 | 261.5 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,470.0 | 510.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 5,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 770.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,784.5 | 612.0 | 2.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 525.0 | 180.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 5,050.0 | 2.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,350.0 | 2,500.0 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 720.0 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,150.0 | 2.98× faster |
| sort | 3 elements, non-monotonic | 564.5 | 189.5 | 2.98× faster |
| reshape | 3 elements | 520.0 | 174.0 | 2.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 850.0 | 3.00× faster |
| isneginf | 1,024 elements | 1,074.0 | 358.0 | 3.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,105.0 | 5,025.0 | 3.01× faster |
| trace | 32 × 32 | 764.0 | 253.5 | 3.01× faster |
| all | 1,024 elements | 1,353.3 | 445.7 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| Array protocol: iter | 3 int64 elements | 462.8 | 151.5 | 3.05× faster |
| trace | 1 × 3 | 744.5 | 243.5 | 3.06× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| Array method: sum | 1,024 elements | 546.4 | 176.8 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,950.0 | 3.09× faster |
| intp | scalar 1,024 | 218.0 | 70.5 | 3.09× faster |
| Output reuse: std | 512 × 3, float64 | 15,105.0 | 4,880.0 | 3.10× faster |
| int64 | scalar 1,024 | 220.0 | 71.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| random.randint | 1,024 elements | 8,753.0 | 2,822.5 | 3.10× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 490.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,240.0 | 720.0 | 3.11× faster |
| int64 | scalar 3 | 219.5 | 70.5 | 3.11× faster |
| intp | scalar 3 | 219.5 | 70.5 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 350.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,900.0 | 3.12× faster |
| stack | 3 elements | 1,307.1 | 418.3 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| positive | 1,024 elements | 610.4 | 194.3 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 200.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| array equal | 3 elements | 844.5 | 267.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,700.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 4,750.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| fliplr | 1,024 elements | 277.5 | 86.5 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| matmul | 3 elements | 460.1 | 142.7 | 3.22× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 310.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 840.0 | 260.0 | 3.23× faster |
| Arguments: full like shape | 8 × 3, float64 | 840.0 | 260.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 665.0 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 127.5 | 3.24× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,010.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 1,950.0 | 3.26× faster |
| argmax | 1,024 elements | 1,049.0 | 321.5 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 330.0 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 540.0 | 3.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| Array method: any | 1,024 elements | 865.0 | 261.0 | 3.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 585.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 18,061.0 | 5,443.0 | 3.32× faster |
| frombuffer.offset | 3 elements | 426.5 | 128.5 | 3.32× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 310.0 | 3.32× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.4 | 154.0 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,090.0 | 2,130.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 517.4 | 155.2 | 3.33× faster |
| flatnonzero | 3 elements | 757.0 | 226.5 | 3.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 260.0 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 2,380.0 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,394.9 | 1,308.6 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.0 | 605.0 | 3.36× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.2 | 151.9 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| Array method: sum | 3 elements | 352.8 | 104.6 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: std correction | 512 × 3, float64 | 15,870.0 | 4,700.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,285.0 | 380.0 | 3.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.9 | 155.2 | 3.38× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,915.0 | 4,700.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| ix  | 1,024 elements | 1,665.3 | 489.4 | 3.40× faster |
| 3D vector addition | indexed row, tuple as left operand | 525.8 | 154.0 | 3.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 530.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.5 | 155.0 | 3.42× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.0 | 520.0 | 3.42× faster |
| diff | 1,024 elements | 1,614.0 | 471.5 | 3.42× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,750.0 | 800.0 | 3.44× faster |
| broadcast arrays | 3 elements | 940.0 | 273.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.1 | 146.9 | 3.45× faster |
| moveaxis | 1 × 3 | 2,023.5 | 587.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 3D vector addition | indexed row, tuple as right operand | 533.2 | 154.5 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.0 | 1,620.0 | 3.46× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 521.0 | 149.9 | 3.48× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 210.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| linspace: dtype=int64 | 512 samples | 3,955.0 | 1,130.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,450.0 | 700.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| broadcast arrays | 1,024 elements | 961.5 | 273.5 | 3.52× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 518.7 | 147.3 | 3.52× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 523.7 | 148.6 | 3.52× faster |
| identity | 32 × 32 | 1,495.0 | 424.0 | 3.53× faster |
| nonzero | 1,024 elements | 2,292.5 | 650.0 | 3.53× faster |
| moveaxis | 16 × 64 | 2,061.5 | 584.5 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 850.0 | 3.53× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 600.0 | 3.53× faster |
| Output reuse: mean | 512 × 3, float64 | 6,045.0 | 1,710.0 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 531.1 | 149.9 | 3.54× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 7,807.0 | 2,200.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| log10 | 1,024 elements | 5,266.0 | 1,480.5 | 3.56× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,050.0 | 4,500.0 | 3.57× faster |
| ix  | 3 elements | 1,700.1 | 476.3 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 553.2 | 154.5 | 3.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.1 | 118.0 | 3.59× faster |
| integer true divide | 3 elements, int64 | 515.2 | 143.2 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| diff | 3 elements | 1,404.0 | 389.5 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.2 | 141.8 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 539.7 | 148.4 | 3.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 840.0 | 230.0 | 3.65× faster |
| ones like | 1,024 elements | 1,095.0 | 299.5 | 3.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| vecdot | 3 elements | 404.5 | 110.0 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 470.0 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 527.8 | 142.8 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,600.0 | 970.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| ravel multi index | 3 elements | 619.5 | 166.5 | 3.72× faster |
| hstack | 1,024 elements | 1,334.6 | 358.5 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 820.0 | 3.73× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,965.0 | 1,060.0 | 3.74× faster |
| 2D vector addition | existing row, tuple as right operand | 434.8 | 116.1 | 3.75× faster |
| identity | 2 × 2 | 1,171.0 | 312.0 | 3.75× faster |
| rollaxis | 16 × 64 | 500.0 | 133.0 | 3.76× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,220.0 | 590.0 | 3.76× faster |
| integer divide | 3 elements, int64 | 518.2 | 137.7 | 3.76× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,765.0 | 1,265.0 | 3.77× faster |
| isposinf | 1,024 elements | 1,359.0 | 360.5 | 3.77× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,260.0 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: argmin | 8 × 3, float64 | 850.0 | 225.0 | 3.78× faster |
| where | 1,024 elements | 1,063.3 | 281.1 | 3.78× faster |
| broadcast shapes | 1,024 elements | 888.0 | 234.5 | 3.79× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| where | 3 elements | 507.5 | 134.0 | 3.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 449.3 | 118.6 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| rollaxis | 1 × 3 | 507.0 | 133.0 | 3.81× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,220.0 | 320.0 | 3.81× faster |
| flatnonzero | 1,024 elements | 2,713.5 | 711.0 | 3.82× faster |
| 2D vector addition | existing row, tuple as left operand | 431.7 | 113.1 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| random.rand | 3 elements | 489.5 | 128.0 | 3.82× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 454.3 | 118.7 | 3.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| broadcast shapes | 3 elements | 896.5 | 233.5 | 3.84× faster |
| integer operator.matmul | 3 elements, int64 | 478.5 | 124.2 | 3.85× faster |
| take | 3 elements | 668.5 | 173.5 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 433.2 | 112.4 | 3.85× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,970.0 | 1,030.0 | 3.85× faster |
| 2D vector subtraction | existing row, tuple as left operand | 434.0 | 112.5 | 3.86× faster |
| matmul | 1,024 elements | 885.0 | 229.4 | 3.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,315.0 | 3.89× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 450.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 950.0 | 3.89× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 340.0 | 3.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 439.4 | 111.4 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,460.0 | 370.0 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 441.3 | 111.6 | 3.95× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,305.0 | 1,340.0 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 426.1 | 107.6 | 3.96× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,310.0 | 1,340.0 | 3.96× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 380.0 | 3.97× faster |
| squared distance | 1,024 elements | 1,319.2 | 330.3 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,460.0 | 365.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as right operand | 449.7 | 112.1 | 4.01× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,900.0 | 4.03× faster |
| integer operator.true divide | 3 elements, int64 | 542.7 | 134.5 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 458.7 | 113.3 | 4.05× faster |
| expand dims | 3 elements | 1,170.5 | 289.0 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 456.1 | 112.6 | 4.05× faster |
| Array method: all | 3 elements | 629.6 | 154.9 | 4.06× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 415.0 | 4.07× faster |
| deg2rad | 1,024 elements | 1,246.3 | 306.0 | 4.07× faster |
| expand dims | 1,024 elements | 1,178.0 | 289.0 | 4.08× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,715.0 | 3,610.0 | 4.08× faster |
| radians | 1,024 elements | 1,253.0 | 306.5 | 4.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| broadcast to | 3 elements | 1,596.0 | 385.5 | 4.14× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,850.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,350.0 | 4.15× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 470.0 | 4.15× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,980.0 | 6,975.0 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 469.1 | 112.6 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| Output reuse: var | 512 × 3, float64 | 14,505.0 | 3,480.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,850.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| ptp | 1,024 elements | 1,556.5 | 371.5 | 4.19× faster |
| broadcast to | 1,024 elements | 1,613.0 | 384.0 | 4.20× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,020.0 | 4.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,945.0 | 7,315.0 | 4.23× faster |
| 3D vector addition | existing row, tuple as left operand | 476.5 | 112.5 | 4.24× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 468.6 | 110.4 | 4.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 185.0 | 4.27× faster |
| full | 3 elements | 504.5 | 118.0 | 4.28× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,865.0 | 670.0 | 4.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| cumsum | 1,024 elements | 4,436.5 | 1,034.0 | 4.29× faster |
| around | 1,024 elements | 885.0 | 206.0 | 4.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,300.0 | 4.31× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 180.0 | 4.33× faster |
| array split | 1,024 elements | 4,439.0 | 1,022.0 | 4.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,956.5 | 5,038.5 | 4.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 530.0 | 4.36× faster |
| bincount | 1,024 elements | 1,249.0 | 286.5 | 4.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,310.0 | 6,010.0 | 4.38× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 180.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| clip | 1,024 elements | 1,613.9 | 365.7 | 4.41× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,640.0 | 1,050.0 | 4.42× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 190.0 | 4.42× faster |
| unique: return index | 512 elements | 8,710.0 | 1,970.0 | 4.42× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 640.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,850.0 | 2,900.0 | 4.43× faster |
| operator.matmul | 3 elements | 437.0 | 98.5 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| array split | 3 elements | 3,826.0 | 858.5 | 4.46× faster |
| round | 1,024 elements | 890.5 | 199.7 | 4.46× faster |
| full like | 3 elements | 662.5 | 148.5 | 4.46× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.0 | 1,060.0 | 4.46× faster |
| Array protocol: iter | 1,024 int64 elements | 22,245.0 | 4,984.2 | 4.46× faster |
| Output reuse: prod | 512 × 3, float64 | 4,375.0 | 980.0 | 4.46× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 2,010.0 | 4.48× faster |
| zeros like | 1,024 elements | 908.2 | 202.1 | 4.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| split | 1,024 elements | 4,970.5 | 1,102.0 | 4.51× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,580.0 | 350.0 | 4.51× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,510.0 | 1,660.0 | 4.52× faster |
| interp.unordered | 3 elements | 549.0 | 121.0 | 4.54× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,210.0 | 1,145.0 | 4.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,705.0 | 1,030.0 | 4.57× faster |
| Arguments: var correction | 512 × 3, float64 | 15,360.0 | 3,340.0 | 4.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,520.0 | 330.0 | 4.61× faster |
| 2D vector cross product | pre-existing rows | 335.6 | 72.8 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| meshgrid | two 3-element vectors | 7,268.0 | 1,571.0 | 4.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 365.0 | 4.63× faster |
| repeat | 3 elements | 635.0 | 137.0 | 4.64× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,450.0 | 3,330.0 | 4.64× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 380.0 | 4.66× faster |
| split | 3 elements | 4,423.5 | 940.5 | 4.70× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,940.0 | 410.0 | 4.73× faster |
| argwhere | 1,024 elements | 3,530.7 | 744.9 | 4.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 520.0 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,950.0 | 2,300.0 | 4.76× faster |
| degrees | 1,024 elements | 1,247.5 | 261.5 | 4.77× faster |
| interp | 1,024 elements | 3,328.0 | 696.5 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| Array method: mean | 1,024 elements | 1,578.5 | 330.0 | 4.78× faster |
| rad2deg | 1,024 elements | 1,190.3 | 248.6 | 4.79× faster |
| 3D vector dot product | pre-existing rows | 356.3 | 74.2 | 4.80× faster |
| interp | 3 elements | 558.5 | 116.0 | 4.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,920.0 | 5,765.0 | 4.84× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 200.0 | 4.85× faster |
| dot | 3 elements | 361.2 | 74.2 | 4.87× faster |
| 2D vector dot product | pre-existing rows | 372.2 | 76.3 | 4.88× faster |
| distance | 1,024 elements | 1,799.4 | 368.7 | 4.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 470.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| inner | 3 elements | 454.0 | 92.0 | 4.93× faster |
| Output reuse: take | 512 × 3, float64 | 2,075.0 | 420.0 | 4.94× faster |
| operator.matmul | 1,024 elements | 873.5 | 176.5 | 4.95× faster |
| zeros like: dtype=int | 512 elements | 990.0 | 200.0 | 4.95× faster |
| array | 1,024 elements | 19,242.0 | 3,876.5 | 4.96× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 190.0 | 5.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 210.0 | 5.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 510.0 | 5.02× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 470.0 | 5.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,725.0 | 940.0 | 5.03× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 370.0 | 5.03× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,035.0 | 205.0 | 5.05× faster |
| inner | 1,024 elements | 903.0 | 177.5 | 5.09× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,195.0 | 1,020.0 | 5.09× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,170.0 | 620.0 | 5.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| dot | 1,024 elements | 846.2 | 164.3 | 5.15× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,855.0 | 360.0 | 5.15× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,410.0 | 660.0 | 5.17× faster |
| determinant | 32 × 32 | 6,296.9 | 1,213.6 | 5.19× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,305.0 | 250.0 | 5.22× faster |
| std | 1,024 elements | 5,891.5 | 1,126.0 | 5.23× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 365.0 | 5.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 170.0 | 5.29× faster |
| hstack | 3 elements | 897.7 | 168.4 | 5.33× faster |
| amin | 1,024 elements | 1,052.6 | 197.0 | 5.34× faster |
| squared length | 1,024 elements | 830.6 | 155.2 | 5.35× faster |
| Array method: mean | 3 elements | 1,400.0 | 260.5 | 5.37× faster |
| 3D vector squared length | pre-existing rows | 389.4 | 72.4 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,710.0 | 500.0 | 5.42× faster |
| Arguments: unique options | 512 elements | 16,410.0 | 3,025.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| diagflat | 32 elements | 2,537.0 | 465.5 | 5.45× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| linalg.det | 32 × 32 | 6,599.0 | 1,201.4 | 5.49× faster |
| 2D vector squared length | pre-existing rows | 400.7 | 72.5 | 5.53× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,040.0 | 1,270.0 | 5.54× faster |
| argmin | 1,024 elements | 1,046.5 | 188.5 | 5.55× faster |
| amax | 1,024 elements | 1,084.2 | 194.8 | 5.57× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 190.0 | 5.58× faster |
| squared length | 3 elements | 390.7 | 69.7 | 5.61× faster |
| isclose | 1,024 elements | 10,145.5 | 1,762.0 | 5.76× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,700.0 | 3,060.0 | 5.78× faster |
| ravel multi index | 1,024 elements | 3,731.5 | 644.0 | 5.79× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,685.0 | 1,320.0 | 5.82× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 290.0 | 5.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,340.0 | 1,770.0 | 5.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 190.0 | 5.84× faster |
| Output reuse: prod | 8 × 3, float64 | 1,345.0 | 230.0 | 5.85× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.0 | 1,720.0 | 5.88× faster |
| Output reuse: amax | 8 × 3, float64 | 1,470.0 | 250.0 | 5.88× faster |
| ones | 3 elements | 547.5 | 93.0 | 5.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,075.0 | 1,710.0 | 5.89× faster |
| Array protocol: contains | 1,024 int64 elements | 1,241.6 | 210.7 | 5.89× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,835.0 | 480.0 | 5.91× faster |
| Output reuse: all | 8 × 3, float64 | 1,365.0 | 230.0 | 5.93× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,020.0 | 340.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| where(condition): 2d | 512 × 2 | 9,560.0 | 1,600.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,410.0 | 6.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 480.0 | 6.08× faster |
| Output reuse: any | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| argmax | 3 elements | 756.5 | 124.0 | 6.10× faster |
| Output reuse: take | 8 × 3, float64 | 1,160.0 | 190.0 | 6.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,340.0 | 2,180.0 | 6.12× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,725.0 | 440.0 | 6.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,850.0 | 460.0 | 6.20× faster |
| linspace: dtype=int64 | 8 samples | 3,255.0 | 520.0 | 6.26× faster |
| argmin | 3 elements | 781.0 | 124.0 | 6.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| around | 3 elements | 782.0 | 124.0 | 6.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,075.0 | 4,260.0 | 6.36× faster |
| unique: return index | 8 elements | 2,805.0 | 440.0 | 6.38× faster |
| diagflat | 3 elements | 2,279.0 | 354.5 | 6.43× faster |
| sum | 1,024 elements | 1,175.4 | 181.7 | 6.47× faster |
| linspace | 1,024 elements | 3,143.5 | 484.8 | 6.48× faster |
| random.uniform | 3 elements | 1,148.5 | 176.0 | 6.53× faster |
| Output reuse: amin | 8 × 3, float64 | 1,505.0 | 230.0 | 6.54× faster |
| searchsorted | 3 elements | 631.5 | 96.0 | 6.58× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.0 | 170.0 | 6.59× faster |
| outer | 3 elements | 1,124.5 | 170.5 | 6.60× faster |
| argsort | 3 elements, non-monotonic | 992.0 | 150.0 | 6.61× faster |
| ptp | 3 elements | 1,384.0 | 209.0 | 6.62× faster |
| linspace: dtype=float64 | 8 samples | 2,855.0 | 430.0 | 6.64× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,760.0 | 4,010.0 | 6.67× faster |
| ones like | 3 elements | 821.0 | 122.5 | 6.70× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.0 | 190.0 | 6.74× faster |
| tile | 1,024 elements | 2,208.0 | 327.5 | 6.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 1,000.0 | 6.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,420.0 | 4,030.0 | 6.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 260.0 | 6.85× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,750.0 | 6.86× faster |
| round | 3 elements | 685.1 | 99.5 | 6.89× faster |
| isneginf | 3 elements | 826.5 | 119.5 | 6.92× faster |
| Arguments: interp period | 8 elements | 5,840.0 | 840.0 | 6.95× faster |
| linspace: dtype=bool | 8 samples | 3,060.0 | 440.0 | 6.95× faster |
| allclose | 1,024 elements | 11,473.5 | 1,644.5 | 6.98× faster |
| linspace: retstep=True | 8 samples | 2,620.0 | 370.0 | 7.08× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,210.0 | 1,720.0 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 950.0 | 7.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 190.0 | 7.26× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 335.0 | 7.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,070.0 | 3,650.0 | 7.42× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 445.0 | 7.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,800.0 | 240.0 | 7.50× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,890.0 | 250.0 | 7.56× faster |
| zeros like | 3 elements | 713.3 | 94.3 | 7.56× faster |
| any | 3 elements | 1,338.0 | 175.0 | 7.65× faster |
| prod | 3 elements | 960.0 | 125.0 | 7.68× faster |
| nansum | 1,024 elements, finite/NaN | 4,383.5 | 562.5 | 7.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,305.0 | 3,490.0 | 7.82× faster |
| 2D vector squared distance | pre-existing rows | 607.7 | 77.4 | 7.85× faster |
| cumsum | 3 elements | 1,056.0 | 134.0 | 7.88× faster |
| indices | 2 × 2 | 1,658.0 | 208.5 | 7.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,690.0 | 3,470.0 | 7.98× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,500.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 800.0 | 8.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,865.0 | 3,440.0 | 8.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| any | 1,024 elements | 1,362.5 | 166.0 | 8.21× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,550.0 | 3,470.0 | 8.23× faster |
| 3D vector squared distance | pre-existing rows | 642.8 | 77.6 | 8.28× faster |
| isposinf | 3 elements | 1,002.5 | 121.0 | 8.29× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 280.0 | 8.29× faster |
| cumprod | 3 elements | 952.2 | 114.9 | 8.29× faster |
| amax | 3 elements | 919.7 | 110.5 | 8.32× faster |
| mean | 1,024 elements | 1,845.0 | 220.5 | 8.37× faster |
| amin | 3 elements | 906.8 | 107.2 | 8.46× faster |
| squared distance | 3 elements | 640.4 | 75.7 | 8.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| sum | 3 elements | 937.8 | 109.7 | 8.55× faster |
| interp.unordered | 1,024 elements | 47,065.5 | 5,490.0 | 8.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,960.0 | 225.0 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| interp.periodic | 3 elements | 5,671.0 | 637.0 | 8.90× faster |
| clip | 3 elements | 1,307.3 | 145.2 | 9.00× faster |
| roll | 1,024 elements | 4,554.0 | 500.5 | 9.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| fabs | 1,024 elements | 2,117.5 | 228.5 | 9.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,500.0 | 700.0 | 9.29× faster |
| linalg.norm | 3 elements | 763.3 | 82.2 | 9.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,335.0 | 250.0 | 9.34× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,875.0 | 200.0 | 9.38× faster |
| 3D vector length (norm) | pre-existing rows | 750.5 | 79.8 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 750.9 | 79.6 | 9.43× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 520.0 | 9.44× faster |
| cross | 1,024 × 3 | 17,228.0 | 1,808.5 | 9.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,345.0 | 860.0 | 9.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| Output reuse: vecdot | 512 × 3, float64 | 11,650.0 | 1,150.0 | 10.13× faster |
| 3D vector distance | pre-existing rows | 1,101.4 | 108.6 | 10.14× faster |
| all | 3 elements | 1,134.4 | 111.7 | 10.16× faster |
| Output reuse: all | 512 × 3, float64 | 5,080.0 | 500.0 | 10.16× faster |
| 2D vector distance | pre-existing rows | 1,061.1 | 104.4 | 10.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| distance | 3 elements | 1,055.6 | 103.8 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,500.0 | 245.0 | 10.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 600.0 | 10.50× faster |
| nansum | 3 elements, finite/NaN | 2,312.0 | 218.5 | 10.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| mean | 3 elements | 1,665.0 | 155.5 | 10.71× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,880.5 | 1,853.5 | 10.73× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,698.5 | 1,697.0 | 11.02× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,995.0 | 180.0 | 11.08× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 290.0 | 11.21× faster |
| 3D vector normalization | pre-existing rows | 1,192.9 | 105.0 | 11.36× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,850.0 | 600.0 | 11.42× faster |
| determinant | 3 × 3 | 1,485.5 | 129.0 | 11.52× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,000.0 | 600.0 | 11.67× faster |
| normalize | 3 elements | 1,179.8 | 100.9 | 11.69× faster |
| linalg.det | 3 × 3 | 1,602.2 | 135.8 | 11.80× faster |
| random.randint | 3 elements | 2,854.0 | 237.0 | 12.04× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,900.0 | 240.0 | 12.08× faster |
| linspace | 3 elements | 2,425.6 | 200.3 | 12.11× faster |
| Output reuse: std | 8 × 3, float64 | 5,835.0 | 480.0 | 12.16× faster |
| 2D vector normalization | pre-existing rows | 1,203.0 | 97.9 | 12.29× faster |
| unique: return counts | 8 elements | 5,075.0 | 410.0 | 12.38× faster |
| Output reuse: var | 8 × 3, float64 | 5,500.0 | 440.0 | 12.50× faster |
| Arguments: unique equal nan | 8 elements | 5,240.0 | 405.0 | 12.94× faster |
| roll | 3 elements | 4,241.0 | 324.0 | 13.09× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,135.0 | 2,270.0 | 13.28× faster |
| argwhere | 3 elements | 1,635.7 | 122.4 | 13.36× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,885.0 | 2,120.0 | 13.62× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,830.0 | 570.0 | 13.74× faster |
| tile | 3 elements | 1,970.0 | 140.0 | 14.07× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,420.0 | 385.0 | 14.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,360.0 | 1,940.0 | 14.10× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,320.0 | 1,935.0 | 14.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,690.0 | 2,160.0 | 14.21× faster |
| Arguments: unique options | 8 elements | 8,865.0 | 620.0 | 14.30× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,245.0 | 2,150.0 | 14.53× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,670.0 | 390.0 | 14.54× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,355.0 | 640.0 | 14.62× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,045.0 | 1,910.0 | 14.68× faster |
| Arguments: var correction | 8 × 3, float64 | 5,350.0 | 360.0 | 14.86× faster |
| Arguments: std correction | 8 × 3, float64 | 5,630.0 | 370.0 | 15.22× faster |
| nanmax | 3 elements, finite/NaN | 1,700.0 | 110.5 | 15.38× faster |
| Array protocol: contains | 3 int64 elements | 1,058.2 | 68.1 | 15.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,525.0 | 1,900.0 | 15.54× faster |
| nanmin | 3 elements, finite/NaN | 1,724.5 | 107.5 | 16.04× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,880.0 | 360.0 | 16.33× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,570.0 | 340.0 | 16.38× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,885.0 | 1,520.0 | 17.03× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,385.0 | 1,520.0 | 18.02× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,605.0 | 1,410.0 | 18.87× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,065.0 | 1,415.0 | 19.13× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,220.0 | 810.0 | 20.02× faster |
| unique | 3 elements | 4,700.0 | 223.1 | 21.07× faster |
| std | 3 elements | 5,131.5 | 230.0 | 22.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,340.0 | 715.0 | 28.45× faster |
| isclose | 3 elements | 8,298.5 | 270.0 | 30.74× faster |
| unique: axis=0, return counts | 512 × 2 | 140,765.0 | 4,550.0 | 30.94× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,135.0 | 710.0 | 31.18× faster |
| unique: axis=0, return index | 8 × 2 | 16,840.0 | 540.0 | 31.19× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,010.0 | 4,550.0 | 32.53× faster |
| unique: axis=0, return counts | 8 × 2 | 19,075.0 | 560.0 | 34.06× faster |
| unique: axis=0, return index | 512 × 2 | 142,945.0 | 4,080.0 | 35.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,550.0 | 5,200.0 | 37.03× faster |
| allclose | 3 elements | 9,687.0 | 149.5 | 64.80× faster |
| cross | 3 elements | 11,464.5 | 99.8 | 114.87× faster |
| 3D vector cross product | pre-existing rows | 11,060.0 | 94.8 | 116.67× faster |
| Array protocol: repr | 3 int64 elements | 13,614.0 | 107.6 | 126.52× faster |
| coplanar | 4 points | 13,542.0 | 50.5 | 268.16× faster |
| coplanar | 1,024 points | 711,782.1 | 981.5 | 725.20× faster |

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
