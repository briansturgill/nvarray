# nvarray full benchmark (aarch64, linux)

**2026-12-16 03:42 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.48× faster** · Average nvarray vs NumPy: **4.01× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 66.0 | 68.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 68.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 56.2 | 56.3 | 1.00× slower |
| Array method: tobytes | 1,024 elements | 213.9 | 213.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 56.3 | 55.8 | 1.01× faster |
| Array method: tolist | 3 elements | 134.9 | 132.5 | 1.02× faster |
| Array method: tolist | 1,024 elements | 16,319.0 | 15,474.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 93,165.9 | 88,213.9 | 1.06× faster |
| Array method: tobytes | 3 elements | 97.0 | 91.2 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,831.9 | 72,719.4 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: transpose | 1,024 elements | 197.0 | 182.0 | 1.08× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,171.9 | 54,100.0 | 1.09× faster |
| Array method: transpose | 3 elements | 199.5 | 182.0 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 211.0 | 1.10× faster |
| Array method: reshape | 1,024 elements | 166.2 | 150.8 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,695.4 | 66,314.9 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,467.4 | 1,294.7 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,221.2 | 1,072.2 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 279.0 | 241.2 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 154.0 | 130.5 | 1.18× faster |
| Array method: ravel | 3 elements | 111.5 | 92.3 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 640.0 | 1.23× faster |
| zeros | 1,024 elements | 210.4 | 170.3 | 1.24× faster |
| empty | 1,024 elements | 147.9 | 116.1 | 1.27× faster |
| Array method: ravel | 1,024 elements | 117.3 | 91.4 | 1.28× faster |
| Array method: reshape | 3 elements | 165.3 | 128.6 | 1.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| frombuffer.writable | 1,024 elements | 194.5 | 150.5 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| nvarray | 3 elements | 130.0 | 100.3 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.7 | 1,015.0 | 1.32× faster |
| flip | 1,024 elements | 364.5 | 275.5 | 1.32× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| divide | 1,024 elements | 478.8 | 358.7 | 1.33× faster |
| zeros | 3 elements | 129.4 | 96.9 | 1.34× faster |
| true divide | 1,024 elements | 457.9 | 342.2 | 1.34× faster |
| maximum | 1,024 elements | 459.1 | 342.0 | 1.34× faster |
| minimum | 1,024 elements | 444.2 | 330.3 | 1.34× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 950.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,197.0 | 869.7 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 7,000.0 | 1.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,275.0 | 920.0 | 1.39× faster |
| var | 1,024 elements | 5,579.0 | 4,017.5 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,700.0 | 1.40× faster |
| count nonzero | 1,024 elements | 508.5 | 362.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,794.9 | 9,779.9 | 1.41× faster |
| flip | 3 elements | 372.0 | 263.5 | 1.41× faster |
| empty | 3 elements | 125.6 | 88.7 | 1.42× faster |
| atleast 1d | 1,024 elements | 205.5 | 145.0 | 1.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,670.0 | 2,580.0 | 1.42× faster |
| logical xor | 1,024 elements | 853.8 | 599.0 | 1.43× faster |
| atleast 1d | 3 elements | 206.0 | 144.5 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,840.0 | 9,705.0 | 1.43× faster |
| var | 3 elements | 4,771.0 | 3,345.5 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,485.0 | 5,240.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 3 elements | 500.0 | 350.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,189.9 | 9,930.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,903.6 | 2,030.4 | 1.43× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| add | 1,024 elements | 464.8 | 323.5 | 1.44× faster |
| sqrt | 1,024 elements | 577.8 | 402.1 | 1.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 480.0 | 1.44× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,465.0 | 1.44× faster |
| take | 1,024 elements | 1,423.0 | 982.5 | 1.45× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| random.seed | seed value | 1,384.0 | 951.0 | 1.46× faster |
| deg2rad | 3 elements | 216.6 | 148.2 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| arctan | 1,024 elements | 3,566.0 | 2,430.0 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 395.0 | 1.47× faster |
| array | 3 elements | 218.3 | 148.5 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,216.9 | 825.8 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 610.0 | 1.48× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 500.0 | 1.48× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 269.9 | 1.48× faster |
| operator.divmod | 1,024 elements | 1,911.3 | 1,289.6 | 1.48× faster |
| less equal | 1,024 elements | 415.0 | 279.9 | 1.48× faster |
| isnan | 1,024 elements | 367.0 | 247.5 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,320.0 | 1,560.0 | 1.49× faster |
| radians | 3 elements | 215.8 | 144.9 | 1.49× faster |
| bincount | 3 elements | 244.0 | 163.5 | 1.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 830.0 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 599.5 | 1.50× faster |
| remainder | 3 elements | 261.5 | 174.0 | 1.50× faster |
| multiply | 1,024 elements | 455.4 | 302.5 | 1.51× faster |
| greater | 1,024 elements | 409.9 | 271.9 | 1.51× faster |
| float64 | scalar 3 | 124.0 | 82.0 | 1.51× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 620.0 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| float64 | scalar 1,024 | 123.0 | 81.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| multiply | 3 elements | 243.2 | 159.9 | 1.52× faster |
| frombuffer.writable | 3 elements | 194.0 | 127.5 | 1.52× faster |
| integer subtract | 1,024 elements, int64 | 483.6 | 317.4 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| integer greater | 1,024 elements, int64 | 399.4 | 261.6 | 1.53× faster |
| mod | 3 elements | 250.7 | 163.8 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,650.0 | 1.54× faster |
| Array method: copy | 1,024 elements | 308.0 | 200.5 | 1.54× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| integer less | 1,024 elements, int64 | 399.6 | 259.2 | 1.54× faster |
| integer operator.greater | 1,024 elements, int64 | 417.2 | 270.6 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| less | 1,024 elements | 406.1 | 262.6 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,365.0 | 4,115.0 | 1.55× faster |
| add | 3 elements | 258.0 | 166.5 | 1.55× faster |
| Array method: copy | 3 elements | 170.0 | 109.7 | 1.55× faster |
| Output reuse: round | 512 × 3, float64 | 930.0 | 600.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| integer divmod | 1,024 elements, int64 | 2,079.6 | 1,336.2 | 1.56× faster |
| floor divide | 1,024 elements | 4,841.5 | 3,108.9 | 1.56× faster |
| rad2deg | 3 elements | 216.3 | 138.8 | 1.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,500.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| Array method: astype | 1,024 elements | 464.5 | 297.2 | 1.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,170.0 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| equal | 1,024 elements | 426.8 | 272.2 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 416.3 | 265.5 | 1.57× faster |
| iterable | 3 elements | 111.5 | 71.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| pow | 3 elements | 275.7 | 175.4 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,220.0 | 3,955.0 | 1.57× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 235.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 235.0 | 1.57× faster |
| Array method: flatten | 3 elements | 174.8 | 111.0 | 1.57× faster |
| power | 3 elements | 262.5 | 166.6 | 1.58× faster |
| iterable | 1,024 elements | 112.0 | 71.0 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 412.1 | 261.2 | 1.58× faster |
| pow | 1,024 elements | 6,838.9 | 4,327.8 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,300.0 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 408.8 | 258.5 | 1.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| power | 1,024 elements | 6,815.8 | 4,281.3 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| subtract | 3 elements | 244.3 | 153.1 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 413.7 | 258.6 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 2,502.6 | 1,563.0 | 1.60× faster |
| around.decimals | 1,024 elements | 2,237.5 | 1,395.5 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 2,900.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 420.0 | 261.0 | 1.61× faster |
| fmax | 1,024 elements | 449.0 | 279.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,320.0 | 820.0 | 1.61× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 405.0 | 250.0 | 1.62× faster |
| bitwise or | 1,024 elements | 506.1 | 312.4 | 1.62× faster |
| Array method: flatten | 1,024 elements | 328.8 | 202.9 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| random.rand | 1,024 elements | 3,949.5 | 2,434.5 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.9 | 259.1 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.equal | 1,024 elements, int64 | 420.4 | 258.6 | 1.63× faster |
| bitwise xor | 1,024 elements | 499.1 | 305.9 | 1.63× faster |
| fmin | 1,024 elements | 455.5 | 279.0 | 1.63× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,800.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 615.9 | 375.9 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| isfinite | 1,024 elements | 351.0 | 214.0 | 1.64× faster |
| indices | 32 × 32 | 2,408.5 | 1,467.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 350.0 | 1.64× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| degrees | 3 elements | 229.0 | 139.3 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,100.0 | 1.65× faster |
| greater equal | 1,024 elements | 448.7 | 271.9 | 1.65× faster |
| not equal | 1,024 elements | 461.3 | 279.3 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 5,900.0 | 1.65× faster |
| operator.xor | 1,024 elements | 489.7 | 295.5 | 1.66× faster |
| floor divide | 3 elements | 250.2 | 150.8 | 1.66× faster |
| Output reuse: logical not | 512 × 3, float64 | 930.0 | 560.0 | 1.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 3,730.0 | 1.66× faster |
| bitwise and | 1,024 elements | 518.1 | 311.4 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 521.5 | 313.4 | 1.66× faster |
| integer minimum | 1,024 elements, int64 | 426.2 | 255.8 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| round.decimals | 1,024 elements | 2,307.5 | 1,384.5 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 484.0 | 290.3 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,850.0 | 5,900.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 643.5 | 382.2 | 1.68× faster |
| trunc | 3 elements | 242.0 | 143.5 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Array method: all | 1,024 elements | 847.5 | 500.9 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| arcsin | 1,024 elements | 4,097.0 | 2,420.0 | 1.69× faster |
| fmin.different | 1,024 elements | 420.5 | 247.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 493.4 | 290.2 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,570.0 | 920.0 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| signbit | 1,024 elements | 336.0 | 196.5 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| arcsinh | 1,024 elements | 7,351.5 | 4,279.5 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,925.0 | 1,120.0 | 1.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.0 | 134.9 | 1.72× faster |
| fabs | 3 elements | 235.0 | 136.5 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| square | 3 elements | 239.5 | 139.0 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| 3D vector addition | pre-existing rows | 267.9 | 154.5 | 1.73× faster |
| copysign | 3 elements | 257.5 | 148.5 | 1.73× faster |
| integer divmod | 3 elements, int64 | 536.7 | 309.5 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| 2D vector addition | pre-existing rows | 267.6 | 154.1 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 458.8 | 264.1 | 1.74× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| fromiter | 3 elements | 457.0 | 262.5 | 1.74× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,290.0 | 4,180.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,391.7 | 2,514.8 | 1.75× faster |
| concatenate | 1,024 elements | 682.5 | 390.5 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| square | 1,024 elements | 392.0 | 223.5 | 1.75× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.0 | 150.5 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 427.4 | 243.6 | 1.75× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,070.0 | 1.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,600.0 | 1.76× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,300.0 | 1.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,230.0 | 9,220.0 | 1.76× faster |
| sin out | 8 elements | 335.0 | 190.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.0 | 5,960.0 | 1.77× faster |
| fmax | 3 elements | 269.5 | 152.5 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,199.5 | 5,200.0 | 1.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 650.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.3 | 257.8 | 1.77× faster |
| atleast 2d | 3 elements | 379.0 | 214.0 | 1.77× faster |
| fmin | 3 elements | 278.0 | 156.5 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,250.0 | 5,200.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| diagonal | 1 × 3 | 504.0 | 283.0 | 1.78× faster |
| integer divide | 1,024 elements, int64 | 1,198.8 | 672.3 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 265.6 | 148.8 | 1.78× faster |
| 2D vector component-wise multiplication | pre-existing rows | 267.1 | 149.5 | 1.79× faster |
| integer add | 3 elements, int64 | 253.9 | 142.1 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: vecdot | 8 × 3, float64 | 575.0 | 320.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| ndim | 3 elements | 162.0 | 90.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| divide | 3 elements | 249.9 | 138.0 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,150.0 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 330.0 | 1.82× faster |
| nvarray | 1,024 elements | 267.0 | 146.8 | 1.82× faster |
| arcsinh | 3 elements | 254.0 | 139.5 | 1.82× faster |
| diagonal | 32 × 32 | 513.0 | 281.5 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| true divide | 3 elements | 237.3 | 130.1 | 1.82× faster |
| sinh | 3 elements | 250.0 | 137.0 | 1.82× faster |
| logical or | 3 elements | 247.2 | 135.4 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 230.0 | 1.83× faster |
| subtract | 1,024 elements | 457.0 | 249.9 | 1.83× faster |
| empty like | 3 elements | 204.0 | 111.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| logical and | 1,024 elements | 788.7 | 430.2 | 1.83× faster |
| atleast 2d | 1,024 elements | 385.0 | 210.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 6,100.0 | 1.84× faster |
| logical or | 1,024 elements | 785.2 | 426.6 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| ndim | 1,024 elements | 164.5 | 89.0 | 1.85× faster |
| trunc | 1,024 elements | 397.5 | 215.0 | 1.85× faster |
| operator.divmod | 3 elements | 566.8 | 306.5 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,795.0 | 970.0 | 1.85× faster |
| exp | 1,024 elements | 3,149.5 | 1,698.5 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| rint | 3 elements | 230.5 | 124.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| logical xor | 3 elements | 244.1 | 131.2 | 1.86× faster |
| frombuffer | 1,024 elements | 233.0 | 125.0 | 1.86× faster |
| arctan2 | 3 elements | 269.6 | 144.6 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| Output reuse: sinh | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| maximum | 3 elements | 246.4 | 131.5 | 1.87× faster |
| frombuffer | 3 elements | 231.5 | 123.5 | 1.87× faster |
| Output reuse: greater equal | 512 × 3, float64 | 599.9 | 320.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 1,200.8 | 639.8 | 1.88× faster |
| unique: return counts | 512 elements | 7,340.0 | 3,910.0 | 1.88× faster |
| integer add | 1,024 elements, int64 | 495.1 | 263.4 | 1.88× faster |
| 2D vector subtraction | pre-existing rows | 279.8 | 148.8 | 1.88× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,100.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| log10 | 3 elements | 248.5 | 131.5 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| Array method: astype | 3 elements | 233.5 | 123.3 | 1.89× faster |
| integer multiply | 3 elements, int64 | 256.7 | 135.5 | 1.89× faster |
| log1p | 3 elements | 243.5 | 128.5 | 1.89× faster |
| integer operator.add | 1,024 elements, int64 | 494.7 | 260.6 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 210.0 | 1.90× faster |
| logical not | 1,024 elements | 671.9 | 352.5 | 1.91× faster |
| log | 3 elements | 234.5 | 123.0 | 1.91× faster |
| Array method: min | 1,024 elements | 445.8 | 233.8 | 1.91× faster |
| Output reuse: floor divide | 8 × 3, float64 | 515.0 | 270.0 | 1.91× faster |
| arcsin | 3 elements | 240.5 | 126.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 550.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 340.0 | 1.91× faster |
| expm1 | 3 elements | 242.0 | 126.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 600.0 | 1.92× faster |
| Array method: max | 1,024 elements | 450.2 | 234.6 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,556.7 | 811.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 500.0 | 1.92× faster |
| integer subtract | 3 elements, int64 | 247.1 | 128.5 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,497.0 | 775.1 | 1.93× faster |
| integer negative | 1,024 elements, int64 | 377.9 | 195.5 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| random.uniform | 1,024 elements | 4,852.5 | 2,505.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| copy | 1,024 elements | 486.5 | 251.0 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 660.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 2,650.0 | 1.94× faster |
| integer operator.power | 1,024 elements, int64 | 1,506.5 | 774.7 | 1.94× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,370.0 | 1.95× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,500.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,600.0 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,250.0 | 7,800.0 | 1.96× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| 3D vector component-wise division | pre-existing rows | 262.8 | 134.2 | 1.96× faster |
| column stack | 1,024 elements | 1,641.5 | 837.5 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,550.0 | 1,300.0 | 1.96× faster |
| bitwise or | 3 elements | 254.0 | 129.4 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 243.3 | 123.9 | 1.96× faster |
| fmin.different | 3 elements | 242.0 | 123.0 | 1.97× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| log2 | 3 elements | 245.0 | 124.5 | 1.97× faster |
| minimum | 3 elements | 246.5 | 125.1 | 1.97× faster |
| integer not equal | 3 elements, int64 | 244.7 | 123.9 | 1.97× faster |
| absolute | 1,024 elements | 400.5 | 202.7 | 1.98× faster |
| arccos | 3 elements | 220.1 | 111.3 | 1.98× faster |
| concatenate | 3 elements | 408.0 | 206.0 | 1.98× faster |
| arctan | 3 elements | 257.5 | 130.0 | 1.98× faster |
| tan | 3 elements | 229.0 | 115.6 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 5,600.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| exp | 3 elements | 243.0 | 122.5 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,340.0 | 4,200.0 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,690.0 | 1.99× faster |
| abs | 1,024 elements | 378.9 | 190.3 | 1.99× faster |
| log1p | 1,024 elements | 4,994.0 | 2,501.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 575.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| bitwise and | 3 elements | 246.0 | 123.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 735.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| empty like | 1,024 elements | 232.0 | 116.0 | 2.00× faster |
| sign | 1,024 elements | 703.0 | 350.9 | 2.00× faster |
| signbit | 3 elements | 239.5 | 119.5 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,947.1 | 1,965.4 | 2.01× faster |
| right shift | 3 elements | 264.9 | 131.9 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,850.0 | 5,900.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,650.0 | 5,800.0 | 2.01× faster |
| bitwise xor | 3 elements | 255.5 | 127.0 | 2.01× faster |
| isnan | 3 elements | 242.5 | 120.5 | 2.01× faster |
| integer power | 3 elements, int64 | 244.4 | 121.4 | 2.01× faster |
| 2D vector component-wise division | pre-existing rows | 265.7 | 131.9 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 5,800.0 | 2.02× faster |
| integer maximum | 3 elements, int64 | 240.8 | 119.3 | 2.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,549.5 | 6,200.0 | 2.02× faster |
| integer pow | 3 elements, int64 | 244.1 | 120.5 | 2.03× faster |
| cos | 3 elements | 217.9 | 107.5 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 1,600.0 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 388.9 | 191.3 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,300.3 | 638.3 | 2.04× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 380.5 | 186.5 | 2.04× faster |
| isfinite | 3 elements | 247.0 | 121.0 | 2.04× faster |
| isinf | 3 elements | 243.5 | 119.0 | 2.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,050.0 | 5,400.0 | 2.05× faster |
| expm1 | 1,024 elements | 3,854.0 | 1,882.5 | 2.05× faster |
| integer absolute | 3 elements, int64 | 215.2 | 105.1 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,850.0 | 1,390.0 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| left shift | 3 elements | 262.6 | 127.7 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,090.0 | 530.0 | 2.06× faster |
| hypot | 3 elements | 253.2 | 123.1 | 2.06× faster |
| integer operator.add | 3 elements, int64 | 287.7 | 139.7 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,550.0 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| less equal | 3 elements | 249.8 | 120.9 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,360.0 | 1,140.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| sin | 3 elements | 220.9 | 106.6 | 2.07× faster |
| integer operator.multiply | 3 elements, int64 | 272.5 | 131.5 | 2.07× faster |
| floor | 1,024 elements | 376.3 | 181.2 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| copy | 3 elements | 314.0 | 151.0 | 2.08× faster |
| logical and | 3 elements | 268.0 | 128.7 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| tan | 1,024 elements | 4,645.7 | 2,229.1 | 2.08× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 5,700.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| negative | 1,024 elements | 407.6 | 194.9 | 2.09× faster |
| ceil | 1,024 elements | 377.9 | 180.4 | 2.09× faster |
| integer operator.subtract | 3 elements, int64 | 267.3 | 127.5 | 2.10× faster |
| integer remainder | 3 elements, int64 | 244.2 | 116.4 | 2.10× faster |
| bitwise invert | 3 elements | 214.8 | 102.3 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise and | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 4,800.0 | 2.11× faster |
| integer less equal | 3 elements, int64 | 250.6 | 118.9 | 2.11× faster |
| bitwise not | 3 elements | 216.7 | 102.7 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.5 | 127.0 | 2.11× faster |
| integer positive | 3 elements, int64 | 213.5 | 100.9 | 2.12× faster |
| operator.right shift | 3 elements | 266.5 | 125.7 | 2.12× faster |
| squeeze | 1 × 16 × 64 | 252.5 | 119.0 | 2.12× faster |
| integer less | 3 elements, int64 | 260.5 | 122.6 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| size | 1,024 elements | 201.0 | 94.5 | 2.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 415.0 | 195.0 | 2.13× faster |
| size | 3 elements | 204.5 | 96.0 | 2.13× faster |
| integer greater | 3 elements, int64 | 247.4 | 116.1 | 2.13× faster |
| operator.right shift | 1,024 elements | 564.3 | 264.7 | 2.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| integer equal | 3 elements, int64 | 261.5 | 122.5 | 2.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,200.0 | 2.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 5,800.0 | 2.14× faster |
| Array method: any | 3 elements | 772.5 | 361.0 | 2.14× faster |
| less | 3 elements | 257.3 | 120.2 | 2.14× faster |
| integer greater equal | 3 elements, int64 | 249.7 | 116.6 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,115.0 | 520.0 | 2.14× faster |
| isscalar | 3 elements | 529.0 | 246.0 | 2.15× faster |
| equal | 3 elements | 265.3 | 123.3 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| integer minimum | 3 elements, int64 | 241.3 | 111.9 | 2.16× faster |
| integer negative | 3 elements, int64 | 215.6 | 99.8 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 5,600.0 | 2.16× faster |
| logical not | 3 elements | 219.4 | 101.4 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,690.0 | 2.17× faster |
| isscalar | 1,024 elements | 528.0 | 243.5 | 2.17× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,540.0 | 2.17× faster |
| sign | 3 elements | 221.8 | 102.1 | 2.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| not equal | 3 elements | 260.5 | 119.7 | 2.18× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 730.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,000.0 | 2.18× faster |
| operator.left shift | 3 elements | 283.3 | 129.8 | 2.18× faster |
| greater equal | 3 elements | 261.8 | 119.7 | 2.19× faster |
| in-place floor divide | 1,024 elements | 1,750.0 | 800.0 | 2.19× faster |
| operator.floordiv | 3 elements | 265.6 | 121.4 | 2.19× faster |
| integer positive | 1,024 elements, int64 | 434.5 | 198.4 | 2.19× faster |
| integer mod | 3 elements, int64 | 255.1 | 116.4 | 2.19× faster |
| arange | 3 elements | 273.6 | 124.8 | 2.19× faster |
| left shift | 1,024 elements | 550.2 | 250.6 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,350.0 | 4,700.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,400.0 | 2.20× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.7 | 120.4 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,300.0 | 2.21× faster |
| invert | 3 elements | 225.0 | 101.9 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 5,500.0 | 2.22× faster |
| operator.xor | 3 elements | 269.5 | 121.3 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,400.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 5,800.0 | 2.22× faster |
| integer operator.positive | 1,024 elements, int64 | 458.9 | 206.0 | 2.23× faster |
| isinf | 1,024 elements | 550.5 | 247.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 5,600.0 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: subtract | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,450.0 | 6,000.0 | 2.24× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 330.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| greater | 3 elements | 262.1 | 116.4 | 2.25× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,850.0 | 2.26× faster |
| integer operator.power | 3 elements, int64 | 276.1 | 122.1 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer operator.less | 3 elements, int64 | 264.4 | 116.8 | 2.26× faster |
| vstack | 1,024 elements | 1,605.5 | 708.0 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,300.0 | 2.27× faster |
| right shift | 1,024 elements | 593.0 | 261.1 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| integer abs | 3 elements, int64 | 219.6 | 96.6 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 264.3 | 116.2 | 2.27× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,690.0 | 3,380.0 | 2.28× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 470.0 | 2.28× faster |
| integer operator.less equal | 3 elements, int64 | 266.8 | 117.1 | 2.28× faster |
| integer operator.greater equal | 3 elements, int64 | 279.7 | 122.7 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 262.9 | 115.1 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 265.5 | 116.2 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise or | 3 elements | 800.0 | 350.0 | 2.29× faster |
| sqrt | 3 elements | 215.4 | 94.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,400.0 | 5,400.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 4,700.0 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D vector absolute value | pre-existing rows | 222.9 | 96.9 | 2.30× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 530.0 | 2.30× faster |
| operator.left shift | 1,024 elements | 552.1 | 239.6 | 2.30× faster |
| negative | 3 elements | 218.4 | 94.7 | 2.31× faster |
| result type | 3 elements | 165.2 | 71.6 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 445.8 | 192.5 | 2.32× faster |
| arccos | 1,024 elements | 4,386.4 | 1,888.5 | 2.32× faster |
| reshape | 1,024 elements | 515.0 | 221.5 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 269.5 | 115.7 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 4,720.0 | 2.34× faster |
| absolute | 3 elements | 223.0 | 95.4 | 2.34× faster |
| positive | 3 elements | 235.6 | 100.7 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 8,700.0 | 2.34× faster |
| integer operator.positive | 3 elements, int64 | 246.2 | 104.9 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 220.9 | 93.9 | 2.35× faster |
| integer operator.negative | 3 elements, int64 | 232.2 | 98.7 | 2.35× faster |
| ceil | 3 elements | 218.9 | 93.0 | 2.35× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| abs | 3 elements | 221.8 | 93.8 | 2.36× faster |
| interp.periodic | 1,024 elements | 27,928.0 | 11,786.5 | 2.37× faster |
| 3D vector unary plus | pre-existing rows | 248.2 | 104.6 | 2.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| hypot | 1,024 elements | 4,337.7 | 1,825.2 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,210.0 | 2.39× faster |
| floor | 3 elements | 220.3 | 92.2 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| integer operator.absolute | 1,024 elements, int64 | 446.4 | 186.6 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,550.0 | 2.40× faster |
| divmod | 1,024 elements | 5,497.0 | 2,294.6 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| bitwise not | 1,024 elements | 450.2 | 187.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,100.0 | 2.41× faster |
| copysign | 1,024 elements | 761.0 | 315.5 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,000.0 | 2,900.0 | 2.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,110.0 | 2.41× faster |
| diag | 32 elements | 954.0 | 395.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| searchsorted | 1,024 elements | 9,135.5 | 3,780.0 | 2.42× faster |
| result type | 1,024 elements | 166.0 | 68.6 | 2.42× faster |
| Array method: min | 3 elements | 354.8 | 146.6 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| unravel index | 3 elements | 510.5 | 210.5 | 2.43× faster |
| bitwise invert | 1,024 elements | 455.5 | 187.8 | 2.43× faster |
| integer operator.absolute | 3 elements, int64 | 236.9 | 97.6 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| Array method: max | 3 elements | 366.2 | 150.4 | 2.43× faster |
| invert | 1,024 elements | 456.0 | 187.2 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| column stack | 3 elements | 1,177.0 | 481.5 | 2.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 490.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,200.0 | 2.45× faster |
| nonzero | 3 elements | 416.0 | 169.5 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,949.5 | 1,200.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| array equiv | 1,024 elements | 1,255.0 | 509.5 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| unravel index | 1,024 elements | 1,793.0 | 727.0 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,555.0 | 630.0 | 2.47× faster |
| repeat | 1,024 elements | 1,875.5 | 759.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 247.0 | 99.8 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,050.0 | 2.48× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,625.0 | 1,460.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,950.0 | 4,400.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,500.0 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,430.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,050.0 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,160.0 | 465.0 | 2.49× faster |
| integer operator.invert | 1,024 elements, int64 | 455.6 | 182.6 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 400.0 | 2.50× faster |
| full | 1,024 elements | 707.0 | 282.0 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 246.8 | 98.4 | 2.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,030.0 | 410.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,100.0 | 2.51× faster |
| Array method: prod | 3 elements | 458.0 | 182.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| vstack | 3 elements | 1,239.5 | 490.5 | 2.53× faster |
| round.decimals | 3 elements | 1,703.5 | 674.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,500.0 | 2.53× faster |
| around.decimals | 3 elements | 1,692.5 | 668.0 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,650.0 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 330.0 | 2.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 895.0 | 2.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 510.0 | 2.55× faster |
| log | 1,024 elements | 3,606.0 | 1,414.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 239.3 | 93.6 | 2.56× faster |
| bool | scalar 1,024 | 183.0 | 71.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,249.5 | 4,000.0 | 2.56× faster |
| cos | 1,024 elements | 4,260.6 | 1,662.7 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,135.0 | 1,610.0 | 2.57× faster |
| sin | 1,024 elements | 4,029.4 | 1,567.5 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| bool | scalar 3 | 183.0 | 71.0 | 2.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 880.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,300.0 | 2.58× faster |
| 2D vector negation | pre-existing rows | 239.4 | 92.7 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 6,949.9 | 2,690.0 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 305.0 | 2.59× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 740.0 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,250.0 | 2.60× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,300.0 | 2.60× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,670.0 | 640.0 | 2.61× faster |
| shape | 1,024 elements | 184.0 | 70.5 | 2.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,060.0 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 910.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,850.0 | 4,100.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| array equal | 1,024 elements | 1,085.5 | 410.0 | 2.65× faster |
| log2 | 1,024 elements | 3,662.0 | 1,383.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,600.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place bitwise and | 3 elements | 800.0 | 300.0 | 2.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 6,500.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,050.0 | 4,500.0 | 2.68× faster |
| eye | 32 × 32 | 1,000.5 | 373.5 | 2.68× faster |
| ones | 1,024 elements | 772.1 | 288.2 | 2.68× faster |
| sinh | 1,024 elements | 6,429.0 | 2,397.5 | 2.68× faster |
| rint | 1,024 elements | 571.5 | 212.5 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,200.0 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 381.5 | 141.5 | 2.70× faster |
| diag | 3 elements | 785.0 | 291.0 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,460.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,699.5 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| reshape | 3 elements | 532.0 | 197.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 1,350.0 | 2.70× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,839.9 | 680.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,800.0 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,415.0 | 890.0 | 2.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 289.0 | 106.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 699.5 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 165.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 4,600.0 | 2.74× faster |
| sin out | 512 elements | 2,360.0 | 860.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,550.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: right shift | 512 × 3, int64 | 770.0 | 280.0 | 2.75× faster |
| all | 1,024 elements | 1,312.4 | 476.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,715.0 | 1,710.0 | 2.76× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,160.0 | 420.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| transpose | 1 × 3 | 321.5 | 116.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,165.0 | 420.0 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| eye | 2 × 2 | 763.0 | 274.5 | 2.78× faster |
| divmod | 3 elements | 579.2 | 208.3 | 2.78× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 600.0 | 2.78× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.0 | 420.0 | 2.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| count nonzero | 3 elements | 219.0 | 78.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 505.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| transpose | 16 × 64 | 325.0 | 115.5 | 2.81× faster |
| array equiv | 3 elements | 1,030.0 | 365.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,030.0 | 720.0 | 2.82× faster |
| outer | 1,024 elements | 6,446.5 | 2,283.5 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,950.0 | 6,340.0 | 2.83× faster |
| Arguments: interp period | 512 elements | 9,570.0 | 3,380.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 280.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,400.0 | 2.86× faster |
| normalize | 1,024 elements | 1,874.1 | 653.8 | 2.87× faster |
| arctan2 | 1,024 elements | 8,855.5 | 3,081.8 | 2.87× faster |
| fliplr | 3 elements | 306.0 | 106.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,350.0 | 2.89× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 730.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 820.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,787.5 | 612.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 280.0 | 2.93× faster |
| stack | 1,024 elements | 1,816.4 | 618.6 | 2.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| full like | 1,024 elements | 907.0 | 308.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| nanmin | 1,024 elements, finite/NaN | 1,812.0 | 614.5 | 2.95× faster |
| sort | 3 elements, non-monotonic | 570.5 | 193.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Array protocol: iter | 3 int64 elements | 464.4 | 157.0 | 2.96× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,145.0 | 725.0 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 485.0 | 2.97× faster |
| shape | 3 elements | 212.5 | 71.5 | 2.97× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,795.0 | 4,970.0 | 2.98× faster |
| Output reuse: std | 512 × 3, float64 | 14,605.0 | 4,890.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| arange | 1,024 elements | 627.6 | 209.1 | 3.00× faster |
| int64 | scalar 1,024 | 212.5 | 70.5 | 3.01× faster |
| trace | 32 × 32 | 771.0 | 255.5 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 5,000.0 | 3.02× faster |
| isneginf | 1,024 elements | 1,087.0 | 359.5 | 3.02× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 340.0 | 3.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,200.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 630.0 | 3.05× faster |
| int64 | scalar 3 | 213.5 | 70.0 | 3.05× faster |
| integer remainder | 1,024 elements, int64 | 1,623.2 | 530.1 | 3.06× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| Array method: sum | 1,024 elements | 528.4 | 170.2 | 3.10× faster |
| trace | 1 × 3 | 754.5 | 243.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,350.0 | 3.11× faster |
| positive | 1,024 elements | 614.7 | 197.7 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 5,200.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| intp | scalar 1,024 | 218.0 | 69.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| intp | scalar 3 | 220.0 | 70.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,800.0 | 3.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 270.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,395.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 840.0 | 265.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,900.0 | 5,000.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 1,300.0 | 3.19× faster |
| random.randint | 1,024 elements | 8,919.5 | 2,792.5 | 3.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 390.0 | 3.21× faster |
| array equal | 3 elements | 864.5 | 269.5 | 3.21× faster |
| argmax | 1,024 elements | 1,040.5 | 323.5 | 3.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 670.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 4,900.0 | 3.22× faster |
| ix  | 3 elements | 1,667.2 | 517.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,000.0 | 620.0 | 3.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,550.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,175.0 | 4,700.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 4,800.0 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| squeeze | 1 × 3 | 249.0 | 77.0 | 3.23× faster |
| stack | 3 elements | 1,329.1 | 410.7 | 3.24× faster |
| frombuffer.offset | 3 elements | 445.0 | 137.5 | 3.24× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 17,560.0 | 5,417.6 | 3.24× faster |
| linspace: dtype=float64 | 512 samples | 3,275.0 | 1,010.0 | 3.24× faster |
| flatnonzero | 3 elements | 744.5 | 229.5 | 3.24× faster |
| broadcast to | 1,024 elements | 1,687.0 | 520.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| matmul | 3 elements | 471.9 | 144.8 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 690.0 | 3.26× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.7 | 155.8 | 3.28× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.0 | 154.1 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,299.5 | 1,000.0 | 3.30× faster |
| where | 1,024 elements | 1,078.7 | 326.9 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: std correction | 512 × 3, float64 | 15,520.0 | 4,700.0 | 3.30× faster |
| integer mod | 1,024 elements, int64 | 1,626.5 | 490.9 | 3.31× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,647.4 | 497.0 | 3.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.0 | 650.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,950.0 | 4,800.0 | 3.32× faster |
| Array method: sum | 3 elements | 351.2 | 105.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 2,120.0 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,349.5 | 2,200.0 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,200.0 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,200.0 | 3.34× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 496.7 | 148.5 | 3.34× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 550.0 | 3.35× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 260.0 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,444.9 | 1,319.7 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| diff | 3 elements | 1,361.0 | 404.0 | 3.37× faster |
| fliplr | 1,024 elements | 310.0 | 92.0 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 503.4 | 149.2 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 560.0 | 3.38× faster |
| identity | 32 × 32 | 1,369.0 | 405.5 | 3.38× faster |
| moveaxis | 16 × 64 | 2,009.0 | 595.0 | 3.38× faster |
| Array method: prod | 1,024 elements | 1,754.5 | 518.5 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 900.0 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| Array method: any | 1,024 elements | 931.0 | 273.0 | 3.41× faster |
| ix  | 1,024 elements | 1,743.0 | 510.9 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| diff | 1,024 elements | 1,625.0 | 475.0 | 3.42× faster |
| Output reuse: mean | 512 × 3, float64 | 5,885.0 | 1,720.0 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.6 | 148.1 | 3.43× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.9 | 146.9 | 3.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 516.1 | 149.9 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| random.rand | 3 elements | 456.5 | 132.5 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.0 | 148.8 | 3.45× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,615.0 | 1,620.0 | 3.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 300.0 | 3.47× faster |
| meshgrid | two 32-element vectors | 7,834.0 | 2,258.5 | 3.47× faster |
| moveaxis | 1 × 3 | 2,051.0 | 590.5 | 3.47× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,115.0 | 320.0 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 520.7 | 149.3 | 3.49× faster |
| where | 3 elements | 487.1 | 139.4 | 3.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| mod | 1,024 elements | 4,888.8 | 1,389.4 | 3.52× faster |
| nonzero | 1,024 elements | 2,296.5 | 652.5 | 3.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,350.0 | 950.0 | 3.53× faster |
| linspace: dtype=int64 | 512 samples | 3,960.0 | 1,120.0 | 3.54× faster |
| 3D vector addition | indexed row, tuple as left operand | 525.5 | 148.6 | 3.54× faster |
| log10 | 1,024 elements | 5,257.0 | 1,485.0 | 3.54× faster |
| remainder | 1,024 elements | 5,178.0 | 1,461.8 | 3.54× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 550.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| broadcast arrays | 1,024 elements | 965.0 | 272.0 | 3.55× faster |
| frombuffer.offset | 1,024 elements | 487.0 | 137.0 | 3.55× faster |
| Arguments: fromiter count | 512 Python integers | 7,325.0 | 2,060.0 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.7 | 147.6 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.6 | 147.0 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,099.5 | 4,500.0 | 3.58× faster |
| 3D vector addition | indexed row, tuple as right operand | 555.1 | 154.9 | 3.58× faster |
| integer operator.matmul | 3 elements, int64 | 452.2 | 126.1 | 3.59× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 290.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,910.0 | 530.0 | 3.60× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 516.8 | 143.3 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| ravel multi index | 3 elements | 618.5 | 171.0 | 3.62× faster |
| ones like | 1,024 elements | 1,032.5 | 284.0 | 3.64× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 340.0 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,245.0 | 610.0 | 3.68× faster |
| Arguments: searchsorted right | 512 elements | 830.0 | 225.0 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 524.3 | 142.1 | 3.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 650.0 | 3.69× faster |
| integer divide | 3 elements, int64 | 516.0 | 139.6 | 3.70× faster |
| 2D vector addition | existing row, tuple as left operand | 423.7 | 114.6 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,595.0 | 970.0 | 3.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| linspace: retstep=True | 512 samples | 3,055.0 | 820.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| flatnonzero | 1,024 elements | 2,649.5 | 710.5 | 3.73× faster |
| hstack | 1,024 elements | 1,349.6 | 361.9 | 3.73× faster |
| rollaxis | 1 × 3 | 504.0 | 135.0 | 3.73× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,830.0 | 490.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,150.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| take | 3 elements | 674.5 | 179.5 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.0 | 147.2 | 3.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.3 | 113.5 | 3.76× faster |
| rollaxis | 16 × 64 | 506.5 | 134.5 | 3.77× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,260.0 | 600.0 | 3.77× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,395.0 | 370.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| broadcast shapes | 1,024 elements | 888.0 | 235.0 | 3.78× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,400.0 | 370.0 | 3.78× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,255.0 | 3.78× faster |
| identity | 2 × 2 | 1,128.0 | 297.5 | 3.79× faster |
| linalg.norm | 1,024 elements | 1,206.3 | 317.7 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| isposinf | 1,024 elements | 1,369.5 | 359.0 | 3.81× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,770.0 | 1,250.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| broadcast shapes | 3 elements | 901.5 | 236.0 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 430.6 | 112.6 | 3.82× faster |
| vecdot | 3 elements | 425.0 | 111.0 | 3.83× faster |
| deg2rad | 1,024 elements | 1,250.3 | 326.3 | 3.83× faster |
| squared distance | 1,024 elements | 1,324.0 | 345.5 | 3.83× faster |
| 3D vector subtraction | existing row, tuple as left operand | 459.1 | 119.8 | 3.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.2 | 111.8 | 3.85× faster |
| integer true divide | 3 elements, int64 | 538.2 | 139.6 | 3.86× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| fromiter | 1,024 elements | 14,129.5 | 3,652.5 | 3.87× faster |
| std | 1,024 elements | 5,960.0 | 1,539.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector addition | existing row, tuple as left operand | 446.0 | 115.0 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.2 | 108.6 | 3.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,310.0 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D vector addition | existing row, tuple as right operand | 446.4 | 114.1 | 3.91× faster |
| Output reuse: radians | 512 × 3, float64 | 1,685.0 | 430.0 | 3.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| broadcast arrays | 3 elements | 1,094.5 | 277.5 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.1 | 113.1 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,000.0 | 3.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,199.5 | 3.96× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,330.0 | 1,345.0 | 3.96× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.7 | 114.2 | 3.96× faster |
| matmul | 1,024 elements | 880.9 | 221.0 | 3.99× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.5 | 112.3 | 3.99× faster |
| radians | 1,024 elements | 1,245.4 | 311.6 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 447.5 | 111.8 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,340.0 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 546.8 | 136.3 | 4.01× faster |
| Output reuse: var | 512 × 3, float64 | 14,150.0 | 3,520.0 | 4.02× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,295.0 | 3,555.0 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.2 | 108.6 | 4.03× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,080.0 | 4.04× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 452.1 | 111.8 | 4.04× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,955.0 | 7,160.0 | 4.04× faster |
| Array method: all | 3 elements | 615.3 | 151.9 | 4.05× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,545.0 | 380.0 | 4.07× faster |
| 3D vector addition | existing row, tuple as right operand | 466.6 | 113.8 | 4.10× faster |
| expand dims | 1,024 elements | 1,186.0 | 289.0 | 4.10× faster |
| expand dims | 3 elements | 1,185.5 | 288.5 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,000.0 | 4.13× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,900.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,190.0 | 1,000.0 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.1 | 113.7 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 350.0 | 4.20× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,010.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| full like | 3 elements | 603.0 | 142.5 | 4.23× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.0 | 670.0 | 4.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 200.0 | 4.25× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 190.0 | 4.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,250.0 | 2,400.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| ptp | 1,024 elements | 1,594.5 | 373.0 | 4.27× faster |
| around | 1,024 elements | 963.0 | 225.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| full | 3 elements | 483.0 | 112.5 | 4.29× faster |
| clip | 1,024 elements | 1,700.6 | 395.6 | 4.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,750.0 | 1,100.0 | 4.32× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,900.0 | 440.0 | 4.32× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,030.0 | 470.0 | 4.32× faster |
| bincount | 1,024 elements | 1,243.0 | 287.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| unique: return index | 512 elements | 9,059.9 | 2,085.0 | 4.35× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,969.9 | 7,125.0 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 850.0 | 4.35× faster |
| operator.matmul | 3 elements | 431.5 | 99.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| 2D vector cross product | pre-existing rows | 335.2 | 76.6 | 4.38× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,086.0 | 5,036.7 | 4.39× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.0 | 280.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| array split | 3 elements | 3,799.0 | 862.0 | 4.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 600.0 | 4.42× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.0 | 1,070.0 | 4.42× faster |
| array split | 1,024 elements | 4,490.0 | 1,014.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| cumsum | 1,024 elements | 4,497.5 | 1,015.5 | 4.43× faster |
| broadcast to | 3 elements | 1,703.0 | 384.0 | 4.43× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| meshgrid | two 3-element vectors | 7,223.5 | 1,625.0 | 4.45× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 640.0 | 4.45× faster |
| Output reuse: prod | 512 × 3, float64 | 4,285.0 | 960.0 | 4.46× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,365.0 | 1,650.0 | 4.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,350.0 | 750.0 | 4.47× faster |
| Arguments: var correction | 512 × 3, float64 | 15,010.0 | 3,360.0 | 4.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,220.0 | 940.0 | 4.49× faster |
| Array protocol: iter | 1,024 int64 elements | 22,195.0 | 4,940.9 | 4.49× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 180.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| split | 1,024 elements | 4,922.0 | 1,090.0 | 4.52× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,040.0 | 3,330.0 | 4.52× faster |
| round | 1,024 elements | 903.2 | 198.5 | 4.55× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,689.9 | 6,070.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| interp | 1,024 elements | 3,265.5 | 715.0 | 4.57× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,715.0 | 1,030.0 | 4.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,545.0 | 6,235.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 1,100.0 | 4.59× faster |
| interp.unordered | 3 elements | 549.5 | 119.5 | 4.60× faster |
| distance | 1,024 elements | 1,840.1 | 398.7 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,500.0 | 4.64× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,435.0 | 1,170.0 | 4.65× faster |
| vecdot | 1,024 elements | 848.0 | 182.5 | 4.65× faster |
| repeat | 3 elements | 644.0 | 138.5 | 4.65× faster |
| degrees | 1,024 elements | 1,190.0 | 255.4 | 4.66× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 360.0 | 4.67× faster |
| rad2deg | 1,024 elements | 1,243.6 | 264.9 | 4.69× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,970.0 | 630.0 | 4.71× faster |
| 3D vector dot product | pre-existing rows | 349.1 | 74.0 | 4.72× faster |
| Output reuse: take | 512 × 3, float64 | 2,040.0 | 430.0 | 4.74× faster |
| split | 3 elements | 4,383.5 | 922.0 | 4.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| dot | 3 elements | 353.0 | 74.1 | 4.76× faster |
| argwhere | 1,024 elements | 3,530.5 | 739.7 | 4.77× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 200.0 | 4.80× faster |
| prod | 1,024 elements | 2,198.0 | 454.5 | 4.84× faster |
| 2D vector dot product | pre-existing rows | 354.0 | 73.0 | 4.85× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,435.0 | 500.0 | 4.87× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,700.0 | 2,400.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,980.0 | 1,020.0 | 4.88× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,760.0 | 360.0 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 195.0 | 4.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| Array method: mean | 1,024 elements | 1,664.5 | 337.0 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,470.0 | 500.0 | 4.94× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.0 | 360.0 | 4.94× faster |
| inner | 3 elements | 452.5 | 91.5 | 4.95× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| inner | 1,024 elements | 889.5 | 176.5 | 5.04× faster |
| operator.matmul | 1,024 elements | 871.0 | 172.5 | 5.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,710.0 | 930.0 | 5.06× faster |
| interp | 3 elements | 596.0 | 117.0 | 5.09× faster |
| array | 1,024 elements | 20,454.0 | 4,013.6 | 5.10× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,440.0 | 670.0 | 5.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,200.0 | 5.17× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,049.9 | 200.0 | 5.25× faster |
| squared length | 1,024 elements | 829.0 | 157.7 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,710.0 | 5.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| Array method: mean | 3 elements | 1,466.0 | 277.5 | 5.28× faster |
| amin | 1,024 elements | 1,034.4 | 195.8 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| determinant | 32 × 32 | 6,308.8 | 1,188.7 | 5.31× faster |
| dot | 1,024 elements | 798.1 | 150.0 | 5.32× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 500.0 | 5.34× faster |
| Arguments: unique options | 512 elements | 16,465.0 | 3,070.0 | 5.36× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 480.0 | 5.38× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| linalg.det | 32 × 32 | 6,494.5 | 1,197.5 | 5.42× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,295.0 | 1,340.0 | 5.44× faster |
| hstack | 3 elements | 910.7 | 166.7 | 5.46× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 230.0 | 5.48× faster |
| amax | 1,024 elements | 1,084.1 | 197.8 | 5.48× faster |
| diagflat | 32 elements | 2,568.0 | 467.5 | 5.49× faster |
| squared length | 3 elements | 387.1 | 70.4 | 5.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 280.0 | 5.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,940.0 | 1,260.0 | 5.51× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 250.0 | 5.52× faster |
| Output reuse: logical and | 8 × 3, float64 | 999.9 | 180.0 | 5.55× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| 2D vector squared length | pre-existing rows | 389.4 | 69.9 | 5.57× faster |
| argmin | 1,024 elements | 1,042.0 | 184.0 | 5.66× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 150.0 | 5.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,241.1 | 214.9 | 5.78× faster |
| 3D vector squared length | pre-existing rows | 404.8 | 69.9 | 5.79× faster |
| isclose | 1,024 elements | 10,329.0 | 1,783.5 | 5.79× faster |
| ones | 3 elements | 543.4 | 93.7 | 5.80× faster |
| zeros like | 1,024 elements | 916.4 | 157.8 | 5.81× faster |
| Output reuse: all | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 290.0 | 5.83× faster |
| ravel multi index | 1,024 elements | 3,764.5 | 645.0 | 5.84× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 225.0 | 5.87× faster |
| Output reuse: take | 8 × 3, float64 | 1,120.0 | 190.0 | 5.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,640.0 | 1,800.0 | 5.91× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,065.0 | 180.0 | 5.92× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,845.0 | 480.0 | 5.93× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,990.0 | 3,030.0 | 5.94× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,960.0 | 330.0 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,415.0 | 6.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,695.0 | 1,780.0 | 6.01× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,840.0 | 470.0 | 6.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,185.0 | 1,850.0 | 6.05× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,090.0 | 500.0 | 6.18× faster |
| argmax | 3 elements | 764.5 | 123.5 | 6.19× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,915.0 | 470.0 | 6.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,415.0 | 2,160.0 | 6.21× faster |
| unique: return index | 8 elements | 2,805.0 | 450.0 | 6.23× faster |
| sum | 1,024 elements | 1,163.6 | 184.2 | 6.32× faster |
| integer absolute | 1,024 elements, int64 | 1,298.6 | 204.3 | 6.36× faster |
| linspace | 1,024 elements | 3,199.3 | 497.9 | 6.43× faster |
| argmin | 3 elements | 782.0 | 121.5 | 6.44× faster |
| outer | 3 elements | 1,092.0 | 169.5 | 6.44× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,950.0 | 2,000.0 | 6.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 435.0 | 6.62× faster |
| diagflat | 3 elements | 2,314.0 | 349.5 | 6.62× faster |
| ones like | 3 elements | 784.0 | 117.5 | 6.67× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,270.0 | 190.0 | 6.68× faster |
| argsort | 3 elements, non-monotonic | 902.5 | 135.0 | 6.69× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 490.0 | 6.69× faster |
| random.uniform | 3 elements | 1,167.5 | 174.0 | 6.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,745.0 | 260.0 | 6.71× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,420.0 | 210.0 | 6.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| searchsorted | 3 elements | 658.5 | 96.0 | 6.86× faster |
| tile | 1,024 elements | 2,211.5 | 322.0 | 6.87× faster |
| round | 3 elements | 669.0 | 97.1 | 6.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,800.0 | 6.94× faster |
| allclose | 1,024 elements | 11,530.5 | 1,660.0 | 6.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 3,095.0 | 440.0 | 7.03× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 150.0 | 7.07× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| isneginf | 3 elements | 852.5 | 119.5 | 7.13× faster |
| zeros like | 3 elements | 686.0 | 96.1 | 7.14× faster |
| any | 3 elements | 1,217.0 | 170.0 | 7.16× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,320.0 | 1,720.0 | 7.16× faster |
| ptp | 3 elements | 1,422.5 | 198.5 | 7.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: retstep=True | 8 samples | 2,665.0 | 370.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 340.0 | 7.21× faster |
| around | 3 elements | 938.0 | 129.0 | 7.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,065.0 | 3,650.0 | 7.42× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,070.0 | 3,640.0 | 7.44× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,500.0 | 470.0 | 7.45× faster |
| cumsum | 3 elements | 1,015.0 | 135.5 | 7.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 900.0 | 7.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| Arguments: interp period | 8 elements | 6,135.0 | 800.0 | 7.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,845.0 | 3,620.0 | 7.69× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,770.0 | 3,740.0 | 7.69× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,834.9 | 3,610.0 | 7.71× faster |
| nansum | 1,024 elements, finite/NaN | 4,378.0 | 565.5 | 7.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,214.9 | 3,500.0 | 7.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,439.9 | 3,470.0 | 7.91× faster |
| interp.unordered | 1,024 elements | 48,251.0 | 6,080.0 | 7.94× faster |
| prod | 3 elements | 987.5 | 124.0 | 7.96× faster |
| indices | 2 × 2 | 1,661.0 | 208.5 | 7.97× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,670.0 | 3,450.0 | 8.02× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 180.0 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| cumprod | 3 elements | 996.2 | 121.4 | 8.21× faster |
| amax | 3 elements | 946.2 | 114.9 | 8.23× faster |
| squared distance | 3 elements | 625.8 | 75.8 | 8.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 750.0 | 8.27× faster |
| any | 1,024 elements | 1,385.0 | 167.0 | 8.29× faster |
| mean | 1,024 elements | 1,827.0 | 220.0 | 8.30× faster |
| amin | 3 elements | 900.7 | 107.3 | 8.39× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 225.0 | 8.40× faster |
| 3D vector squared distance | pre-existing rows | 616.2 | 72.9 | 8.45× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,905.0 | 225.0 | 8.47× faster |
| sum | 3 elements | 937.3 | 110.2 | 8.51× faster |
| isposinf | 3 elements | 1,028.5 | 120.5 | 8.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,950.0 | 800.0 | 8.69× faster |
| clip | 3 elements | 1,404.8 | 161.5 | 8.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D vector squared distance | pre-existing rows | 652.6 | 74.2 | 8.80× faster |
| 3D vector length (norm) | pre-existing rows | 738.8 | 82.7 | 8.93× faster |
| 2D vector length (norm) | pre-existing rows | 738.3 | 82.5 | 8.95× faster |
| linalg.norm | 3 elements | 737.0 | 82.3 | 8.96× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 260.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,465.0 | 270.0 | 9.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| cross | 1,024 × 3 | 17,028.0 | 1,859.7 | 9.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| fabs | 1,024 elements | 2,119.0 | 228.0 | 9.29× faster |
| roll | 1,024 elements | 4,537.0 | 485.5 | 9.35× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 520.0 | 9.42× faster |
| Output reuse: mean | 8 × 3, float64 | 2,365.0 | 250.0 | 9.46× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,650.0 | 700.0 | 9.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 190.0 | 9.58× faster |
| 2D vector distance | pre-existing rows | 1,029.4 | 105.0 | 9.80× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 650.0 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 650.0 | 10.00× faster |
| 3D vector distance | pre-existing rows | 1,038.5 | 103.5 | 10.03× faster |
| all | 3 elements | 1,131.7 | 112.4 | 10.07× faster |
| distance | 3 elements | 1,057.0 | 104.2 | 10.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,430.0 | 830.0 | 10.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,764.0 | 1,890.0 | 10.46× faster |
| nansum | 3 elements, finite/NaN | 2,298.5 | 219.0 | 10.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,350.0 | 700.0 | 10.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 470.0 | 10.68× faster |
| mean | 3 elements | 1,684.5 | 156.5 | 10.76× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,075.0 | 280.0 | 10.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 180.0 | 11.06× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.0 | 490.0 | 11.22× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,350.0 | 650.0 | 11.31× faster |
| Output reuse: var | 8 × 3, float64 | 5,205.0 | 460.0 | 11.32× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 240.0 | 11.46× faster |
| linalg.det | 3 × 3 | 1,521.0 | 131.2 | 11.59× faster |
| determinant | 3 × 3 | 1,516.4 | 129.7 | 11.69× faster |
| random.randint | 3 elements | 2,748.5 | 223.0 | 12.33× faster |
| interp.periodic | 3 elements | 8,668.5 | 700.0 | 12.38× faster |
| linspace | 3 elements | 2,473.5 | 199.7 | 12.39× faster |
| normalize | 3 elements | 1,156.9 | 92.9 | 12.45× faster |
| unique: return counts | 8 elements | 5,175.0 | 410.0 | 12.62× faster |
| 3D vector normalization | pre-existing rows | 1,171.7 | 92.8 | 12.63× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,974.5 | 1,661.0 | 12.63× faster |
| 2D vector normalization | pre-existing rows | 1,168.1 | 92.4 | 12.64× faster |
| Arguments: unique equal nan | 8 elements | 4,985.0 | 390.0 | 12.78× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,519.9 | 2,280.0 | 12.95× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,879.9 | 660.0 | 13.45× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,320.0 | 2,240.0 | 13.54× faster |
| argwhere | 3 elements | 1,629.9 | 118.5 | 13.75× faster |
| tile | 3 elements | 1,934.5 | 140.0 | 13.82× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,939.9 | 570.0 | 13.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,005.0 | 2,060.0 | 14.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,290.0 | 2,290.0 | 14.10× faster |
| roll | 3 elements | 4,490.0 | 317.5 | 14.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,005.0 | 2,050.0 | 14.15× faster |
| Array protocol: contains | 3 int64 elements | 1,001.8 | 69.3 | 14.46× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,639.9 | 2,250.0 | 14.51× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,510.0 | 2,030.0 | 14.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,504.9 | 2,025.0 | 14.57× faster |
| Arguments: var correction | 8 × 3, float64 | 5,315.0 | 360.0 | 14.76× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,370.0 | 360.0 | 14.92× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,575.0 | 370.0 | 15.07× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 370.0 | 15.14× faster |
| nanmax | 3 elements, finite/NaN | 1,687.5 | 109.5 | 15.41× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,325.0 | 340.0 | 15.66× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,985.0 | 380.0 | 15.75× faster |
| nanmin | 3 elements, finite/NaN | 1,732.0 | 108.5 | 15.96× faster |
| Arguments: unique options | 8 elements | 9,285.0 | 580.0 | 16.01× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,185.0 | 1,530.0 | 17.77× faster |
| unique | 1,024 elements | 8,231.0 | 463.0 | 17.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,175.0 | 1,520.0 | 17.88× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,064.9 | 1,495.0 | 18.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,780.0 | 1,470.0 | 18.90× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,215.0 | 815.0 | 19.90× faster |
| unique | 3 elements | 4,800.0 | 235.4 | 20.39× faster |
| std | 3 elements | 5,160.0 | 229.0 | 22.53× faster |
| unique: axis=0, return index | 8 × 2 | 17,070.0 | 550.0 | 31.04× faster |
| unique: axis=0, return counts | 512 × 2 | 133,564.8 | 4,300.0 | 31.06× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 21,010.0 | 675.0 | 31.13× faster |
| isclose | 3 elements | 8,531.0 | 274.0 | 31.14× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,210.0 | 710.0 | 31.28× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,874.8 | 4,590.0 | 33.74× faster |
| unique: axis=0, return counts | 8 × 2 | 18,455.0 | 530.0 | 34.82× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 189,319.9 | 5,320.0 | 35.59× faster |
| unique: axis=0, return index | 512 × 2 | 146,194.8 | 3,890.0 | 37.58× faster |
| allclose | 3 elements | 9,506.5 | 150.0 | 63.38× faster |
| 3D vector cross product | pre-existing rows | 10,977.0 | 100.6 | 109.12× faster |
| Array protocol: repr | 3 int64 elements | 12,855.0 | 108.4 | 118.59× faster |
| cross | 3 elements | 11,677.0 | 96.0 | 121.64× faster |
| coplanar | 4 points | 13,620.0 | 51.5 | 264.47× faster |
| coplanar | 1,024 points | 698,129.9 | 1,001.5 | 697.08× faster |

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
