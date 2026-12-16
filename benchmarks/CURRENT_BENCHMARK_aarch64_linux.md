# nvarray full benchmark (aarch64, linux)

**2026-12-16 03:34 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.49× faster** · Average nvarray vs NumPy: **4.03× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D logical and with broadcast output **NumPy wins** | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,600.0 | 1.33× slower |
| in-place power **NumPy wins** | 1,024 elements | 900.0 | 1,000.0 | 1.11× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 71.0 | 1.08× slower |
| 2D not equal with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 2,900.0 | 3,100.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 70.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 95,503.5 | 96,686.5 | 1.01× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 211.3 | 212.1 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 56.3 | 56.4 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 56.3 | 56.3 | same speed |
| Array method: tolist | 3 elements | 136.0 | 133.6 | 1.02× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,104.5 | 69,852.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 17,262.0 | 16,297.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,950.0 | 11,000.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.8 | 88.7 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 250.0 | 228.0 | 1.10× faster |
| Array method: reshape | 1,024 elements | 172.1 | 156.2 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 281.3 | 253.7 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 82,331.0 | 73,757.5 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,304.6 | 1,137.9 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 62,394.5 | 54,353.5 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,485.9 | 1,293.5 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 2,250.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| zeros | 1,024 elements | 215.8 | 176.6 | 1.22× faster |
| Array method: transpose | 3 elements | 207.5 | 169.5 | 1.22× faster |
| Array method: reshape | 3 elements | 165.7 | 135.1 | 1.23× faster |
| Array method: transpose | 1,024 elements | 200.0 | 163.0 | 1.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 111.7 | 87.8 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 170.5 | 133.5 | 1.28× faster |
| Array method: ravel | 3 elements | 111.5 | 87.0 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| empty | 1,024 elements | 151.1 | 116.2 | 1.30× faster |
| minimum | 1,024 elements | 430.7 | 329.9 | 1.31× faster |
| maximum | 1,024 elements | 426.2 | 324.8 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,407.8 | 1,068.4 | 1.32× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 520.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,700.0 | 9,500.0 | 1.34× faster |
| true divide | 1,024 elements | 462.9 | 345.3 | 1.34× faster |
| unique | 1,024 elements | 8,703.0 | 6,484.2 | 1.34× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 280.0 | 1.36× faster |
| arange | 1,024 elements | 634.6 | 465.1 | 1.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,330.0 | 965.0 | 1.38× faster |
| divide | 1,024 elements | 469.4 | 340.0 | 1.38× faster |
| nvarray | 3 elements | 136.0 | 97.9 | 1.39× faster |
| where(condition): 1d | 8 elements | 320.0 | 230.0 | 1.39× faster |
| Output reuse: sqrt | 512 × 3, float64 | 850.0 | 610.0 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,700.0 | 9,820.0 | 1.40× faster |
| add | 1,024 elements | 423.7 | 302.8 | 1.40× faster |
| atleast 1d | 3 elements | 208.5 | 149.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,450.0 | 10,300.0 | 1.40× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,925.0 | 9,855.0 | 1.41× faster |
| count nonzero | 1,024 elements | 540.5 | 382.5 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 7,000.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,075.0 | 9,925.0 | 1.42× faster |
| nvarray | 1,024 elements | 210.8 | 148.4 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,950.0 | 7,000.0 | 1.42× faster |
| logical xor | 1,024 elements | 851.0 | 597.2 | 1.42× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 400.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 480.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| sqrt | 1,024 elements | 579.0 | 400.6 | 1.45× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,270.0 | 1,570.0 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 650.0 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 580.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| zeros | 3 elements | 138.4 | 95.3 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,258.1 | 865.3 | 1.45× faster |
| empty | 3 elements | 129.3 | 88.7 | 1.46× faster |
| multiply | 1,024 elements | 432.5 | 296.4 | 1.46× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 950.0 | 650.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,753.6 | 1,877.4 | 1.47× faster |
| pow | 3 elements | 259.0 | 175.6 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,280.6 | 865.3 | 1.48× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 16,200.0 | 10,900.0 | 1.49× faster |
| integer greater | 1,024 elements, int64 | 399.8 | 268.6 | 1.49× faster |
| flip | 1,024 elements | 368.0 | 247.0 | 1.49× faster |
| mod | 3 elements | 259.5 | 173.7 | 1.49× faster |
| atleast 1d | 1,024 elements | 206.5 | 138.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 2,022.2 | 1,351.0 | 1.50× faster |
| squeeze | 1 × 3 | 242.5 | 162.0 | 1.50× faster |
| isnan | 1,024 elements | 383.5 | 256.0 | 1.50× faster |
| array | 3 elements | 227.3 | 151.6 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 750.0 | 500.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| isinf | 1,024 elements | 379.5 | 252.5 | 1.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,895.0 | 5,245.0 | 1.51× faster |
| float64 | scalar 1,024 | 129.0 | 85.5 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 550.0 | 1.51× faster |
| power | 3 elements | 262.9 | 174.2 | 1.51× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,300.0 | 855.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| integer divmod | 1,024 elements, int64 | 1,921.5 | 1,260.9 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 413.4 | 270.8 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,520.0 | 4,910.0 | 1.53× faster |
| flip | 3 elements | 373.0 | 243.5 | 1.53× faster |
| integer less | 1,024 elements, int64 | 418.5 | 272.8 | 1.53× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,950.0 | 12,350.0 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| float64 | scalar 3 | 130.0 | 84.5 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,120.0 | 3,970.0 | 1.54× faster |
| add | 3 elements | 243.4 | 157.8 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 2,440.0 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 421.1 | 271.7 | 1.55× faster |
| remainder | 3 elements | 255.2 | 164.4 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| arctan | 1,024 elements | 3,611.0 | 2,318.5 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| random.rand | 1,024 elements | 4,258.5 | 2,732.0 | 1.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,185.0 | 3,965.0 | 1.56× faster |
| equal | 1,024 elements | 404.8 | 259.2 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| less equal | 1,024 elements | 403.7 | 257.9 | 1.57× faster |
| deg2rad | 3 elements | 215.5 | 137.6 | 1.57× faster |
| var | 1,024 elements | 5,536.5 | 3,527.5 | 1.57× faster |
| degrees | 3 elements | 215.9 | 137.4 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| radians | 3 elements | 216.5 | 137.6 | 1.57× faster |
| Array method: astype | 1,024 elements | 481.1 | 305.6 | 1.57× faster |
| bitwise and | 1,024 elements | 496.0 | 314.7 | 1.58× faster |
| greater equal | 1,024 elements | 406.4 | 257.4 | 1.58× faster |
| var | 3 elements | 4,798.5 | 3,035.5 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 426.5 | 269.7 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,150.0 | 1.58× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 860.0 | 1.58× faster |
| iterable | 1,024 elements | 111.5 | 70.5 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,270.0 | 3,330.0 | 1.58× faster |
| take | 1,024 elements | 1,311.5 | 828.5 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 950.0 | 600.0 | 1.58× faster |
| less | 1,024 elements | 429.6 | 271.0 | 1.59× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 315.0 | 1.59× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 630.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 483.8 | 304.4 | 1.59× faster |
| operator.xor | 1,024 elements | 481.8 | 302.3 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 414.5 | 259.4 | 1.60× faster |
| Array method: copy | 3 elements | 179.5 | 112.2 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| integer operator.subtract | 1,024 elements, int64 | 507.0 | 316.7 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.3 | 275.4 | 1.60× faster |
| multiply | 3 elements | 242.9 | 151.4 | 1.60× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,450.0 | 900.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,800.0 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 415.1 | 257.6 | 1.61× faster |
| integer operator.less | 1,024 elements, int64 | 432.9 | 268.5 | 1.61× faster |
| rad2deg | 3 elements | 229.8 | 142.3 | 1.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 650.0 | 1.62× faster |
| Array method: all | 1,024 elements | 822.5 | 508.9 | 1.62× faster |
| subtract | 3 elements | 250.5 | 154.9 | 1.62× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| Output reuse: isfinite | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| bitwise xor | 1,024 elements | 493.5 | 303.2 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| Arguments: bincount weights | 512 elements | 980.0 | 600.0 | 1.63× faster |
| Array method: flatten | 3 elements | 184.3 | 112.8 | 1.63× faster |
| Array method: copy | 1,024 elements | 340.4 | 208.3 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,100.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,050.0 | 1.64× faster |
| greater | 1,024 elements | 423.5 | 258.3 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 639.9 | 390.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,220.0 | 9,860.0 | 1.65× faster |
| iterable | 3 elements | 116.0 | 70.5 | 1.65× faster |
| bincount | 3 elements | 256.5 | 155.5 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,150.0 | 1.66× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 16,800.0 | 10,100.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| power | 1,024 elements | 7,166.0 | 4,291.3 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 457.5 | 273.3 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,900.0 | 5,900.0 | 1.68× faster |
| round.decimals | 1,024 elements | 2,358.5 | 1,405.5 | 1.68× faster |
| 2D vector addition | pre-existing rows | 272.9 | 162.6 | 1.68× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| fmax | 1,024 elements | 474.0 | 282.0 | 1.68× faster |
| pow | 1,024 elements | 7,173.8 | 4,265.6 | 1.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.9 | 303.5 | 1.68× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,900.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,350.0 | 4,360.0 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,950.0 | 5,900.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| floor divide | 3 elements | 248.7 | 147.3 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 2,250.0 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 435.1 | 257.2 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.0 | 520.0 | 1.69× faster |
| Output reuse: isnan | 512 × 3, float64 | 475.0 | 280.0 | 1.70× faster |
| bitwise or | 1,024 elements | 513.3 | 302.3 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| sin out | 8 elements | 340.0 | 200.0 | 1.70× faster |
| around.decimals | 1,024 elements | 2,545.0 | 1,494.5 | 1.70× faster |
| arcsin | 1,024 elements | 4,334.5 | 2,545.0 | 1.70× faster |
| floor divide | 1,024 elements | 5,081.2 | 2,981.6 | 1.70× faster |
| fmin | 1,024 elements | 477.5 | 280.0 | 1.71× faster |
| logical and | 1,024 elements | 792.5 | 464.4 | 1.71× faster |
| Array method: flatten | 1,024 elements | 342.9 | 200.8 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 240.0 | 1.71× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 275.0 | 1.71× faster |
| not equal | 1,024 elements | 439.1 | 256.6 | 1.71× faster |
| arcsinh | 1,024 elements | 7,243.5 | 4,230.5 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| 3D vector subtraction | pre-existing rows | 282.0 | 164.1 | 1.72× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| signbit | 1,024 elements | 349.0 | 201.5 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 235.7 | 135.6 | 1.74× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 5,500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,500.0 | 1.75× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.1 | 157.5 | 1.75× faster |
| trunc | 3 elements | 250.0 | 143.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 452.6 | 258.6 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 528.9 | 301.9 | 1.75× faster |
| isfinite | 1,024 elements | 379.5 | 216.5 | 1.75× faster |
| logical or | 1,024 elements | 747.5 | 426.0 | 1.75× faster |
| subtract | 1,024 elements | 428.1 | 243.1 | 1.76× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 335.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 340.0 | 1.76× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 425.0 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| frombuffer.writable | 3 elements | 193.5 | 109.5 | 1.77× faster |
| integer multiply | 3 elements, int64 | 240.7 | 136.2 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,070.0 | 1,170.0 | 1.77× faster |
| 2D vector subtraction | pre-existing rows | 281.1 | 158.8 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 2,659.1 | 1,500.9 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,537.8 | 2,555.8 | 1.78× faster |
| integer add | 1,024 elements, int64 | 488.0 | 274.8 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 450.0 | 1.78× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 525.0 | 295.0 | 1.78× faster |
| 3D vector addition | pre-existing rows | 288.2 | 161.7 | 1.78× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 230.0 | 1.78× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| fabs | 3 elements | 252.5 | 141.5 | 1.78× faster |
| fmin.different | 1,024 elements | 439.0 | 246.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| random.seed | seed value | 1,794.5 | 1,002.0 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 1,203.9 | 672.1 | 1.79× faster |
| integer add | 3 elements, int64 | 254.4 | 142.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,010.0 | 560.0 | 1.80× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 460.0 | 1.80× faster |
| integer operator.multiply | 1,024 elements, int64 | 670.6 | 370.6 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 525.0 | 290.0 | 1.81× faster |
| rint | 1,024 elements | 382.0 | 211.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| trunc | 1,024 elements | 408.5 | 225.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,650.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| fmin | 3 elements | 279.5 | 153.5 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,020.0 | 1.82× faster |
| arcsinh | 3 elements | 262.0 | 143.5 | 1.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| copysign | 3 elements | 274.0 | 150.0 | 1.83× faster |
| true divide | 3 elements | 249.6 | 136.6 | 1.83× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,590.0 | 870.0 | 1.83× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 290.0 | 1.83× faster |
| divide | 3 elements | 236.8 | 129.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| empty like | 3 elements | 209.0 | 114.0 | 1.83× faster |
| square | 1,024 elements | 420.0 | 229.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,500.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,900.0 | 1.84× faster |
| fmax | 3 elements | 281.0 | 152.5 | 1.84× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 3,545.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| integer negative | 1,024 elements, int64 | 387.8 | 209.7 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,500.0 | 1.85× faster |
| arctan2 | 3 elements | 261.2 | 140.7 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| operator.divmod | 3 elements | 595.5 | 319.5 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 5,950.0 | 1.86× faster |
| integer subtract | 3 elements, int64 | 252.9 | 135.6 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 6,000.0 | 1.87× faster |
| square | 3 elements | 252.0 | 135.0 | 1.87× faster |
| integer divmod | 3 elements, int64 | 542.0 | 290.0 | 1.87× faster |
| integer divide | 1,024 elements, int64 | 1,256.7 | 672.1 | 1.87× faster |
| ndim | 1,024 elements | 159.0 | 85.0 | 1.87× faster |
| logical xor | 3 elements | 243.3 | 129.9 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,350.0 | 4,450.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| sinh | 3 elements | 268.0 | 142.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,195.0 | 3,820.0 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 455.1 | 241.6 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,200.0 | 5,400.0 | 1.89× faster |
| Output reuse: floor | 512 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| linalg.norm | 1,024 elements | 1,191.7 | 630.5 | 1.89× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 275.0 | 1.89× faster |
| Array method: min | 1,024 elements | 452.4 | 239.2 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| atleast 2d | 1,024 elements | 394.0 | 208.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Array method: max | 1,024 elements | 468.8 | 247.0 | 1.90× faster |
| logical or | 3 elements | 244.3 | 128.6 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| arange | 3 elements | 283.4 | 149.1 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| integer maximum | 1,024 elements, int64 | 480.3 | 252.2 | 1.90× faster |
| Output reuse: log2 | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,600.0 | 1.91× faster |
| rint | 3 elements | 234.5 | 123.0 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| logical and | 3 elements | 245.8 | 128.7 | 1.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: clip | 512 × 3, float64 | 1,960.0 | 1,020.0 | 1.92× faster |
| normalize | 1,024 elements | 1,864.9 | 970.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,484.6 | 772.1 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 670.0 | 1.93× faster |
| Array method: astype | 3 elements | 234.3 | 121.5 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 540.0 | 280.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 1,488.2 | 771.6 | 1.93× faster |
| logical not | 1,024 elements | 673.5 | 348.8 | 1.93× faster |
| integer operator.power | 1,024 elements, int64 | 1,500.4 | 776.1 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 13,450.0 | 6,950.0 | 1.94× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 910.0 | 470.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| abs | 1,024 elements | 391.2 | 201.8 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,900.0 | 8,200.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| integer abs | 3 elements, int64 | 239.6 | 123.2 | 1.94× faster |
| integer operator.add | 1,024 elements, int64 | 512.7 | 263.6 | 1.94× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 375.0 | 192.5 | 1.95× faster |
| fromiter | 3 elements | 452.0 | 232.0 | 1.95× faster |
| negative | 1,024 elements | 370.7 | 189.7 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| Output reuse: sinh | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,308.4 | 667.9 | 1.96× faster |
| ndim | 3 elements | 168.5 | 86.0 | 1.96× faster |
| integer equal | 3 elements, int64 | 242.8 | 123.9 | 1.96× faster |
| absolute | 1,024 elements | 374.9 | 191.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,700.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 5,500.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 6,000.0 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 610.0 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| Output reuse: signbit | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| Output reuse: tan | 512 × 3, float64 | 6,130.0 | 3,110.0 | 1.97× faster |
| integer remainder | 3 elements, int64 | 242.0 | 122.7 | 1.97× faster |
| integer power | 3 elements, int64 | 252.1 | 127.7 | 1.97× faster |
| left shift | 3 elements | 241.9 | 122.4 | 1.98× faster |
| integer operator.negative | 1,024 elements, int64 | 373.0 | 188.7 | 1.98× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 460.0 | 1.98× faster |
| exp | 1,024 elements | 3,379.5 | 1,705.5 | 1.98× faster |
| minimum | 3 elements | 244.9 | 123.2 | 1.99× faster |
| signbit | 3 elements | 248.5 | 125.0 | 1.99× faster |
| expm1 | 3 elements | 252.5 | 127.0 | 1.99× faster |
| copy | 1,024 elements | 457.5 | 230.0 | 1.99× faster |
| copy | 3 elements | 297.5 | 149.5 | 1.99× faster |
| maximum | 3 elements | 256.7 | 128.9 | 1.99× faster |
| hypot | 3 elements | 244.4 | 122.3 | 2.00× faster |
| random.uniform | 1,024 elements | 5,335.0 | 2,669.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| integer floor divide | 3 elements, int64 | 252.0 | 125.9 | 2.00× faster |
| Output reuse: power | 512 × 3, float64 | 10,680.0 | 5,330.0 | 2.00× faster |
| arcsin | 3 elements | 257.5 | 128.5 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,000.0 | 10,950.0 | 2.01× faster |
| sign | 1,024 elements | 695.6 | 345.9 | 2.01× faster |
| isnan | 3 elements | 251.5 | 125.0 | 2.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,100.0 | 6,500.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 5,700.0 | 2.02× faster |
| 3D vector component-wise multiplication | pre-existing rows | 311.1 | 153.7 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 4,188.7 | 2,068.8 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 1,900.0 | 2.03× faster |
| arctan | 3 elements | 256.5 | 126.5 | 2.03× faster |
| invert | 3 elements | 213.3 | 105.1 | 2.03× faster |
| arccos | 3 elements | 225.9 | 111.2 | 2.03× faster |
| tan | 3 elements | 231.0 | 113.7 | 2.03× faster |
| log | 3 elements | 253.0 | 124.5 | 2.03× faster |
| atleast 2d | 3 elements | 399.5 | 196.5 | 2.03× faster |
| integer operator.multiply | 3 elements, int64 | 278.0 | 136.7 | 2.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,400.0 | 5,600.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 5,500.0 | 2.04× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,580.0 | 775.0 | 2.04× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 500.0 | 2.04× faster |
| right shift | 3 elements | 256.6 | 125.6 | 2.04× faster |
| bitwise or | 3 elements | 255.5 | 125.0 | 2.04× faster |
| cos | 3 elements | 218.2 | 106.7 | 2.04× faster |
| left shift | 1,024 elements | 512.0 | 250.2 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| size | 3 elements | 199.0 | 97.0 | 2.05× faster |
| less equal | 3 elements | 250.0 | 121.8 | 2.05× faster |
| integer less equal | 3 elements, int64 | 255.8 | 124.4 | 2.06× faster |
| size | 1,024 elements | 196.5 | 95.5 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 3,450.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,150.0 | 2.06× faster |
| tan | 1,024 elements | 4,547.3 | 2,206.5 | 2.06× faster |
| bitwise invert | 3 elements | 214.0 | 103.8 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| sin | 3 elements | 231.5 | 112.2 | 2.06× faster |
| integer pow | 3 elements, int64 | 250.5 | 121.4 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| isinf | 3 elements | 258.5 | 125.0 | 2.07× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,350.0 | 2.07× faster |
| floor | 1,024 elements | 370.7 | 179.2 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 290.0 | 2.07× faster |
| integer operator.subtract | 3 elements, int64 | 284.1 | 137.3 | 2.07× faster |
| integer less | 3 elements, int64 | 257.3 | 124.3 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| integer mod | 3 elements, int64 | 255.6 | 123.1 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| exp | 3 elements | 256.5 | 123.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 278.1 | 132.9 | 2.09× faster |
| bitwise and | 3 elements | 264.2 | 126.2 | 2.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 530.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| integer maximum | 3 elements, int64 | 239.7 | 114.4 | 2.10× faster |
| integer greater equal | 3 elements, int64 | 258.7 | 123.4 | 2.10× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,740.0 | 3,690.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise and | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| log1p | 1,024 elements | 5,613.5 | 2,673.0 | 2.10× faster |
| integer not equal | 3 elements, int64 | 246.5 | 117.1 | 2.11× faster |
| fmin.different | 3 elements | 250.5 | 119.0 | 2.11× faster |
| concatenate | 3 elements | 406.5 | 193.0 | 2.11× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| isfinite | 3 elements | 263.5 | 124.5 | 2.12× faster |
| less | 3 elements | 259.5 | 122.6 | 2.12× faster |
| integer positive | 3 elements, int64 | 228.7 | 108.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 5,950.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 5,900.0 | 2.12× faster |
| expm1 | 1,024 elements | 4,056.0 | 1,911.5 | 2.12× faster |
| greater | 3 elements | 248.5 | 117.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| diagonal | 32 × 32 | 547.5 | 257.5 | 2.13× faster |
| bitwise xor | 3 elements | 253.9 | 119.4 | 2.13× faster |
| diagonal | 1 × 3 | 564.5 | 265.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| equal | 3 elements | 249.2 | 116.7 | 2.14× faster |
| integer greater | 3 elements, int64 | 246.7 | 115.5 | 2.14× faster |
| not equal | 3 elements | 260.4 | 121.8 | 2.14× faster |
| right shift | 1,024 elements | 548.3 | 256.2 | 2.14× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,440.0 | 1,140.0 | 2.14× faster |
| bitwise not | 3 elements | 224.9 | 105.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: log10 | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 5,550.0 | 2.14× faster |
| ceil | 1,024 elements | 391.4 | 182.4 | 2.15× faster |
| positive | 3 elements | 218.7 | 101.9 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 520.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 5,750.0 | 2.16× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| frombuffer | 3 elements | 232.0 | 107.5 | 2.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,550.0 | 7,200.0 | 2.16× faster |
| logical not | 3 elements | 219.5 | 101.6 | 2.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 555.0 | 2.16× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.7 | 123.3 | 2.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,560.0 | 720.0 | 2.17× faster |
| integer minimum | 3 elements, int64 | 253.5 | 116.9 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 247.5 | 114.0 | 2.17× faster |
| frombuffer | 1,024 elements | 233.5 | 107.5 | 2.17× faster |
| Output reuse: tan | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| operator.left shift | 3 elements | 276.9 | 127.3 | 2.18× faster |
| result type | 1,024 elements | 173.8 | 79.9 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,850.0 | 5,900.0 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,400.0 | 2.18× faster |
| around.decimals | 3 elements | 1,674.0 | 768.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| integer operator.power | 3 elements, int64 | 276.3 | 126.5 | 2.18× faster |
| integer negative | 3 elements, int64 | 228.5 | 104.6 | 2.18× faster |
| isscalar | 1,024 elements | 562.5 | 257.0 | 2.19× faster |
| Array method: max | 3 elements | 352.5 | 161.0 | 2.19× faster |
| isscalar | 3 elements | 561.0 | 256.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,070.0 | 1,400.0 | 2.19× faster |
| operator.floordiv | 3 elements | 278.3 | 126.8 | 2.19× faster |
| sqrt | 3 elements | 210.2 | 95.6 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 5,900.0 | 2.20× faster |
| 3D vector absolute value | pre-existing rows | 219.3 | 99.0 | 2.22× faster |
| operator.right shift | 1,024 elements | 592.0 | 267.2 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,400.0 | 2.22× faster |
| log1p | 3 elements | 292.0 | 131.0 | 2.23× faster |
| operator.left shift | 1,024 elements | 554.2 | 248.6 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D vector component-wise division | pre-existing rows | 298.4 | 133.7 | 2.23× faster |
| integer operator.greater | 3 elements, int64 | 269.7 | 120.7 | 2.23× faster |
| integer operator.less equal | 3 elements, int64 | 275.3 | 123.2 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 264.2 | 118.1 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 5,800.0 | 2.24× faster |
| greater equal | 3 elements | 261.4 | 116.5 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 265.4 | 118.2 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 800.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| operator.xor | 3 elements | 267.2 | 118.6 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 273.5 | 121.2 | 2.26× faster |
| sign | 3 elements | 232.1 | 102.8 | 2.26× faster |
| operator.right shift | 3 elements | 285.0 | 126.2 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 5,400.0 | 2.26× faster |
| empty like | 1,024 elements | 243.0 | 107.5 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 2,100.0 | 2.26× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 190.0 | 2.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,065.0 | 470.0 | 2.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.8 | 119.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,350.0 | 5,000.0 | 2.27× faster |
| integer operator.invert | 3 elements, int64 | 233.9 | 103.0 | 2.27× faster |
| negative | 3 elements | 217.7 | 95.8 | 2.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,300.0 | 10,250.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise and | 3 elements | 800.0 | 350.0 | 2.29× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,165.0 | 2,695.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,500.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 265.0 | 2.30× faster |
| 2D vector absolute value | pre-existing rows | 227.9 | 98.8 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,500.0 | 2.31× faster |
| 2D vector unary plus | pre-existing rows | 247.6 | 107.0 | 2.31× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 445.0 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 950.0 | 2.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer operator.positive | 1,024 elements, int64 | 470.8 | 202.9 | 2.32× faster |
| integer absolute | 3 elements, int64 | 277.9 | 119.7 | 2.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 5,700.0 | 2.32× faster |
| copysign | 1,024 elements | 744.0 | 320.0 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 450.0 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 484.1 | 206.9 | 2.34× faster |
| vstack | 1,024 elements | 1,778.5 | 759.5 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| integer operator.positive | 3 elements, int64 | 234.2 | 99.6 | 2.35× faster |
| integer operator.greater equal | 3 elements, int64 | 276.4 | 117.4 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,500.0 | 2.36× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,100.0 | 2.36× faster |
| integer absolute | 1,024 elements, int64 | 550.2 | 232.6 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.0 | 350.0 | 2.37× faster |
| floor | 3 elements | 218.9 | 92.2 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| integer operator.equal | 3 elements, int64 | 279.1 | 117.1 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 328.1 | 136.9 | 2.40× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,105.0 | 3,380.0 | 2.40× faster |
| arccos | 1,024 elements | 4,362.6 | 1,819.2 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| log10 | 3 elements | 318.0 | 132.5 | 2.40× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,850.0 | 6,600.0 | 2.40× faster |
| integer operator.absolute | 3 elements, int64 | 243.7 | 101.2 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,600.0 | 2.41× faster |
| hypot | 1,024 elements | 4,209.1 | 1,744.2 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,830.0 | 1,170.0 | 2.42× faster |
| result type | 3 elements | 167.7 | 69.3 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| interp.periodic | 1,024 elements | 28,101.0 | 11,591.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| 3D vector unary plus | pre-existing rows | 258.2 | 106.4 | 2.43× faster |
| Output reuse: cos | 512 × 3, float64 | 5,800.0 | 2,390.0 | 2.43× faster |
| abs | 3 elements | 238.1 | 98.1 | 2.43× faster |
| absolute | 3 elements | 231.6 | 95.4 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| invert | 1,024 elements | 471.0 | 193.7 | 2.43× faster |
| bitwise not | 1,024 elements | 451.8 | 185.8 | 2.43× faster |
| column stack | 1,024 elements | 2,222.5 | 913.5 | 2.43× faster |
| integer abs | 1,024 elements, int64 | 588.1 | 241.6 | 2.43× faster |
| log | 1,024 elements | 3,916.5 | 1,608.5 | 2.43× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 320.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,500.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,615.0 | 660.0 | 2.45× faster |
| divmod | 1,024 elements | 5,238.5 | 2,138.3 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 540.0 | 220.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,620.0 | 4,710.0 | 2.47× faster |
| Array method: min | 3 elements | 376.1 | 152.4 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| Array method: prod | 3 elements | 448.5 | 181.5 | 2.47× faster |
| ceil | 3 elements | 224.4 | 90.8 | 2.47× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| random.rand | 3 elements | 428.0 | 173.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 1,050.0 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 248.4 | 100.3 | 2.48× faster |
| indices | 32 × 32 | 3,781.0 | 1,526.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.0 | 4,700.0 | 2.48× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,250.0 | 2.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 15,150.0 | 6,100.0 | 2.48× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,550.0 | 4,650.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,100.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 4,300.0 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 470.0 | 2.49× faster |
| repeat | 1,024 elements | 1,858.5 | 746.0 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 2,700.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 477.1 | 189.5 | 2.52× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,690.0 | 670.0 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 458.8 | 181.7 | 2.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 450.0 | 2.53× faster |
| full | 1,024 elements | 716.5 | 282.5 | 2.54× faster |
| reshape | 1,024 elements | 512.5 | 202.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| log2 | 1,024 elements | 4,249.5 | 1,672.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 310.0 | 2.55× faster |
| bitwise invert | 1,024 elements | 474.5 | 185.9 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| bool | scalar 3 | 193.0 | 75.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,250.0 | 4,400.0 | 2.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,305.0 | 510.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,350.0 | 1,700.0 | 2.56× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 445.0 | 2.56× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 6,300.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 890.0 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 15,200.0 | 5,900.0 | 2.58× faster |
| bool | scalar 1,024 | 196.0 | 76.0 | 2.58× faster |
| arctan2 | 1,024 elements | 8,411.7 | 3,261.3 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| cos | 1,024 elements | 4,177.4 | 1,614.0 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,250.0 | 2,800.0 | 2.59× faster |
| unravel index | 3 elements | 509.0 | 196.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,160.0 | 445.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,250.0 | 2.61× faster |
| array equiv | 1,024 elements | 1,334.0 | 510.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| shape | 1,024 elements | 194.0 | 74.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 320.0 | 2.62× faster |
| Output reuse: sum | 512 × 3, float64 | 4,725.0 | 1,800.0 | 2.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 910.0 | 2.63× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 745.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| column stack | 3 elements | 1,260.0 | 478.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 192.5 | 73.0 | 2.64× faster |
| Arguments: unique equal nan | 512 elements | 7,450.0 | 2,825.0 | 2.64× faster |
| Output reuse: maximum | 8 × 3, float64 | 475.0 | 180.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 3,900.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 865.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| 3D vector negation | pre-existing rows | 254.0 | 95.7 | 2.65× faster |
| searchsorted | 1,024 elements | 10,929.0 | 4,117.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,826.5 | 687.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 720.0 | 2.67× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,760.0 | 1,410.0 | 2.67× faster |
| 2D vector negation | pre-existing rows | 249.7 | 93.6 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,490.0 | 930.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,940.0 | 6,690.0 | 2.68× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 175.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| sinh | 1,024 elements | 6,762.5 | 2,506.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 470.0 | 2.70× faster |
| round.decimals | 3 elements | 1,661.0 | 614.5 | 2.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,500.0 | 2.71× faster |
| sin out | 512 elements | 2,360.0 | 870.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,090.0 | 770.0 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,770.0 | 1,380.0 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,180.0 | 1,530.0 | 2.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,050.0 | 8,800.0 | 2.73× faster |
| sin | 1,024 elements | 3,909.4 | 1,428.5 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,500.0 | 2.74× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 2,030.0 | 2.74× faster |
| ones | 1,024 elements | 789.5 | 287.3 | 2.75× faster |
| Output reuse: log | 512 × 3, float64 | 5,580.0 | 2,030.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,850.0 | 1,400.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| diag | 32 elements | 979.5 | 356.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 4,200.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| divmod | 3 elements | 548.0 | 197.9 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,000.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,300.0 | 4,800.0 | 2.77× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 15,250.0 | 5,500.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 303.0 | 109.0 | 2.78× faster |
| concatenate | 1,024 elements | 1,083.5 | 389.5 | 2.78× faster |
| nonzero | 3 elements | 449.0 | 161.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,850.0 | 4,600.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,750.0 | 1,700.0 | 2.79× faster |
| Output reuse: less | 8 × 3, float64 | 475.0 | 170.0 | 2.79× faster |
| Output reuse: greater equal | 8 × 3, float64 | 475.0 | 170.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 399.8 | 142.6 | 2.80× faster |
| array equal | 1,024 elements | 1,155.0 | 410.5 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 790.0 | 280.0 | 2.82× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 280.0 | 2.82× faster |
| Array method: sum | 1,024 elements | 510.3 | 180.6 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,250.0 | 2.84× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 165.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,850.0 | 1,700.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,050.0 | 2.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 825.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,858.5 | 643.0 | 2.89× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 28,700.0 | 9,900.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,300.0 | 2.91× faster |
| count nonzero | 3 elements | 237.0 | 81.5 | 2.91× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,295.0 | 3,540.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,120.0 | 2.91× faster |
| reshape | 3 elements | 531.5 | 182.5 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| stack | 1,024 elements | 1,925.0 | 660.2 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,881.0 | 643.0 | 2.93× faster |
| diag | 3 elements | 759.5 | 259.5 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| full like | 1,024 elements | 875.0 | 298.5 | 2.93× faster |
| transpose | 1 × 3 | 327.5 | 111.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,950.0 | 4,400.0 | 2.94× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 720.0 | 2.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 280.0 | 2.96× faster |
| transpose | 16 × 64 | 334.0 | 112.0 | 2.98× faster |
| Output reuse: std | 512 × 3, float64 | 15,335.0 | 5,140.0 | 2.98× faster |
| all | 1,024 elements | 1,399.7 | 468.7 | 2.99× faster |
| positive | 1,024 elements | 609.6 | 203.6 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 1,050.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,250.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 280.0 | 3.00× faster |
| sort | 3 elements, non-monotonic | 566.0 | 188.5 | 3.00× faster |
| array equiv | 3 elements | 1,097.0 | 363.5 | 3.02× faster |
| intp | scalar 3 | 223.0 | 73.5 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| outer | 1,024 elements | 8,083.5 | 2,651.0 | 3.05× faster |
| Array protocol: iter | 3 int64 elements | 448.1 | 146.8 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,350.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,350.0 | 3.06× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 590.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,400.0 | 5,300.0 | 3.09× faster |
| intp | scalar 1,024 | 229.0 | 74.0 | 3.09× faster |
| isneginf | 1,024 elements | 1,150.0 | 371.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| int64 | scalar 1,024 | 231.0 | 74.5 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| random.randint | 1,024 elements | 9,168.0 | 2,956.0 | 3.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,955.0 | 630.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,350.0 | 1,400.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: index range | 8 × 3, float64 | 1,530.0 | 490.0 | 3.12× faster |
| vstack | 3 elements | 1,469.0 | 469.5 | 3.13× faster |
| Arguments: interp period | 512 elements | 10,130.0 | 3,230.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,450.0 | 1,100.0 | 3.14× faster |
| int64 | scalar 3 | 234.0 | 74.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| Output reuse: positive | 512 × 3, float64 | 880.0 | 280.0 | 3.14× faster |
| Arguments: std correction | 512 × 3, float64 | 15,585.0 | 4,950.0 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 5,100.0 | 3.16× faster |
| Array protocol: repr | 1,024 int64 elements | 18,270.0 | 5,786.3 | 3.16× faster |
| matmul | 3 elements | 448.9 | 142.1 | 3.16× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 345.0 | 3.16× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,685.0 | 4,960.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| Output reuse: clip | 8 × 3, float64 | 1,530.0 | 480.0 | 3.19× faster |
| eye | 2 × 2 | 778.0 | 244.0 | 3.19× faster |
| stack | 3 elements | 1,409.8 | 442.0 | 3.19× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 532.6 | 166.7 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| Array method: any | 3 elements | 882.5 | 275.5 | 3.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 680.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,550.0 | 4,850.0 | 3.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,150.0 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 700.0 | 3.21× faster |
| Output reuse: stack | 8 × 3, float64 | 1,800.0 | 560.0 | 3.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 516.8 | 160.5 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,040.0 | 630.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,250.0 | 5,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,105.0 | 340.0 | 3.25× faster |
| diff | 1,024 elements | 1,716.0 | 528.0 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,300.0 | 5,000.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 300.0 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,340.0 | 410.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 4,800.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| eye | 32 × 32 | 1,196.5 | 365.5 | 3.27× faster |
| trace | 32 × 32 | 895.5 | 273.5 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 900.0 | 3.28× faster |
| array equal | 3 elements | 902.0 | 275.0 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 539.2 | 164.1 | 3.29× faster |
| integer remainder | 1,024 elements, int64 | 1,634.4 | 496.7 | 3.29× faster |
| Output reuse: mean | 512 × 3, float64 | 5,925.0 | 1,800.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| log2 | 3 elements | 413.5 | 125.5 | 3.29× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 532.2 | 161.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| cumprod | 1,024 elements | 4,759.0 | 1,440.3 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,300.0 | 3.30× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,640.0 | 4,730.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| where | 3 elements | 512.2 | 154.7 | 3.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| linspace: dtype=float64 | 512 samples | 3,515.0 | 1,060.0 | 3.32× faster |
| ix  | 1,024 elements | 1,679.2 | 505.6 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,600.0 | 3.33× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 544.8 | 163.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| Array method: sum | 3 elements | 379.7 | 113.7 | 3.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,980.0 | 1,490.0 | 3.34× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.0 | 160.3 | 3.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,200.0 | 3,050.0 | 3.34× faster |
| 2D vector addition | indexed row, tuple as left operand | 541.2 | 161.4 | 3.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 560.0 | 3.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,125.0 | 2,120.0 | 3.36× faster |
| Arguments: full like shape | 8 × 3, float64 | 875.0 | 260.0 | 3.37× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 640.0 | 190.0 | 3.37× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 270.0 | 3.37× faster |
| integer operator.matmul | 3 elements, int64 | 448.5 | 132.9 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 560.0 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 640.0 | 3.38× faster |
| 3D vector addition | indexed row, tuple as left operand | 552.9 | 163.7 | 3.38× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,723.9 | 508.9 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 530.2 | 156.4 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 531.5 | 156.7 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| fliplr | 1,024 elements | 297.5 | 87.5 | 3.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,000.0 | 4,700.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,050.0 | 600.0 | 3.42× faster |
| fliplr | 3 elements | 295.0 | 86.0 | 3.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,030.0 | 300.0 | 3.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 265.0 | 3.43× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 557.5 | 162.3 | 3.43× faster |
| linspace: dtype=int64 | 512 samples | 4,200.0 | 1,220.0 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 533.5 | 154.6 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| ix  | 3 elements | 1,687.6 | 488.5 | 3.45× faster |
| broadcast arrays | 1,024 elements | 929.5 | 269.0 | 3.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,150.0 | 1,200.0 | 3.46× faster |
| Arguments: fromiter count | 512 Python integers | 7,340.0 | 2,120.0 | 3.46× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,130.0 | 610.0 | 3.49× faster |
| integer mod | 1,024 elements, int64 | 1,708.4 | 488.6 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| where | 1,024 elements | 1,120.0 | 319.2 | 3.51× faster |
| 3D vector addition | indexed row, tuple as right operand | 554.9 | 158.1 | 3.51× faster |
| 2D vector addition | existing row, tuple as left operand | 425.8 | 120.3 | 3.54× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 550.0 | 3.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,100.0 | 3.55× faster |
| trace | 1 × 3 | 805.5 | 227.0 | 3.55× faster |
| remainder | 1,024 elements | 5,139.3 | 1,448.2 | 3.55× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,990.0 | 2,250.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,240.0 | 630.0 | 3.56× faster |
| Array method: prod | 1,024 elements | 1,928.0 | 540.5 | 3.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,820.0 | 510.0 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 547.5 | 152.9 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 625.0 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 561.3 | 156.5 | 3.59× faster |
| flatnonzero | 3 elements | 794.5 | 221.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| fromiter | 1,024 elements | 14,358.0 | 3,997.0 | 3.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,550.0 | 2,100.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 4,700.0 | 3.61× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 205.0 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 570.8 | 157.8 | 3.62× faster |
| frombuffer.offset | 3 elements | 434.5 | 120.0 | 3.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,200.0 | 3.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,910.0 | 525.0 | 3.64× faster |
| frombuffer.offset | 1,024 elements | 437.0 | 120.0 | 3.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,500.0 | 3.67× faster |
| moveaxis | 16 × 64 | 2,031.5 | 554.0 | 3.67× faster |
| linspace: dtype=bool | 512 samples | 3,780.0 | 1,030.0 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,530.0 | 3.67× faster |
| log10 | 1,024 elements | 6,114.0 | 1,661.5 | 3.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 1,100.0 | 3.68× faster |
| Arguments: searchsorted right | 512 elements | 810.0 | 220.0 | 3.68× faster |
| argmax | 1,024 elements | 1,245.0 | 338.0 | 3.68× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 830.0 | 3.69× faster |
| nonzero | 1,024 elements | 2,597.0 | 704.0 | 3.69× faster |
| vecdot | 3 elements | 434.0 | 117.5 | 3.69× faster |
| identity | 32 × 32 | 1,542.5 | 417.0 | 3.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| ones like | 1,024 elements | 1,037.0 | 280.0 | 3.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,285.0 | 1,420.0 | 3.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,305.0 | 1,420.0 | 3.74× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,200.0 | 3.75× faster |
| integer true divide | 3 elements, int64 | 519.8 | 137.9 | 3.77× faster |
| 2D vector subtraction | existing row, tuple as left operand | 441.4 | 117.1 | 3.77× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| frombuffer.writable | 1,024 elements | 414.0 | 109.5 | 3.78× faster |
| hstack | 1,024 elements | 1,397.9 | 369.7 | 3.78× faster |
| broadcast shapes | 1,024 elements | 929.0 | 245.5 | 3.78× faster |
| 2D vector addition | existing row, tuple as right operand | 449.2 | 118.5 | 3.79× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,045.0 | 1,330.0 | 3.79× faster |
| meshgrid | two 32-element vectors | 8,257.0 | 2,175.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,150.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 456.3 | 118.9 | 3.84× faster |
| squared distance | 1,024 elements | 1,330.0 | 346.5 | 3.84× faster |
| Output reuse: argmin | 8 × 3, float64 | 845.0 | 220.0 | 3.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 461.9 | 120.2 | 3.84× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 450.9 | 117.2 | 3.85× faster |
| Array method: all | 3 elements | 624.2 | 162.2 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 436.8 | 113.5 | 3.85× faster |
| radians | 1,024 elements | 1,252.1 | 325.2 | 3.85× faster |
| moveaxis | 1 × 3 | 2,147.5 | 557.0 | 3.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| deg2rad | 1,024 elements | 1,182.8 | 306.4 | 3.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,860.0 | 480.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 800.0 | 3.88× faster |
| rollaxis | 16 × 64 | 506.0 | 130.5 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 452.7 | 116.5 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,455.0 | 2,430.0 | 3.89× faster |
| integer operator.true divide | 3 elements, int64 | 561.5 | 144.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| matmul | 1,024 elements | 918.6 | 234.9 | 3.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 459.3 | 117.2 | 3.92× faster |
| ravel multi index | 3 elements | 625.0 | 159.0 | 3.93× faster |
| 3D vector addition | existing row, tuple as right operand | 489.6 | 124.5 | 3.93× faster |
| flatnonzero | 1,024 elements | 2,965.5 | 754.0 | 3.93× faster |
| diff | 3 elements | 1,458.0 | 369.0 | 3.95× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,345.0 | 340.0 | 3.96× faster |
| broadcast arrays | 3 elements | 958.5 | 241.5 | 3.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 461.6 | 116.1 | 3.98× faster |
| isposinf | 1,024 elements | 1,471.5 | 370.0 | 3.98× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,595.0 | 400.0 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,000.0 | 1,000.0 | 4.00× faster |
| broadcast shapes | 3 elements | 904.5 | 226.0 | 4.00× faster |
| integer divide | 3 elements, int64 | 559.7 | 139.8 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.8 | 118.5 | 4.01× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,445.0 | 360.0 | 4.01× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,450.0 | 610.0 | 4.02× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,110.0 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 476.9 | 118.1 | 4.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,850.0 | 1,200.0 | 4.04× faster |
| Output reuse: var | 512 × 3, float64 | 14,905.0 | 3,685.0 | 4.04× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,785.0 | 440.0 | 4.06× faster |
| Array method: any | 1,024 elements | 1,037.5 | 255.5 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,500.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,150.0 | 4.09× faster |
| 3D vector addition | existing row, tuple as left operand | 492.6 | 120.3 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 350.0 | 4.11× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| take | 3 elements | 679.5 | 164.0 | 4.14× faster |
| zeros like: dtype=bool | 8 elements | 850.0 | 205.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,350.0 | 4.15× faster |
| mod | 1,024 elements | 6,006.1 | 1,447.1 | 4.15× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 486.6 | 116.9 | 4.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,150.0 | 4.17× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 480.4 | 114.9 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,600.0 | 2,520.0 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,910.0 | 7,325.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,835.0 | 670.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,444.5 | 5,298.0 | 4.24× faster |
| Arguments: var correction | 512 × 3, float64 | 15,030.0 | 3,545.0 | 4.24× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,610.0 | 1,085.0 | 4.25× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,375.0 | 1,730.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 1,010.0 | 4.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,050.0 | 3,515.0 | 4.28× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,145.0 | 7,000.0 | 4.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 560.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| rollaxis | 1 × 3 | 531.0 | 122.5 | 4.33× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,040.0 | 470.0 | 4.34× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,915.0 | 440.0 | 4.35× faster |
| full like | 3 elements | 631.0 | 144.5 | 4.37× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,935.0 | 1,130.0 | 4.37× faster |
| unique: return index | 512 elements | 8,610.0 | 1,970.0 | 4.37× faster |
| Array protocol: iter | 1,024 int64 elements | 22,797.0 | 5,213.0 | 4.37× faster |
| linspace: endpoint=False | 512 samples | 2,855.0 | 650.0 | 4.39× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,195.0 | 950.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,085.0 | 6,320.0 | 4.44× faster |
| identity | 2 × 2 | 1,265.0 | 284.5 | 4.45× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,030.0 | 3,380.0 | 4.45× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 200.0 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,100.0 | 4.45× faster |
| zeros like: dtype=int | 8 elements | 850.0 | 190.0 | 4.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,200.0 | 1,600.0 | 4.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,575.0 | 350.0 | 4.50× faster |
| around | 1,024 elements | 950.5 | 210.5 | 4.52× faster |
| clip | 1,024 elements | 1,764.9 | 390.5 | 4.52× faster |
| operator.matmul | 3 elements | 457.0 | 101.0 | 4.52× faster |
| zeros like: dtype=float | 8 elements | 860.0 | 190.0 | 4.53× faster |
| rad2deg | 1,024 elements | 1,193.1 | 262.8 | 4.54× faster |
| ptp | 1,024 elements | 1,671.0 | 368.0 | 4.54× faster |
| round | 1,024 elements | 860.4 | 189.4 | 4.54× faster |
| expand dims | 3 elements | 1,261.0 | 277.0 | 4.55× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,790.0 | 390.0 | 4.59× faster |
| cumsum | 1,024 elements | 4,873.0 | 1,061.5 | 4.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,005.0 | 1,090.0 | 4.59× faster |
| broadcast to | 3 elements | 1,623.5 | 353.0 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| zeros like: dtype=float | 512 elements | 1,015.0 | 220.0 | 4.61× faster |
| degrees | 1,024 elements | 1,180.0 | 254.7 | 4.63× faster |
| 2D vector cross product | pre-existing rows | 359.4 | 77.4 | 4.64× faster |
| repeat | 3 elements | 646.0 | 138.5 | 4.66× faster |
| vecdot | 1,024 elements | 896.0 | 192.0 | 4.67× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,175.0 | 4.68× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,750.0 | 2,500.0 | 4.70× faster |
| argwhere | 1,024 elements | 3,487.2 | 739.8 | 4.71× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,495.0 | 6,045.0 | 4.71× faster |
| 2D vector dot product | pre-existing rows | 361.1 | 76.6 | 4.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,800.0 | 2,500.0 | 4.72× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| 3D vector dot product | pre-existing rows | 366.6 | 77.4 | 4.74× faster |
| distance | 1,024 elements | 1,804.9 | 380.8 | 4.74× faster |
| operator.matmul | 1,024 elements | 913.0 | 192.5 | 4.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| dot | 3 elements | 352.6 | 73.9 | 4.77× faster |
| split | 1,024 elements | 4,957.0 | 1,034.5 | 4.79× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,445.0 | 510.0 | 4.79× faster |
| prod | 1,024 elements | 2,289.0 | 477.0 | 4.80× faster |
| Output reuse: stack | 512 × 3, float64 | 5,020.0 | 1,040.0 | 4.83× faster |
| array split | 1,024 elements | 4,694.5 | 968.0 | 4.85× faster |
| full | 3 elements | 499.5 | 102.5 | 4.87× faster |
| zeros like: dtype=int | 512 elements | 1,025.0 | 210.0 | 4.88× faster |
| expand dims | 1,024 elements | 1,350.0 | 276.0 | 4.89× faster |
| interp | 1,024 elements | 3,374.5 | 689.5 | 4.89× faster |
| meshgrid | two 3-element vectors | 7,614.0 | 1,554.5 | 4.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 360.0 | 4.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 700.0 | 4.93× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,380.0 | 280.0 | 4.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 470.0 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,380.0 | 480.0 | 4.96× faster |
| array | 1,024 elements | 19,355.0 | 3,874.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 220.0 | 5.00× faster |
| interp | 3 elements | 570.0 | 114.0 | 5.00× faster |
| inner | 1,024 elements | 889.0 | 177.0 | 5.02× faster |
| inner | 3 elements | 456.0 | 90.5 | 5.04× faster |
| dot | 1,024 elements | 804.2 | 159.2 | 5.05× faster |
| array split | 3 elements | 4,122.5 | 814.0 | 5.06× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,825.0 | 360.0 | 5.07× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,175.0 | 625.0 | 5.08× faster |
| Output reuse: take | 512 × 3, float64 | 2,145.0 | 420.0 | 5.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,620.0 | 510.0 | 5.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,010.0 | 390.0 | 5.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| split | 3 elements | 4,404.0 | 853.0 | 5.16× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,920.0 | 1,340.0 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,200.0 | 5.17× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,875.0 | 360.0 | 5.21× faster |
| broadcast to | 1,024 elements | 1,786.5 | 342.5 | 5.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,475.0 | 1,805.0 | 5.25× faster |
| std | 1,024 elements | 6,254.5 | 1,191.0 | 5.25× faster |
| amin | 1,024 elements | 1,129.1 | 213.4 | 5.29× faster |
| squared length | 1,024 elements | 867.6 | 163.5 | 5.31× faster |
| determinant | 32 × 32 | 6,646.7 | 1,252.2 | 5.31× faster |
| linalg.det | 32 × 32 | 6,297.5 | 1,182.2 | 5.33× faster |
| amax | 1,024 elements | 1,156.3 | 216.4 | 5.34× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 185.0 | 5.35× faster |
| bincount | 1,024 elements | 1,540.5 | 287.5 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,890.0 | 535.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,655.0 | 1,410.0 | 5.43× faster |
| Array method: mean | 1,024 elements | 1,747.5 | 321.0 | 5.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,065.0 | 930.0 | 5.45× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,040.0 | 190.0 | 5.47× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 190.0 | 5.53× faster |
| Output reuse: sum | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| 3D vector squared length | pre-existing rows | 411.6 | 73.4 | 5.61× faster |
| Output reuse: prod | 8 × 3, float64 | 1,320.0 | 235.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 290.0 | 5.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 550.0 | 5.73× faster |
| 2D vector squared length | pre-existing rows | 407.4 | 70.8 | 5.75× faster |
| argmin | 1,024 elements | 1,216.0 | 210.5 | 5.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 490.0 | 5.80× faster |
| squared length | 3 elements | 428.6 | 73.6 | 5.82× faster |
| Arguments: unique options | 512 elements | 17,485.0 | 3,000.0 | 5.83× faster |
| Output reuse: amin | 512 × 3, float64 | 8,695.0 | 1,490.0 | 5.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,755.0 | 3,040.0 | 5.84× faster |
| ones | 3 elements | 565.5 | 96.0 | 5.89× faster |
| Array protocol: contains | 1,024 int64 elements | 1,282.0 | 217.6 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,125.0 | 190.0 | 5.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,135.0 | 1,880.0 | 5.92× faster |
| interp.unordered | 3 elements | 683.5 | 115.0 | 5.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,605.0 | 1,780.0 | 5.96× faster |
| ravel multi index | 1,024 elements | 3,761.0 | 631.0 | 5.96× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.0 | 470.0 | 6.02× faster |
| isclose | 1,024 elements | 11,046.0 | 1,829.5 | 6.04× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,060.0 | 340.0 | 6.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 150.0 | 6.07× faster |
| hstack | 3 elements | 1,018.4 | 167.5 | 6.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| diagflat | 32 elements | 2,726.0 | 448.0 | 6.08× faster |
| zeros like | 1,024 elements | 985.4 | 161.5 | 6.10× faster |
| Output reuse: amin | 8 × 3, float64 | 1,470.0 | 240.0 | 6.13× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 440.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,800.0 | 290.0 | 6.21× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,100.0 | 2,270.0 | 6.21× faster |
| Output reuse: all | 8 × 3, float64 | 1,370.0 | 220.0 | 6.23× faster |
| unique: return index | 8 elements | 2,815.0 | 450.0 | 6.26× faster |
| Output reuse: take | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 520.0 | 6.35× faster |
| Array method: mean | 3 elements | 1,633.0 | 256.0 | 6.38× faster |
| random.uniform | 3 elements | 1,232.0 | 193.0 | 6.38× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,070.0 | 480.0 | 6.40× faster |
| around | 3 elements | 772.0 | 120.0 | 6.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 210.0 | 6.48× faster |
| Output reuse: any | 8 × 3, float64 | 1,430.0 | 220.0 | 6.50× faster |
| linspace: dtype=float64 | 8 samples | 3,005.0 | 460.0 | 6.53× faster |
| sum | 1,024 elements | 1,207.2 | 184.7 | 6.54× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,860.0 | 4,230.0 | 6.59× faster |
| linspace | 1,024 elements | 3,158.3 | 479.2 | 6.59× faster |
| argmin | 3 elements | 832.0 | 126.0 | 6.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,100.0 | 6.64× faster |
| allclose | 1,024 elements | 13,035.5 | 1,963.0 | 6.64× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,900.0 | 4,250.0 | 6.80× faster |
| Arguments: interp period | 8 elements | 5,735.0 | 840.0 | 6.83× faster |
| round | 3 elements | 694.7 | 100.6 | 6.91× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 380.0 | 6.97× faster |
| tile | 1,024 elements | 2,264.0 | 324.5 | 6.98× faster |
| ones like | 3 elements | 789.5 | 113.0 | 6.99× faster |
| linspace: dtype=bool | 8 samples | 3,295.0 | 470.0 | 7.01× faster |
| isneginf | 3 elements | 873.5 | 123.5 | 7.07× faster |
| nansum | 1,024 elements, finite/NaN | 4,747.5 | 668.5 | 7.10× faster |
| argsort | 3 elements, non-monotonic | 893.0 | 125.0 | 7.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 190.0 | 7.16× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,990.0 | 1,810.0 | 7.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 340.0 | 7.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,750.0 | 1,900.0 | 7.24× faster |
| argmax | 3 elements | 929.5 | 128.0 | 7.26× faster |
| zeros like | 3 elements | 721.7 | 99.3 | 7.27× faster |
| outer | 3 elements | 1,206.5 | 163.5 | 7.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,550.0 | 1,700.0 | 7.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,035.0 | 3,650.0 | 7.41× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,340.0 | 3,660.0 | 7.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,875.0 | 250.0 | 7.50× faster |
| diagflat | 3 elements | 2,317.5 | 308.0 | 7.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 150.0 | 7.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,550.0 | 1,000.0 | 7.55× faster |
| ptp | 3 elements | 1,479.5 | 195.5 | 7.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,460.0 | 190.0 | 7.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,020.0 | 3,620.0 | 7.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,060.0 | 3,490.0 | 7.75× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,645.0 | 470.0 | 7.76× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,870.0 | 240.0 | 7.79× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,225.0 | 3,470.0 | 7.85× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,420.0 | 180.0 | 7.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,520.0 | 3,460.0 | 7.95× faster |
| any | 3 elements | 1,311.5 | 164.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| cumprod | 3 elements | 1,007.6 | 124.9 | 8.07× faster |
| prod | 3 elements | 1,029.5 | 127.0 | 8.11× faster |
| any | 1,024 elements | 1,436.5 | 177.0 | 8.12× faster |
| searchsorted | 3 elements | 791.5 | 97.5 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| 2D vector squared distance | pre-existing rows | 634.1 | 77.2 | 8.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,910.0 | 230.0 | 8.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,550.0 | 900.0 | 8.39× faster |
| 3D vector squared distance | pre-existing rows | 642.6 | 76.6 | 8.39× faster |
| squared distance | 3 elements | 651.1 | 77.5 | 8.40× faster |
| cumsum | 3 elements | 1,165.0 | 137.0 | 8.50× faster |
| sum | 3 elements | 1,019.5 | 119.4 | 8.54× faster |
| mean | 1,024 elements | 1,923.5 | 224.5 | 8.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 850.0 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| interp.unordered | 1,024 elements | 45,909.0 | 5,317.0 | 8.63× faster |
| isposinf | 3 elements | 1,079.0 | 124.0 | 8.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| amax | 3 elements | 999.7 | 113.7 | 8.79× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 550.0 | 8.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,800.0 | 200.0 | 9.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,990.0 | 220.0 | 9.05× faster |
| clip | 3 elements | 1,333.7 | 147.1 | 9.07× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,450.0 | 270.0 | 9.07× faster |
| amin | 3 elements | 1,030.3 | 112.9 | 9.13× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,465.0 | 270.0 | 9.13× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,735.0 | 190.0 | 9.13× faster |
| cross | 1,024 × 3 | 17,347.0 | 1,898.6 | 9.14× faster |
| indices | 2 × 2 | 1,858.5 | 201.0 | 9.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,450.0 | 800.0 | 9.31× faster |
| 3D vector length (norm) | pre-existing rows | 785.6 | 83.8 | 9.37× faster |
| 2D vector length (norm) | pre-existing rows | 779.2 | 82.3 | 9.47× faster |
| linalg.norm | 3 elements | 750.3 | 79.0 | 9.50× faster |
| fabs | 1,024 elements | 2,252.0 | 236.5 | 9.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| interp.periodic | 3 elements | 5,927.0 | 616.0 | 9.62× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,750.0 | 700.0 | 9.64× faster |
| Output reuse: mean | 8 × 3, float64 | 2,470.0 | 255.0 | 9.69× faster |
| 2D vector distance | pre-existing rows | 1,086.3 | 109.5 | 9.92× faster |
| 3D vector distance | pre-existing rows | 1,101.3 | 108.7 | 10.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,930.0 | 880.0 | 10.15× faster |
| roll | 1,024 elements | 5,330.5 | 523.5 | 10.18× faster |
| distance | 3 elements | 1,114.3 | 108.7 | 10.25× faster |
| all | 3 elements | 1,162.1 | 112.6 | 10.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,500.0 | 700.0 | 10.71× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,928.0 | 1,763.0 | 10.74× faster |
| random.randint | 3 elements | 3,324.0 | 305.0 | 10.90× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,882.0 | 1,805.0 | 11.01× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,120.0 | 190.0 | 11.16× faster |
| determinant | 3 × 3 | 1,528.2 | 136.1 | 11.23× faster |
| nansum | 3 elements, finite/NaN | 2,437.0 | 216.5 | 11.26× faster |
| linalg.det | 3 × 3 | 1,514.2 | 132.5 | 11.43× faster |
| mean | 3 elements | 1,817.0 | 158.0 | 11.50× faster |
| Output reuse: all | 512 × 3, float64 | 5,890.0 | 510.0 | 11.55× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 280.0 | 11.57× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,910.0 | 240.0 | 12.12× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,300.0 | 600.0 | 12.17× faster |
| linspace | 3 elements | 2,572.4 | 208.1 | 12.36× faster |
| normalize | 3 elements | 1,152.9 | 92.7 | 12.44× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,359.9 | 2,280.0 | 12.44× faster |
| Output reuse: std | 8 × 3, float64 | 5,850.0 | 460.0 | 12.72× faster |
| unique: return counts | 8 elements | 5,090.0 | 400.0 | 12.72× faster |
| 3D vector normalization | pre-existing rows | 1,262.3 | 98.1 | 12.87× faster |
| Output reuse: var | 8 × 3, float64 | 5,580.0 | 430.0 | 12.98× faster |
| Arguments: unique equal nan | 8 elements | 5,325.0 | 400.0 | 13.31× faster |
| 2D vector normalization | pre-existing rows | 1,297.3 | 97.2 | 13.35× faster |
| argwhere | 3 elements | 1,571.2 | 117.3 | 13.39× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,910.0 | 2,130.0 | 13.57× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,320.0 | 610.0 | 13.64× faster |
| Arguments: unique options | 8 elements | 8,665.0 | 620.0 | 13.98× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,375.0 | 2,160.0 | 14.06× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,730.0 | 620.0 | 14.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,595.0 | 1,950.0 | 14.15× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.0 | 400.0 | 14.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,430.0 | 380.0 | 14.29× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,460.0 | 2,040.0 | 14.44× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,080.0 | 2,140.0 | 14.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,675.0 | 1,945.0 | 14.74× faster |
| tile | 3 elements | 2,048.0 | 134.0 | 15.28× faster |
| nanmax | 3 elements, finite/NaN | 1,764.0 | 114.0 | 15.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,230.0 | 1,920.0 | 15.74× faster |
| Array protocol: contains | 3 int64 elements | 1,085.7 | 68.3 | 15.90× faster |
| Arguments: var correction | 8 × 3, float64 | 5,650.0 | 355.0 | 15.92× faster |
| nanmin | 3 elements, finite/NaN | 1,802.0 | 113.0 | 15.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,920.0 | 370.0 | 16.00× faster |
| Arguments: std correction | 8 × 3, float64 | 5,940.0 | 370.0 | 16.05× faster |
| roll | 3 elements | 4,906.5 | 300.5 | 16.33× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,640.0 | 340.0 | 16.59× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,430.0 | 1,530.0 | 17.93× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,590.0 | 1,530.0 | 18.03× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,519.9 | 1,480.0 | 18.59× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,015.0 | 1,500.0 | 18.68× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,230.0 | 860.0 | 18.87× faster |
| unique | 3 elements | 6,300.0 | 235.4 | 26.76× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,640.0 | 710.0 | 29.07× faster |
| std | 3 elements | 6,373.5 | 219.0 | 29.10× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,210.0 | 730.0 | 30.42× faster |
| unique: axis=0, return index | 8 × 2 | 16,005.0 | 520.0 | 30.78× faster |
| unique: axis=0, return counts | 512 × 2 | 135,575.0 | 4,300.0 | 31.53× faster |
| unique: axis=0, return counts | 8 × 2 | 19,015.0 | 575.0 | 33.07× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,420.0 | 4,600.0 | 34.00× faster |
| unique: axis=0, return index | 512 × 2 | 147,505.0 | 4,080.0 | 36.15× faster |
| isclose | 3 elements | 9,536.0 | 262.5 | 36.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,530.0 | 5,300.0 | 38.21× faster |
| allclose | 3 elements | 10,296.0 | 149.5 | 68.87× faster |
| 3D vector cross product | pre-existing rows | 11,545.5 | 101.0 | 114.31× faster |
| cross | 3 elements | 11,899.0 | 101.5 | 117.23× faster |
| Array protocol: repr | 3 int64 elements | 13,396.5 | 112.0 | 119.61× faster |
| coplanar | 4 points | 14,349.0 | 53.5 | 268.21× faster |
| coplanar | 1,024 points | 719,361.5 | 1,032.0 | 697.06× faster |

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
