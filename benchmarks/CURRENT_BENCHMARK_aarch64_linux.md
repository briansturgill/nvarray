# nvarray full benchmark (aarch64, linux)

**2026-12-16 02:56 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.43× faster** · Average nvarray vs NumPy: **4.00× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.5 | 73.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 69.0 | 71.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 70.0 | 72.5 | 1.04× slower |
| Array method: tolist **NumPy wins** | 3 elements | 129.3 | 132.4 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 70.0 | 71.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.7 | 53.8 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 53.8 | 53.8 | same speed |
| Array method: tolist | 1,024 elements | 15,924.0 | 15,069.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: reshape | 1,024 elements | 165.4 | 153.3 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 220.9 | 200.8 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,542.0 | 67,604.5 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 210.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.2 | 86.8 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,261.5 | 82,885.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,263.0 | 63,447.5 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 267.2 | 237.8 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,395.8 | 1,241.9 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,351.0 | 51,010.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,225.1 | 1,080.2 | 1.13× faster |
| Array method: transpose | 1,024 elements | 201.5 | 174.0 | 1.16× faster |
| Array method: transpose | 3 elements | 206.5 | 174.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.0 | 122.5 | 1.19× faster |
| zeros | 1,024 elements | 211.3 | 174.7 | 1.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,285.0 | 10,935.0 | 1.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,075.0 | 10,720.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 111.6 | 90.7 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 340.0 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 630.0 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,800.0 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,055.0 | 10,440.0 | 1.25× faster |
| Array method: reshape | 3 elements | 165.8 | 130.2 | 1.27× faster |
| Array method: ravel | 3 elements | 111.6 | 87.1 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| minimum | 1,024 elements | 453.7 | 341.3 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 450.0 | 1.33× faster |
| empty | 1,024 elements | 150.9 | 112.9 | 1.34× faster |
| nvarray | 3 elements | 130.2 | 97.3 | 1.34× faster |
| maximum | 1,024 elements | 434.4 | 324.3 | 1.34× faster |
| arange | 1,024 elements | 651.9 | 484.8 | 1.34× faster |
| unique | 1,024 elements | 8,186.8 | 6,080.8 | 1.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 7,400.0 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 510.0 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,385.6 | 1,021.9 | 1.36× faster |
| true divide | 1,024 elements | 460.1 | 338.1 | 1.36× faster |
| zeros | 3 elements | 129.1 | 94.7 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 945.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| divide | 1,024 elements | 467.1 | 339.5 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,300.0 | 1.39× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 580.0 | 1.40× faster |
| random.seed | seed value | 1,329.5 | 951.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| count nonzero | 1,024 elements | 508.0 | 361.5 | 1.41× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 320.0 | 1.41× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 320.0 | 1.41× faster |
| where(condition): 1d | 8 elements | 310.0 | 220.0 | 1.41× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,170.0 | 830.0 | 1.41× faster |
| logical xor | 1,024 elements | 888.9 | 629.8 | 1.41× faster |
| sqrt | 1,024 elements | 578.6 | 409.9 | 1.41× faster |
| nvarray | 1,024 elements | 206.4 | 146.1 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,445.0 | 5,240.0 | 1.42× faster |
| empty | 3 elements | 124.9 | 87.9 | 1.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 6,600.0 | 1.43× faster |
| pow | 3 elements | 256.8 | 179.3 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,236.5 | 863.1 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| flip | 1,024 elements | 344.5 | 237.5 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 670.0 | 460.0 | 1.46× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,400.0 | 1.46× faster |
| multiply | 1,024 elements | 435.4 | 295.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 610.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| flip | 3 elements | 350.0 | 237.0 | 1.48× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 270.0 | 1.48× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 6,600.0 | 1.48× faster |
| integer less equal | 1,024 elements, int64 | 402.3 | 270.1 | 1.49× faster |
| integer divmod | 1,024 elements, int64 | 1,902.5 | 1,273.6 | 1.49× faster |
| array | 3 elements | 215.6 | 144.1 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 2,100.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 260.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 465.0 | 310.0 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| squeeze | 1 × 3 | 228.0 | 152.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,330.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 2,027.7 | 1,345.1 | 1.51× faster |
| add | 1,024 elements | 451.8 | 299.6 | 1.51× faster |
| deg2rad | 3 elements | 215.2 | 142.6 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,020.6 | 2,000.9 | 1.51× faster |
| Output reuse: subtract | 512 × 3, float64 | 635.0 | 420.0 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 425.0 | 280.0 | 1.52× faster |
| Array method: copy | 1,024 elements | 305.3 | 201.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,300.0 | 1.52× faster |
| isnan | 1,024 elements | 385.5 | 253.0 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| equal | 1,024 elements | 419.6 | 275.1 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.0 | 4,670.0 | 1.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 795.0 | 520.0 | 1.53× faster |
| float64 | scalar 3 | 122.5 | 80.0 | 1.53× faster |
| mod | 3 elements | 252.4 | 164.6 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| atleast 1d | 3 elements | 217.5 | 141.5 | 1.54× faster |
| operator.floordiv | 1,024 elements | 1,270.3 | 824.0 | 1.54× faster |
| isinf | 1,024 elements | 389.5 | 252.5 | 1.54× faster |
| float64 | scalar 1,024 | 123.5 | 80.0 | 1.54× faster |
| less equal | 1,024 elements | 401.3 | 259.7 | 1.55× faster |
| power | 3 elements | 262.1 | 169.6 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 3,755.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 2,100.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 415.1 | 268.1 | 1.55× faster |
| Array method: copy | 3 elements | 166.6 | 107.6 | 1.55× faster |
| random.rand | 1,024 elements | 3,860.5 | 2,493.0 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 3,750.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 403.9 | 259.4 | 1.56× faster |
| remainder | 3 elements | 256.7 | 164.7 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 463.3 | 297.2 | 1.56× faster |
| less | 1,024 elements | 402.6 | 258.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,600.0 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,830.0 | 2,450.0 | 1.56× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| subtract | 3 elements | 242.8 | 154.8 | 1.57× faster |
| radians | 3 elements | 215.2 | 137.1 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| integer operator.greater | 1,024 elements, int64 | 440.7 | 279.6 | 1.58× faster |
| var | 3 elements | 4,764.5 | 3,019.5 | 1.58× faster |
| Array method: astype | 1,024 elements | 458.7 | 290.7 | 1.58× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,320.0 | 1,470.0 | 1.58× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 830.0 | 1.58× faster |
| iterable | 1,024 elements | 110.5 | 70.0 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 7,600.0 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,950.0 | 1.58× faster |
| greater | 1,024 elements | 419.8 | 265.5 | 1.58× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,400.0 | 9,735.0 | 1.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Array method: flatten | 3 elements | 173.9 | 109.7 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 415.7 | 261.5 | 1.59× faster |
| iterable | 3 elements | 110.0 | 69.0 | 1.59× faster |
| rad2deg | 3 elements | 218.1 | 136.8 | 1.59× faster |
| atleast 1d | 1,024 elements | 226.5 | 142.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 335.0 | 210.0 | 1.60× faster |
| var | 1,024 elements | 5,529.5 | 3,466.0 | 1.60× faster |
| power | 1,024 elements | 6,799.3 | 4,259.7 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,650.0 | 9,800.0 | 1.60× faster |
| add | 3 elements | 245.3 | 153.4 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,000.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Array method: flatten | 1,024 elements | 324.5 | 202.6 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 417.0 | 260.1 | 1.60× faster |
| Array method: all | 1,024 elements | 778.7 | 485.5 | 1.60× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 421.2 | 262.4 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| mod | 1,024 elements | 4,862.7 | 3,018.9 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| pow | 1,024 elements | 7,167.5 | 4,448.4 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,552.7 | 1,583.8 | 1.61× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 310.0 | 1.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 650.0 | 1.62× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,070.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| multiply | 3 elements | 244.4 | 150.7 | 1.62× faster |
| arctan | 1,024 elements | 3,380.0 | 2,084.0 | 1.62× faster |
| left shift | 1,024 elements | 510.9 | 314.7 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 400.0 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 650.0 | 400.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 830.0 | 510.0 | 1.63× faster |
| integer operator.less | 1,024 elements, int64 | 423.6 | 259.9 | 1.63× faster |
| Output reuse: round | 512 × 3, float64 | 995.0 | 610.0 | 1.63× faster |
| remainder | 1,024 elements | 5,107.8 | 3,125.6 | 1.63× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 835.0 | 510.0 | 1.64× faster |
| fmax | 1,024 elements | 446.0 | 272.0 | 1.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,650.0 | 1,000.0 | 1.65× faster |
| integer multiply | 1,024 elements, int64 | 643.7 | 390.0 | 1.65× faster |
| greater equal | 1,024 elements | 431.5 | 261.3 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,600.0 | 1.66× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,236.6 | 2,554.4 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 499.3 | 300.9 | 1.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 482.5 | 290.5 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| Arguments: bincount weights | 512 elements | 980.0 | 590.0 | 1.66× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,940.0 | 4,170.0 | 1.66× faster |
| bitwise xor | 1,024 elements | 499.0 | 299.7 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 438.9 | 263.1 | 1.67× faster |
| operator.xor | 1,024 elements | 480.8 | 288.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 435.2 | 260.3 | 1.67× faster |
| degrees | 3 elements | 226.9 | 135.7 | 1.67× faster |
| indices | 32 × 32 | 2,423.5 | 1,447.0 | 1.67× faster |
| floor divide | 1,024 elements | 5,095.8 | 3,041.0 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 560.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,150.0 | 1.68× faster |
| sqrt out | 512 elements | 505.0 | 300.0 | 1.68× faster |
| arcsin | 1,024 elements | 4,073.0 | 2,414.5 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,500.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,650.0 | 5,700.0 | 1.69× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 439.7 | 258.9 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| bincount | 3 elements | 241.5 | 142.0 | 1.70× faster |
| not equal | 1,024 elements | 437.3 | 257.1 | 1.70× faster |
| fmin | 1,024 elements | 451.0 | 265.0 | 1.70× faster |
| round.decimals | 1,024 elements | 2,340.0 | 1,373.5 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 669.7 | 392.8 | 1.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,800.0 | 1.71× faster |
| around.decimals | 1,024 elements | 2,253.0 | 1,319.5 | 1.71× faster |
| 3D vector addition | pre-existing rows | 264.6 | 154.9 | 1.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 7,200.0 | 1.71× faster |
| bitwise and | 1,024 elements | 494.5 | 289.3 | 1.71× faster |
| operator.left shift | 1,024 elements | 522.5 | 305.1 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,450.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| floor divide | 3 elements | 251.8 | 146.8 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,130.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 330.0 | 1.73× faster |
| right shift | 1,024 elements | 551.1 | 319.0 | 1.73× faster |
| bitwise or | 1,024 elements | 502.5 | 290.5 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 5,200.0 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 504.4 | 291.3 | 1.73× faster |
| take | 1,024 elements | 1,367.5 | 789.5 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 485.0 | 280.0 | 1.73× faster |
| integer minimum | 1,024 elements, int64 | 442.1 | 255.1 | 1.73× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.0 | 126.7 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 230.0 | 1.74× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,205.0 | 3,560.0 | 1.74× faster |
| 2D vector subtraction | pre-existing rows | 266.8 | 152.7 | 1.75× faster |
| logical and | 1,024 elements | 747.8 | 427.7 | 1.75× faster |
| 2D vector addition | pre-existing rows | 263.2 | 150.5 | 1.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.0 | 5,990.0 | 1.76× faster |
| signbit | 1,024 elements | 347.0 | 197.5 | 1.76× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.5 | 150.5 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.3 | 151.5 | 1.76× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 545.0 | 310.0 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 290.0 | 1.76× faster |
| operator.right shift | 1,024 elements | 558.7 | 317.2 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.7 | 262.3 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| isfinite | 1,024 elements | 384.0 | 217.5 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| integer multiply | 3 elements, int64 | 239.8 | 135.4 | 1.77× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| arcsinh | 1,024 elements | 7,165.5 | 4,027.5 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 194.0 | 109.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| trunc | 3 elements | 240.0 | 134.5 | 1.78× faster |
| vecdot | 1,024 elements | 849.0 | 475.5 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| subtract | 1,024 elements | 445.7 | 249.5 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| fabs | 3 elements | 249.5 | 139.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| unique: return counts | 512 elements | 7,230.0 | 4,040.0 | 1.79× faster |
| frombuffer.writable | 3 elements | 194.0 | 108.0 | 1.80× faster |
| copysign | 3 elements | 260.5 | 145.0 | 1.80× faster |
| fmin.different | 1,024 elements | 419.5 | 233.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,650.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| logical not | 1,024 elements | 674.0 | 370.5 | 1.82× faster |
| logical or | 1,024 elements | 766.2 | 421.0 | 1.82× faster |
| Array method: max | 1,024 elements | 441.0 | 242.2 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 6,200.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,200.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| arctan2 | 3 elements | 259.2 | 141.5 | 1.83× faster |
| 3D vector subtraction | pre-existing rows | 278.2 | 151.8 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| square | 1,024 elements | 421.0 | 229.5 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 6,100.0 | 1.84× faster |
| fmax | 3 elements | 269.5 | 146.5 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 451.9 | 245.6 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: invert | 8 × 3, int64 | 295.0 | 160.0 | 1.84× faster |
| trunc | 1,024 elements | 392.5 | 212.5 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 5,900.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| logical xor | 3 elements | 243.5 | 131.8 | 1.85× faster |
| ndim | 1,024 elements | 159.0 | 86.0 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,490.0 | 1.85× faster |
| Output reuse: sign | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| ndim | 3 elements | 159.5 | 86.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| square | 3 elements | 249.0 | 134.0 | 1.86× faster |
| integer divide | 1,024 elements, int64 | 1,185.5 | 637.7 | 1.86× faster |
| arange | 3 elements | 267.8 | 143.8 | 1.86× faster |
| integer add | 1,024 elements, int64 | 476.1 | 255.4 | 1.86× faster |
| true divide | 3 elements | 241.3 | 129.4 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 625.0 | 335.0 | 1.87× faster |
| sinh | 3 elements | 250.0 | 134.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| linalg.norm | 1,024 elements | 1,171.3 | 627.0 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 430.0 | 230.0 | 1.87× faster |
| empty like | 3 elements | 215.0 | 115.0 | 1.87× faster |
| Output reuse: floor divide | 8 × 3, float64 | 515.0 | 275.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| interp.periodic | 1,024 elements | 24,601.5 | 13,105.5 | 1.88× faster |
| negative | 1,024 elements | 374.3 | 199.3 | 1.88× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,600.0 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,895.0 | 4,200.0 | 1.88× faster |
| integer subtract | 3 elements, int64 | 240.1 | 127.7 | 1.88× faster |
| divide | 3 elements | 252.1 | 134.0 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 1,199.5 | 637.3 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 510.0 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| absolute | 1,024 elements | 376.5 | 199.3 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 820.0 | 1.89× faster |
| Output reuse: sinh | 8 × 3, float64 | 435.0 | 230.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,950.0 | 5,250.0 | 1.90× faster |
| fmin | 3 elements | 270.5 | 142.5 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| rint | 1,024 elements | 389.5 | 205.0 | 1.90× faster |
| arcsinh | 3 elements | 258.0 | 135.5 | 1.90× faster |
| Output reuse: isnan | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 670.0 | 1.91× faster |
| exp | 1,024 elements | 3,202.0 | 1,672.5 | 1.91× faster |
| integer divmod | 3 elements, int64 | 554.3 | 289.5 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Array method: min | 1,024 elements | 444.4 | 231.6 | 1.92× faster |
| sign | 1,024 elements | 702.2 | 365.3 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,494.5 | 777.3 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| logical or | 3 elements | 245.5 | 127.4 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,350.0 | 700.0 | 1.93× faster |
| abs | 1,024 elements | 363.5 | 188.3 | 1.93× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 1,020.0 | 1.93× faster |
| Array method: astype | 3 elements | 219.0 | 113.3 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,000.0 | 1.93× faster |
| integer operator.add | 1,024 elements, int64 | 502.7 | 260.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: clip | 512 × 3, float64 | 1,900.0 | 980.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,297.6 | 668.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| integer power | 1,024 elements, int64 | 1,501.2 | 772.9 | 1.94× faster |
| integer floor divide | 3 elements, int64 | 239.0 | 123.0 | 1.94× faster |
| diagonal | 1 × 3 | 496.5 | 255.5 | 1.94× faster |
| concatenate | 1,024 elements | 778.0 | 400.0 | 1.95× faster |
| integer power | 3 elements, int64 | 252.5 | 129.8 | 1.95× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,220.0 | 1,140.0 | 1.95× faster |
| fromiter | 3 elements | 443.5 | 227.0 | 1.95× faster |
| rint | 3 elements | 233.5 | 119.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| Output reuse: not equal | 512 × 3, float64 | 645.0 | 330.0 | 1.95× faster |
| atleast 2d | 3 elements | 407.0 | 208.0 | 1.96× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 3,120.0 | 1.96× faster |
| integer equal | 3 elements, int64 | 245.0 | 125.1 | 1.96× faster |
| Output reuse: abs | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.5 | 1,600.0 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,606.7 | 815.5 | 1.97× faster |
| integer pow | 3 elements, int64 | 240.2 | 121.7 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,200.0 | 8,200.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,700.0 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 394.9 | 199.3 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| operator.divmod | 3 elements | 599.2 | 302.0 | 1.98× faster |
| integer add | 3 elements, int64 | 256.8 | 129.4 | 1.98× faster |
| log1p | 3 elements | 244.5 | 123.0 | 1.99× faster |
| integer less | 3 elements, int64 | 244.3 | 122.8 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,844.6 | 1,931.4 | 1.99× faster |
| log1p | 1,024 elements | 4,980.0 | 2,498.5 | 1.99× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,495.0 | 750.0 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,450.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 6,000.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 570.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 450.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| arcsin | 3 elements | 248.0 | 124.0 | 2.00× faster |
| copy | 1,024 elements | 462.5 | 231.0 | 2.00× faster |
| log10 | 3 elements | 249.0 | 124.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,050.5 | 5,500.0 | 2.01× faster |
| hypot | 3 elements | 246.8 | 122.7 | 2.01× faster |
| minimum | 3 elements | 244.8 | 121.7 | 2.01× faster |
| bitwise and | 3 elements | 243.9 | 121.0 | 2.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,030.0 | 510.0 | 2.02× faster |
| integer greater | 3 elements, int64 | 257.5 | 127.4 | 2.02× faster |
| concatenate | 3 elements | 408.5 | 202.0 | 2.02× faster |
| isinf | 3 elements | 252.5 | 124.5 | 2.03× faster |
| integer less equal | 3 elements, int64 | 244.9 | 120.7 | 2.03× faster |
| tan | 3 elements | 223.5 | 110.1 | 2.03× faster |
| not equal | 3 elements | 248.4 | 122.2 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,900.0 | 2.03× faster |
| diagonal | 32 × 32 | 506.0 | 248.5 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 10,200.0 | 2.04× faster |
| bitwise or | 3 elements | 243.0 | 119.1 | 2.04× faster |
| sign | 3 elements | 221.0 | 108.3 | 2.04× faster |
| log | 3 elements | 243.0 | 119.0 | 2.04× faster |
| logical and | 3 elements | 247.6 | 121.2 | 2.04× faster |
| integer not equal | 3 elements, int64 | 244.1 | 119.3 | 2.05× faster |
| arctan | 3 elements | 240.5 | 117.5 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| atleast 2d | 1,024 elements | 449.0 | 219.0 | 2.05× faster |
| right shift | 3 elements | 252.4 | 123.1 | 2.05× faster |
| maximum | 3 elements | 247.9 | 120.9 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,700.0 | 2.05× faster |
| log2 | 3 elements | 240.5 | 117.0 | 2.06× faster |
| size | 3 elements | 195.5 | 95.0 | 2.06× faster |
| random.uniform | 1,024 elements | 5,210.0 | 2,529.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| expm1 | 3 elements | 247.5 | 120.0 | 2.06× faster |
| 3D vector component-wise division | pre-existing rows | 258.8 | 125.3 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 376.0 | 182.0 | 2.07× faster |
| left shift | 3 elements | 255.8 | 123.7 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 258.0 | 124.5 | 2.07× faster |
| cos | 3 elements | 219.1 | 105.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| integer operator.subtract | 3 elements, int64 | 267.4 | 128.5 | 2.08× faster |
| integer operator.add | 3 elements, int64 | 266.3 | 127.8 | 2.08× faster |
| floor | 1,024 elements | 378.3 | 181.5 | 2.08× faster |
| signbit | 3 elements | 256.5 | 123.0 | 2.09× faster |
| expm1 | 1,024 elements | 3,808.0 | 1,825.0 | 2.09× faster |
| Output reuse: invert | 512 × 3, int64 | 585.0 | 280.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 430.0 | 2.09× faster |
| ceil | 1,024 elements | 395.2 | 188.8 | 2.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,149.5 | 5,800.0 | 2.09× faster |
| column stack | 1,024 elements | 1,815.5 | 866.5 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| isnan | 3 elements | 261.0 | 124.5 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 4,830.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 5,600.0 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| copy | 3 elements | 300.5 | 143.0 | 2.10× faster |
| normalize | 1,024 elements | 1,947.4 | 926.1 | 2.10× faster |
| arccos | 3 elements | 220.9 | 105.0 | 2.10× faster |
| empty like | 1,024 elements | 242.0 | 115.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| tan | 1,024 elements | 4,447.9 | 2,111.0 | 2.11× faster |
| exp | 3 elements | 241.5 | 114.5 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 250.0 | 118.5 | 2.11× faster |
| operator.floordiv | 3 elements | 267.9 | 126.9 | 2.11× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,350.0 | 2.11× faster |
| bitwise xor | 3 elements | 255.8 | 121.0 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 910.0 | 430.0 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,550.0 | 6,400.0 | 2.12× faster |
| less equal | 3 elements | 261.5 | 123.5 | 2.12× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 850.0 | 2.12× faster |
| fmin.different | 3 elements | 239.5 | 113.0 | 2.12× faster |
| isfinite | 3 elements | 265.0 | 125.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,250.0 | 2,000.0 | 2.12× faster |
| integer positive | 3 elements, int64 | 214.3 | 100.8 | 2.13× faster |
| integer mod | 3 elements, int64 | 252.3 | 118.5 | 2.13× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 690.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| equal | 3 elements | 263.6 | 123.5 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 277.1 | 129.5 | 2.14× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.0 | 123.8 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 252.1 | 117.5 | 2.15× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,720.0 | 2.15× faster |
| frombuffer | 3 elements | 232.0 | 108.0 | 2.15× faster |
| logical not | 3 elements | 218.5 | 101.6 | 2.15× faster |
| frombuffer | 1,024 elements | 232.5 | 108.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| less | 3 elements | 247.7 | 114.9 | 2.16× faster |
| integer negative | 3 elements, int64 | 213.5 | 99.0 | 2.16× faster |
| integer maximum | 3 elements, int64 | 241.5 | 111.8 | 2.16× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 490.0 | 2.16× faster |
| size | 1,024 elements | 198.0 | 91.5 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| greater | 3 elements | 255.9 | 118.0 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 5,800.0 | 2.17× faster |
| bitwise not | 3 elements | 215.2 | 98.9 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| integer operator.negative | 1,024 elements, int64 | 414.6 | 190.4 | 2.18× faster |
| sqrt | 3 elements | 212.1 | 97.4 | 2.18× faster |
| bitwise invert | 3 elements | 214.8 | 98.6 | 2.18× faster |
| integer minimum | 3 elements, int64 | 240.6 | 110.4 | 2.18× faster |
| isscalar | 3 elements | 529.0 | 242.5 | 2.18× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| sin | 3 elements | 229.7 | 105.2 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,200.0 | 2.19× faster |
| operator.xor | 3 elements | 264.3 | 120.4 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 234.0 | 106.5 | 2.20× faster |
| integer operator.greater equal | 3 elements, int64 | 270.9 | 123.2 | 2.20× faster |
| invert | 3 elements | 215.5 | 98.0 | 2.20× faster |
| greater equal | 3 elements | 253.6 | 115.3 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.5 | 5,300.0 | 2.21× faster |
| integer positive | 1,024 elements, int64 | 438.7 | 198.7 | 2.21× faster |
| isscalar | 1,024 elements | 534.5 | 242.0 | 2.21× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| arccos | 1,024 elements | 4,324.9 | 1,950.9 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 5,300.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,400.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 9,400.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| integer operator.power | 3 elements, int64 | 274.5 | 122.8 | 2.24× faster |
| integer absolute | 3 elements, int64 | 215.4 | 96.2 | 2.24× faster |
| positive | 3 elements | 227.2 | 101.4 | 2.24× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,450.0 | 4,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 278.2 | 123.6 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 4,750.0 | 2.25× faster |
| integer operator.not equal | 3 elements, int64 | 266.0 | 117.9 | 2.26× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 540.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,200.0 | 2.26× faster |
| operator.right shift | 3 elements | 270.8 | 119.7 | 2.26× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,450.0 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 273.7 | 120.5 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,250.0 | 2.28× faster |
| integer abs | 3 elements, int64 | 221.9 | 97.2 | 2.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 350.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,500.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,200.0 | 2.29× faster |
| bitwise not | 1,024 elements | 446.3 | 194.7 | 2.29× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,030.0 | 1,320.0 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 272.1 | 118.5 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 4,700.0 | 2.30× faster |
| result type | 1,024 elements | 173.3 | 75.4 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| integer operator.less | 3 elements, int64 | 275.1 | 119.6 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| operator.left shift | 3 elements | 270.2 | 116.9 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| result type | 3 elements | 166.3 | 71.8 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 438.1 | 188.7 | 2.32× faster |
| Output reuse: round | 8 × 3, float64 | 745.0 | 320.0 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 278.0 | 119.2 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,720.0 | 2.33× faster |
| floor | 3 elements | 222.6 | 95.3 | 2.34× faster |
| copysign | 1,024 elements | 708.0 | 303.0 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,300.0 | 2.34× faster |
| integer operator.bitwise and | 3 elements, int64 | 279.4 | 119.2 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 216.6 | 92.4 | 2.34× faster |
| 2D vector absolute value | pre-existing rows | 216.6 | 91.9 | 2.36× faster |
| negative | 3 elements | 219.8 | 93.1 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| abs | 3 elements | 219.6 | 92.6 | 2.37× faster |
| absolute | 3 elements | 219.6 | 92.6 | 2.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,900.0 | 2.38× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,700.0 | 3,235.0 | 2.38× faster |
| bitwise invert | 1,024 elements | 449.4 | 188.8 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.positive | 3 elements, int64 | 236.1 | 98.9 | 2.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 460.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 4,550.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 236.5 | 98.5 | 2.40× faster |
| Output reuse: cos | 512 × 3, float64 | 5,800.0 | 2,410.0 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 238.5 | 99.1 | 2.41× faster |
| ceil | 3 elements | 218.5 | 90.6 | 2.41× faster |
| Array method: max | 3 elements | 353.1 | 146.4 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 630.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 455.0 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,900.0 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 484.9 | 200.5 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 455.7 | 188.1 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| divmod | 1,024 elements | 5,473.0 | 2,256.7 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 456.2 | 188.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 650.0 | 2.43× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 510.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,137.5 | 3,757.0 | 2.43× faster |
| invert | 1,024 elements | 448.6 | 184.3 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,350.0 | 4,250.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 5,000.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,140.0 | 870.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 247.4 | 100.4 | 2.46× faster |
| 2D vector unary plus | pre-existing rows | 245.2 | 99.5 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,900.0 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 244.1 | 98.0 | 2.49× faster |
| hypot | 1,024 elements | 4,500.2 | 1,801.8 | 2.50× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,770.0 | 2,710.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,420.0 | 2.51× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| integer operator.invert | 1,024 elements, int64 | 461.6 | 182.3 | 2.53× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,080.0 | 2.54× faster |
| reshape | 1,024 elements | 514.0 | 202.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Array method: min | 3 elements | 372.8 | 146.4 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 310.0 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,070.0 | 6,690.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,700.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,700.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 236.0 | 92.3 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| vstack | 1,024 elements | 1,773.5 | 690.5 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.0 | 290.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| log | 1,024 elements | 3,600.0 | 1,397.5 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,040.0 | 2.59× faster |
| bool | scalar 1,024 | 184.0 | 71.0 | 2.59× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,385.0 | 920.0 | 2.59× faster |
| log2 | 1,024 elements | 3,648.0 | 1,406.5 | 2.59× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,195.0 | 460.0 | 2.60× faster |
| 2D vector negation | pre-existing rows | 237.2 | 91.3 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| array equiv | 1,024 elements | 1,334.0 | 513.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| Arguments: unique equal nan | 512 elements | 6,895.0 | 2,640.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: less | 8 × 3, float64 | 445.0 | 170.0 | 2.62× faster |
| shape | 3 elements | 182.5 | 69.5 | 2.63× faster |
| unravel index | 1,024 elements | 1,791.5 | 682.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 850.0 | 2.64× faster |
| bool | scalar 3 | 187.5 | 71.0 | 2.64× faster |
| column stack | 3 elements | 1,194.0 | 452.0 | 2.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,140.0 | 810.0 | 2.64× faster |
| sin | 1,024 elements | 3,952.7 | 1,496.1 | 2.64× faster |
| shape | 1,024 elements | 181.0 | 68.5 | 2.64× faster |
| repeat | 1,024 elements | 1,982.0 | 749.0 | 2.65× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| unravel index | 3 elements | 516.5 | 194.5 | 2.66× faster |
| sinh | 1,024 elements | 6,412.0 | 2,412.5 | 2.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 300.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,900.0 | 4,800.0 | 2.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 290.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,350.0 | 500.0 | 2.70× faster |
| divmod | 3 elements | 552.1 | 204.4 | 2.70× faster |
| diag | 32 elements | 954.0 | 353.0 | 2.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.5 | 106.0 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,460.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| nonzero | 3 elements | 413.0 | 152.5 | 2.71× faster |
| sin out | 512 elements | 2,360.0 | 870.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,100.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,580.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,250.0 | 4,500.0 | 2.72× faster |
| array equal | 1,024 elements | 1,132.5 | 415.5 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 670.0 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,140.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,900.0 | 2.74× faster |
| full | 1,024 elements | 772.5 | 281.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: sum | 512 × 3, float64 | 4,735.0 | 1,720.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| ones | 1,024 elements | 812.8 | 294.4 | 2.76× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,815.0 | 1,380.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,900.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| outer | 1,024 elements | 6,391.5 | 2,303.5 | 2.77× faster |
| cos | 1,024 elements | 4,468.1 | 1,609.8 | 2.78× faster |
| Array method: prod | 3 elements | 468.0 | 168.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,030.0 | 730.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| reshape | 3 elements | 518.0 | 185.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 685.0 | 2.80× faster |
| around.decimals | 3 elements | 1,741.5 | 619.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 5,350.0 | 2.82× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.5 | 132.7 | 2.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,800.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| full like | 1,024 elements | 895.5 | 313.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.0 | 780.0 | 2.87× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,910.0 | 1,010.0 | 2.88× faster |
| count nonzero | 3 elements | 220.5 | 76.5 | 2.88× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 270.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 950.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 5,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| arctan2 | 1,024 elements | 8,803.8 | 3,029.2 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,779.0 | 611.5 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,300.0 | 5,600.0 | 2.91× faster |
| Output reuse: left shift | 8 × 3, int64 | 495.0 | 170.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,100.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,150.0 | 2.93× faster |
| array equiv | 3 elements | 1,073.5 | 366.0 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,796.0 | 612.0 | 2.93× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 480.0 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 950.0 | 2.95× faster |
| diag | 3 elements | 759.0 | 257.5 | 2.95× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| transpose | 16 × 64 | 313.5 | 106.0 | 2.96× faster |
| transpose | 1 × 3 | 312.5 | 105.5 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,300.0 | 2.98× faster |
| positive | 1,024 elements | 612.5 | 205.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 340.0 | 3.00× faster |
| all | 1,024 elements | 1,404.1 | 466.4 | 3.01× faster |
| Arguments: std correction | 512 × 3, float64 | 14,915.0 | 4,945.0 | 3.02× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 560.0 | 3.02× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 165.0 | 3.03× faster |
| int64 | scalar 1,024 | 213.0 | 70.0 | 3.04× faster |
| intp | scalar 3 | 211.5 | 69.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| Array protocol: iter | 3 int64 elements | 448.1 | 146.7 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 690.0 | 3.06× faster |
| vstack | 3 elements | 1,434.5 | 469.0 | 3.06× faster |
| stack | 1,024 elements | 1,909.8 | 623.5 | 3.06× faster |
| intp | scalar 1,024 | 213.0 | 69.5 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,950.0 | 5,200.0 | 3.07× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 400.0 | 3.08× faster |
| Arguments: index range | 8 × 3, float64 | 1,430.0 | 465.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| eye | 2 × 2 | 800.0 | 260.0 | 3.08× faster |
| eye | 32 × 32 | 1,079.0 | 350.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| int64 | scalar 3 | 216.5 | 70.0 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| stack | 3 elements | 1,318.2 | 424.4 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,250.0 | 4,900.0 | 3.11× faster |
| isneginf | 1,024 elements | 1,153.5 | 369.5 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| random.randint | 1,024 elements | 8,803.5 | 2,809.0 | 3.13× faster |
| matmul | 3 elements | 454.6 | 145.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| Arguments: interp period | 512 elements | 10,080.0 | 3,190.0 | 3.16× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,920.0 | 4,720.0 | 3.16× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 680.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,050.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 557.0 | 175.5 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 600.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 570.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| Array method: sum | 1,024 elements | 539.4 | 168.5 | 3.20× faster |
| Output reuse: std | 512 × 3, float64 | 15,720.0 | 4,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 630.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,732.0 | 5,493.7 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| Array method: any | 3 elements | 842.0 | 260.5 | 3.23× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 511.2 | 158.0 | 3.24× faster |
| integer mod | 1,024 elements, int64 | 1,613.0 | 498.5 | 3.24× faster |
| trace | 32 × 32 | 760.0 | 234.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,550.0 | 1,400.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,200.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| array equal | 3 elements | 891.0 | 274.0 | 3.25× faster |
| ix  | 1,024 elements | 1,682.1 | 516.7 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,060.0 | 3.27× faster |
| round.decimals | 3 elements | 2,467.5 | 752.0 | 3.28× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 518.6 | 158.0 | 3.28× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| random.rand | 3 elements | 414.5 | 125.5 | 3.30× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.6 | 155.5 | 3.31× faster |
| trace | 1 × 3 | 741.5 | 224.0 | 3.31× faster |
| integer remainder | 1,024 elements, int64 | 1,708.8 | 515.4 | 3.32× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,840.0 | 4,770.0 | 3.32× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,060.0 | 2,125.0 | 3.32× faster |
| argmax | 1,024 elements | 1,043.5 | 314.0 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 531.2 | 159.5 | 3.33× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 528.7 | 158.7 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.8 | 152.1 | 3.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,010.0 | 600.0 | 3.35× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.7 | 151.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 2,100.0 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.4 | 151.1 | 3.36× faster |
| Arguments: full like shape | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,444.9 | 1,321.7 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,050.0 | 3.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,050.0 | 3.37× faster |
| 3D vector addition | indexed row, tuple as left operand | 527.2 | 156.6 | 3.37× faster |
| Array method: sum | 3 elements | 371.7 | 110.4 | 3.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 630.0 | 3.38× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.0 | 156.3 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 531.6 | 156.8 | 3.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,230.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.3 | 153.4 | 3.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 553.7 | 162.5 | 3.41× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,735.6 | 509.2 | 3.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 650.0 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,807.0 | 529.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| flatnonzero | 1,024 elements | 2,645.5 | 774.0 | 3.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,970.0 | 1,720.0 | 3.47× faster |
| fliplr | 3 elements | 279.5 | 80.5 | 3.47× faster |
| nonzero | 1,024 elements | 2,285.0 | 657.0 | 3.48× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.7 | 147.3 | 3.49× faster |
| fliplr | 1,024 elements | 281.0 | 80.5 | 3.49× faster |
| 2D vector addition | indexed row, tuple as right operand | 519.9 | 148.8 | 3.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| log10 | 1,024 elements | 5,258.0 | 1,495.5 | 3.52× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,430.0 | 3.52× faster |
| 3D vector addition | indexed row, tuple as right operand | 533.9 | 151.7 | 3.52× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,050.0 | 1,430.0 | 3.53× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 240.0 | 3.54× faster |
| Arguments: ones like shape | 8 × 3, float64 | 850.0 | 240.0 | 3.54× faster |
| vecdot | 3 elements | 404.0 | 114.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| ix  | 3 elements | 1,756.7 | 494.0 | 3.56× faster |
| flatnonzero | 3 elements | 752.5 | 211.5 | 3.56× faster |
| frombuffer.offset | 1,024 elements | 431.0 | 121.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,999.5 | 1,400.0 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D vector addition | existing row, tuple as left operand | 429.5 | 120.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 290.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| hstack | 1,024 elements | 1,318.5 | 366.4 | 3.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Array method: any | 1,024 elements | 931.5 | 258.5 | 3.60× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.4 | 119.1 | 3.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 520.0 | 3.62× faster |
| linspace: dtype=int64 | 512 samples | 4,195.0 | 1,160.0 | 3.62× faster |
| diff | 1,024 elements | 1,620.5 | 448.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.5 | 800.0 | 3.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,820.0 | 500.0 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,650.5 | 1,000.0 | 3.65× faster |
| moveaxis | 16 × 64 | 2,006.5 | 548.5 | 3.66× faster |
| broadcast arrays | 3 elements | 917.0 | 250.5 | 3.66× faster |
| frombuffer.offset | 3 elements | 439.5 | 120.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 1,100.0 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 570.0 | 3.68× faster |
| ones like | 1,024 elements | 1,085.0 | 294.5 | 3.68× faster |
| 2D vector addition | existing row, tuple as right operand | 435.8 | 117.9 | 3.70× faster |
| integer true divide | 3 elements, int64 | 506.1 | 136.9 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| Arguments: searchsorted right | 512 elements | 815.0 | 220.0 | 3.70× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| linspace: retstep=True | 512 samples | 3,085.0 | 830.0 | 3.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,350.0 | 900.0 | 3.72× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.2 | 111.7 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 450.0 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 3,810.0 | 1,020.0 | 3.74× faster |
| broadcast arrays | 1,024 elements | 939.5 | 251.5 | 3.74× faster |
| squared distance | 1,024 elements | 1,306.4 | 349.4 | 3.74× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 1,960.0 | 3.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 427.7 | 113.5 | 3.77× faster |
| moveaxis | 1 × 3 | 2,063.0 | 546.5 | 3.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 460.0 | 3.78× faster |
| 2D vector subtraction | existing row, tuple as left operand | 429.8 | 113.6 | 3.78× faster |
| where | 1,024 elements | 1,063.4 | 280.4 | 3.79× faster |
| integer operator.matmul | 3 elements, int64 | 485.7 | 128.0 | 3.79× faster |
| diff | 3 elements | 1,380.5 | 363.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| ravel multi index | 3 elements | 614.0 | 161.5 | 3.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 432.3 | 113.6 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| fromiter | 1,024 elements | 13,441.5 | 3,524.0 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| integer divide | 3 elements, int64 | 525.7 | 137.6 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,890.0 | 1,540.0 | 3.82× faster |
| identity | 32 × 32 | 1,476.0 | 385.5 | 3.83× faster |
| meshgrid | two 32-element vectors | 8,058.0 | 2,102.5 | 3.83× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 805.0 | 210.0 | 3.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 360.0 | 3.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.8 | 112.5 | 3.85× faster |
| where | 3 elements | 501.1 | 130.2 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 440.5 | 114.3 | 3.85× faster |
| broadcast shapes | 1,024 elements | 898.5 | 233.0 | 3.86× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,930.0 | 500.0 | 3.86× faster |
| 3D vector addition | existing row, tuple as right operand | 450.3 | 116.4 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,240.0 | 320.0 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,965.0 | 2,310.0 | 3.88× faster |
| matmul | 1,024 elements | 881.9 | 227.0 | 3.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 350.0 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 320.0 | 3.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.3 | 114.7 | 3.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 451.0 | 115.3 | 3.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.6 | 113.8 | 3.92× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,985.0 | 1,270.0 | 3.93× faster |
| integer operator.true divide | 3 elements, int64 | 564.8 | 143.8 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,010.0 | 1,270.0 | 3.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 1,000.0 | 3.95× faster |
| 3D vector addition | existing row, tuple as left operand | 450.8 | 113.9 | 3.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,200.0 | 3.96× faster |
| broadcast shapes | 3 elements | 925.5 | 232.5 | 3.98× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.0 | 1,755.0 | 3.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 1,300.0 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 455.6 | 113.7 | 4.01× faster |
| isposinf | 1,024 elements | 1,499.0 | 372.5 | 4.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,970.0 | 980.0 | 4.05× faster |
| rollaxis | 16 × 64 | 501.0 | 123.5 | 4.06× faster |
| radians | 1,024 elements | 1,245.3 | 306.1 | 4.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 456.5 | 112.1 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| rollaxis | 1 × 3 | 505.5 | 123.5 | 4.09× faster |
| Arguments: var correction | 512 × 3, float64 | 14,450.0 | 3,530.0 | 4.09× faster |
| deg2rad | 1,024 elements | 1,265.4 | 307.9 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| take | 3 elements | 678.5 | 165.0 | 4.11× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 360.0 | 4.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 190.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,250.0 | 7,010.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| identity | 2 × 2 | 1,183.5 | 282.5 | 4.19× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,040.0 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,170.0 | 990.0 | 4.21× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,010.0 | 4.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,700.0 | 3,000.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,491.5 | 5,075.5 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,664.9 | 6,980.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 200.0 | 4.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 670.0 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 2,900.0 | 4.28× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,440.0 | 570.0 | 4.28× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| Array method: all | 3 elements | 637.2 | 148.4 | 4.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 660.0 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 450.0 | 4.33× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,470.0 | 3,335.0 | 4.34× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.0 | 1,085.0 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 21,621.5 | 4,969.4 | 4.35× faster |
| operator.matmul | 3 elements | 429.0 | 98.5 | 4.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 530.0 | 4.36× faster |
| unique: return index | 512 elements | 8,550.0 | 1,955.0 | 4.37× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 180.0 | 4.39× faster |
| Output reuse: var | 512 × 3, float64 | 15,385.0 | 3,505.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.0 | 1,075.0 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 2,900.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 700.0 | 4.43× faster |
| cumsum | 1,024 elements | 4,710.5 | 1,061.0 | 4.44× faster |
| Output reuse: prod | 512 × 3, float64 | 4,280.0 | 960.0 | 4.46× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,355.0 | 3,420.0 | 4.49× faster |
| clip | 1,024 elements | 1,616.7 | 359.8 | 4.49× faster |
| round | 1,024 elements | 845.2 | 188.1 | 4.49× faster |
| ptp | 1,024 elements | 1,713.5 | 381.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| expand dims | 3 elements | 1,188.0 | 263.0 | 4.52× faster |
| expand dims | 1,024 elements | 1,186.5 | 262.0 | 4.53× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 330.0 | 4.55× faster |
| full like | 3 elements | 644.0 | 141.5 | 4.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,170.0 | 5,950.0 | 4.57× faster |
| 2D vector cross product | pre-existing rows | 333.0 | 72.9 | 4.57× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 175.0 | 4.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,685.0 | 5,995.0 | 4.62× faster |
| broadcast to | 3 elements | 1,574.5 | 340.5 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 360.0 | 4.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| bincount | 1,024 elements | 1,249.5 | 267.5 | 4.67× faster |
| argwhere | 1,024 elements | 3,449.1 | 737.2 | 4.68× faster |
| interp.unordered | 3 elements | 544.0 | 116.0 | 4.69× faster |
| Output reuse: take | 512 × 3, float64 | 2,025.0 | 430.0 | 4.71× faster |
| dot | 3 elements | 344.5 | 73.1 | 4.71× faster |
| rad2deg | 1,024 elements | 1,187.0 | 251.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| broadcast to | 1,024 elements | 1,631.0 | 343.0 | 4.76× faster |
| 2D vector dot product | pre-existing rows | 347.6 | 73.1 | 4.76× faster |
| interp | 3 elements | 542.5 | 114.0 | 4.76× faster |
| full | 3 elements | 514.5 | 108.0 | 4.76× faster |
| distance | 1,024 elements | 1,724.1 | 361.3 | 4.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 320.0 | 4.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,715.0 | 985.0 | 4.79× faster |
| operator.matmul | 1,024 elements | 865.5 | 180.0 | 4.81× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,600.0 | 540.0 | 4.81× faster |
| interp | 1,024 elements | 3,331.0 | 689.5 | 4.83× faster |
| array | 1,024 elements | 18,485.0 | 3,804.3 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| meshgrid | two 3-element vectors | 7,213.0 | 1,479.0 | 4.88× faster |
| array split | 1,024 elements | 4,434.5 | 909.0 | 4.88× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 500.0 | 4.90× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,440.0 | 1,110.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| array split | 3 elements | 3,818.0 | 775.0 | 4.93× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 660.0 | 4.94× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,730.0 | 350.0 | 4.94× faster |
| prod | 1,024 elements | 2,322.5 | 469.5 | 4.95× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,970.0 | 600.0 | 4.95× faster |
| 3D vector dot product | pre-existing rows | 367.0 | 74.1 | 4.95× faster |
| degrees | 1,024 elements | 1,245.6 | 250.7 | 4.97× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,350.0 | 4.98× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,490.0 | 500.0 | 4.98× faster |
| linalg.det | 32 × 32 | 6,305.8 | 1,265.9 | 4.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 1,000.0 | 200.0 | 5.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,355.0 | 470.0 | 5.01× faster |
| inner | 3 elements | 460.0 | 91.5 | 5.03× faster |
| around | 1,024 elements | 1,063.5 | 211.0 | 5.04× faster |
| Array method: mean | 1,024 elements | 1,647.0 | 325.5 | 5.06× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,980.0 | 980.0 | 5.08× faster |
| inner | 1,024 elements | 899.5 | 177.0 | 5.08× faster |
| split | 1,024 elements | 4,976.5 | 978.0 | 5.09× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 190.0 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 340.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| split | 3 elements | 4,379.5 | 851.5 | 5.14× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| Output reuse: logical or | 8 × 3, float64 | 985.0 | 190.0 | 5.18× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 190.0 | 5.21× faster |
| determinant | 32 × 32 | 6,273.4 | 1,201.7 | 5.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,970.0 | 1,710.0 | 5.25× faster |
| dot | 1,024 elements | 826.0 | 156.9 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| squared length | 1,024 elements | 822.1 | 155.3 | 5.29× faster |
| std | 1,024 elements | 5,942.0 | 1,122.0 | 5.30× faster |
| 3D vector squared length | pre-existing rows | 375.1 | 70.2 | 5.34× faster |
| hstack | 3 elements | 893.6 | 167.1 | 5.35× faster |
| amin | 1,024 elements | 1,023.2 | 191.2 | 5.35× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 480.0 | 5.35× faster |
| repeat | 3 elements | 708.0 | 132.0 | 5.36× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 160.0 | 5.38× faster |
| Output reuse: sum | 8 × 3, float64 | 1,295.0 | 240.0 | 5.40× faster |
| amax | 1,024 elements | 1,036.2 | 191.6 | 5.41× faster |
| 2D vector squared length | pre-existing rows | 374.5 | 69.1 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.0 | 520.0 | 5.44× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,275.0 | 1,330.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,265.0 | 230.0 | 5.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,935.0 | 1,260.0 | 5.50× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 360.0 | 5.56× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 13,950.0 | 2,500.0 | 5.58× faster |
| squared length | 3 elements | 397.6 | 70.2 | 5.66× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 220.0 | 5.68× faster |
| where(condition): 2d | 512 × 2 | 9,155.0 | 1,600.0 | 5.72× faster |
| ones | 3 elements | 550.6 | 95.9 | 5.74× faster |
| argmin | 1,024 elements | 1,040.5 | 180.0 | 5.78× faster |
| ravel multi index | 1,024 elements | 3,759.0 | 649.5 | 5.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 190.0 | 5.79× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,191.7 | 205.5 | 5.80× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,380.0 | 1,770.0 | 5.86× faster |
| isclose | 1,024 elements | 10,224.0 | 1,740.0 | 5.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,165.0 | 1,720.0 | 5.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,140.0 | 1,710.0 | 5.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,980.0 | 500.0 | 5.96× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,915.0 | 320.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 215.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,475.0 | 1,410.0 | 6.01× faster |
| diagflat | 32 elements | 2,562.5 | 425.5 | 6.02× faster |
| Arguments: unique options | 512 elements | 17,370.0 | 2,880.0 | 6.03× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 210.0 | 6.05× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,030.0 | 170.0 | 6.06× faster |
| zeros like | 1,024 elements | 908.5 | 149.8 | 6.06× faster |
| Output reuse: any | 8 × 3, float64 | 1,335.0 | 220.0 | 6.07× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 280.0 | 6.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 500.0 | 6.10× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 440.0 | 6.11× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,885.0 | 470.0 | 6.14× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 225.0 | 6.18× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,895.0 | 2,880.0 | 6.21× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,360.0 | 2,150.0 | 6.21× faster |
| unique: return index | 8 elements | 2,805.0 | 450.0 | 6.23× faster |
| linspace | 1,024 elements | 3,210.9 | 504.2 | 6.37× faster |
| random.uniform | 3 elements | 1,175.0 | 180.5 | 6.51× faster |
| linspace: dtype=int64 | 8 samples | 3,260.0 | 500.0 | 6.52× faster |
| sum | 1,024 elements | 1,122.9 | 171.6 | 6.54× faster |
| argmin | 3 elements | 761.0 | 116.0 | 6.56× faster |
| argmax | 3 elements | 775.5 | 117.5 | 6.60× faster |
| round | 3 elements | 671.5 | 101.5 | 6.62× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,065.0 | 160.0 | 6.66× faster |
| linspace: dtype=float64 | 8 samples | 3,035.0 | 450.0 | 6.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,550.0 | 1,100.0 | 6.86× faster |
| around | 3 elements | 828.5 | 120.0 | 6.90× faster |
| ones like | 3 elements | 823.5 | 118.0 | 6.98× faster |
| allclose | 1,024 elements | 11,485.0 | 1,643.5 | 6.99× faster |
| linspace: retstep=True | 8 samples | 2,660.0 | 380.0 | 7.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 882.0 | 125.0 | 7.06× faster |
| tile | 1,024 elements | 2,368.5 | 335.5 | 7.06× faster |
| linspace: dtype=bool | 8 samples | 3,255.0 | 460.0 | 7.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,935.0 | 1,810.0 | 7.15× faster |
| Arguments: interp period | 8 elements | 5,750.0 | 800.0 | 7.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 340.0 | 7.21× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,370.0 | 190.0 | 7.21× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,000.0 | 1,800.0 | 7.22× faster |
| isneginf | 3 elements | 885.0 | 122.5 | 7.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| searchsorted | 3 elements | 676.0 | 92.0 | 7.35× faster |
| diagflat | 3 elements | 2,270.5 | 307.0 | 7.40× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,775.0 | 240.0 | 7.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,689.9 | 3,470.0 | 7.40× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,725.0 | 3,599.9 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,650.0 | 1,700.0 | 7.44× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,505.0 | 470.0 | 7.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,845.0 | 3,450.0 | 7.49× faster |
| ptp | 3 elements | 1,458.0 | 193.0 | 7.55× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,360.0 | 180.0 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| outer | 3 elements | 1,163.5 | 153.0 | 7.60× faster |
| zeros like | 3 elements | 717.3 | 94.0 | 7.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,845.0 | 3,625.0 | 7.68× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,110.0 | 3,490.0 | 7.77× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,470.0 | 3,485.0 | 7.88× faster |
| prod | 3 elements | 1,015.0 | 128.0 | 7.93× faster |
| squared distance | 3 elements | 613.7 | 76.8 | 7.99× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,090.0 | 3,640.0 | 7.99× faster |
| interp.unordered | 1,024 elements | 41,257.0 | 5,162.0 | 7.99× faster |
| any | 3 elements | 1,299.0 | 162.0 | 8.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| cumsum | 3 elements | 1,087.0 | 133.5 | 8.14× faster |
| nansum | 1,024 elements, finite/NaN | 4,748.5 | 582.0 | 8.16× faster |
| 2D vector squared distance | pre-existing rows | 596.7 | 73.1 | 8.16× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,800.0 | 220.0 | 8.18× faster |
| cumprod | 3 elements | 948.3 | 115.4 | 8.22× faster |
| 3D vector squared distance | pre-existing rows | 599.2 | 72.8 | 8.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,820.0 | 3,480.0 | 8.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 750.0 | 8.40× faster |
| amax | 3 elements | 916.6 | 108.8 | 8.42× faster |
| amin | 3 elements | 912.8 | 107.4 | 8.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.0 | 220.0 | 8.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.5 | 700.0 | 8.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| sum | 3 elements | 951.2 | 108.4 | 8.77× faster |
| isposinf | 3 elements | 1,084.0 | 123.0 | 8.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| 3D vector length (norm) | pre-existing rows | 735.5 | 82.3 | 8.94× faster |
| mean | 1,024 elements | 2,036.0 | 226.0 | 9.01× faster |
| cross | 1,024 × 3 | 16,210.0 | 1,796.9 | 9.02× faster |
| Output reuse: vecdot | 512 × 3, float64 | 10,050.0 | 1,110.0 | 9.05× faster |
| 2D vector length (norm) | pre-existing rows | 757.7 | 83.5 | 9.07× faster |
| clip | 3 elements | 1,301.5 | 142.9 | 9.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,835.0 | 200.0 | 9.18× faster |
| indices | 2 × 2 | 1,739.0 | 187.5 | 9.27× faster |
| linalg.norm | 3 elements | 737.4 | 79.3 | 9.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| Output reuse: any | 512 × 3, float64 | 4,920.0 | 520.0 | 9.46× faster |
| any | 1,024 elements | 1,549.5 | 163.5 | 9.48× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 240.0 | 9.75× faster |
| 2D vector distance | pre-existing rows | 1,017.4 | 104.3 | 9.75× faster |
| fabs | 1,024 elements | 2,294.0 | 233.5 | 9.82× faster |
| 3D vector distance | pre-existing rows | 1,022.3 | 103.8 | 9.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,950.0 | 700.0 | 9.93× faster |
| distance | 3 elements | 1,032.7 | 103.6 | 9.97× faster |
| interp.periodic | 3 elements | 5,755.5 | 576.5 | 9.98× faster |
| roll | 1,024 elements | 4,896.5 | 488.0 | 10.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,557.5 | 1,921.0 | 10.18× faster |
| Array method: mean | 3 elements | 2,547.0 | 250.0 | 10.19× faster |
| all | 3 elements | 1,148.8 | 110.5 | 10.40× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 480.0 | 10.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,845.0 | 845.0 | 10.47× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,020.0 | 190.0 | 10.63× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,450.0 | 700.0 | 10.64× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,450.0 | 700.0 | 10.64× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 285.0 | 10.77× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,650.0 | 600.0 | 11.08× faster |
| mean | 3 elements | 1,791.5 | 159.5 | 11.23× faster |
| determinant | 3 × 3 | 1,476.4 | 131.1 | 11.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,986.0 | 1,665.5 | 11.40× faster |
| Output reuse: std | 8 × 3, float64 | 5,490.0 | 470.0 | 11.68× faster |
| 2D vector normalization | pre-existing rows | 1,163.4 | 97.6 | 11.92× faster |
| linspace | 3 elements | 2,553.0 | 212.3 | 12.03× faster |
| linalg.det | 3 × 3 | 1,618.7 | 134.6 | 12.03× faster |
| nansum | 3 elements, finite/NaN | 2,695.0 | 222.0 | 12.14× faster |
| unique: return counts | 8 elements | 5,125.0 | 420.0 | 12.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,755.0 | 225.0 | 12.24× faster |
| Output reuse: var | 8 × 3, float64 | 5,215.0 | 420.0 | 12.42× faster |
| 3D vector normalization | pre-existing rows | 1,161.1 | 92.3 | 12.58× faster |
| normalize | 3 elements | 1,152.0 | 90.7 | 12.70× faster |
| Arguments: unique equal nan | 8 elements | 4,950.0 | 385.0 | 12.86× faster |
| argwhere | 3 elements | 1,511.4 | 115.5 | 13.09× faster |
| random.randint | 3 elements | 2,701.0 | 206.0 | 13.11× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,500.0 | 2,170.0 | 13.13× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,975.0 | 2,130.0 | 13.60× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,305.0 | 610.0 | 13.61× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,485.0 | 2,060.0 | 13.83× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,045.0 | 2,060.0 | 14.10× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,200.0 | 650.0 | 14.15× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,305.0 | 2,280.0 | 14.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,830.0 | 2,250.0 | 14.59× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,485.0 | 2,020.0 | 14.60× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,725.0 | 2,030.0 | 14.64× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,740.0 | 390.0 | 14.72× faster |
| roll | 3 elements | 4,477.5 | 299.0 | 14.97× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,425.0 | 360.0 | 15.07× faster |
| nanmax | 3 elements, finite/NaN | 1,663.5 | 110.0 | 15.12× faster |
| Arguments: unique options | 8 elements | 8,800.0 | 580.0 | 15.17× faster |
| tile | 3 elements | 2,073.0 | 134.0 | 15.47× faster |
| nanmin | 3 elements, finite/NaN | 1,675.0 | 107.5 | 15.58× faster |
| Arguments: var correction | 8 × 3, float64 | 5,360.0 | 340.0 | 15.76× faster |
| Arguments: std correction | 8 × 3, float64 | 5,650.0 | 350.0 | 16.14× faster |
| Array protocol: contains | 3 int64 elements | 1,057.4 | 65.1 | 16.24× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 340.0 | 16.41× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,295.0 | 320.0 | 16.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,800.0 | 1,490.0 | 17.99× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,975.0 | 1,440.0 | 18.04× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,345.0 | 1,450.0 | 18.17× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,920.0 | 1,420.0 | 18.96× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,190.0 | 810.0 | 19.99× faster |
| unique | 3 elements | 4,700.0 | 224.8 | 20.91× faster |
| std | 3 elements | 5,133.5 | 210.0 | 24.45× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,555.0 | 680.0 | 28.76× faster |
| unique: axis=0, return counts | 512 × 2 | 134,390.0 | 4,350.0 | 30.89× faster |
| unique: axis=0, return index | 8 × 2 | 16,070.0 | 520.0 | 30.90× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,365.0 | 690.0 | 32.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,605.0 | 4,615.0 | 32.42× faster |
| isclose | 3 elements | 8,443.0 | 248.5 | 33.98× faster |
| unique: axis=0, return counts | 8 × 2 | 19,030.0 | 550.0 | 34.60× faster |
| unique: axis=0, return index | 512 × 2 | 144,050.0 | 4,130.0 | 34.88× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,085.0 | 5,050.0 | 37.05× faster |
| allclose | 3 elements | 9,511.5 | 146.0 | 65.15× faster |
| Array protocol: repr | 3 int64 elements | 13,000.5 | 109.2 | 119.05× faster |
| cross | 3 elements | 11,262.0 | 93.9 | 119.94× faster |
| 3D vector cross product | pre-existing rows | 11,622.0 | 94.5 | 122.98× faster |
| coplanar | 4 points | 13,824.5 | 51.5 | 268.44× faster |
| coplanar | 1,024 points | 684,670.0 | 977.0 | 700.79× faster |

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
