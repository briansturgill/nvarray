# nvarray full benchmark (aarch64, linux)

**2026-12-16 03:49 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.54× faster** · Average nvarray vs NumPy: **4.07× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 74.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 70.0 | 72.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 71.5 | 74.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 70.0 | 72.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 56.3 | 56.4 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.4 | 56.5 | 1.00× slower |
| Array method: tolist | 3 elements | 129.0 | 127.3 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,405.0 | 82,952.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 212.5 | 202.2 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,513.0 | 15,606.0 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 266.5 | 249.5 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,572.5 | 73,892.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,869.5 | 65,797.5 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.9 | 87.5 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array method: transpose | 3 elements | 183.5 | 164.5 | 1.12× faster |
| Array method: reshape | 1,024 elements | 167.0 | 148.6 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,409.0 | 1,242.2 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,229.9 | 1,082.4 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,473.5 | 53,052.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.5 | 123.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 193.0 | 164.0 | 1.18× faster |
| empty | 1,024 elements | 142.7 | 119.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 246.5 | 205.0 | 1.20× faster |
| zeros | 1,024 elements | 210.3 | 173.8 | 1.21× faster |
| Array method: ravel | 3 elements | 112.1 | 91.8 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 117.6 | 91.5 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| minimum | 1,024 elements | 429.2 | 331.5 | 1.29× faster |
| Array method: reshape | 3 elements | 167.3 | 128.1 | 1.31× faster |
| integer floor divide | 1,024 elements, int64 | 1,288.3 | 984.4 | 1.31× faster |
| nvarray | 3 elements | 130.4 | 99.0 | 1.32× faster |
| nvarray | 1,024 elements | 203.7 | 154.2 | 1.32× faster |
| operator.floordiv | 1,024 elements | 1,233.9 | 932.9 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.4 | 1,020.2 | 1.32× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| divide | 1,024 elements | 455.5 | 337.0 | 1.35× faster |
| true divide | 1,024 elements | 462.8 | 341.3 | 1.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,500.0 | 9,940.0 | 1.36× faster |
| maximum | 1,024 elements | 453.8 | 333.9 | 1.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 610.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,030.0 | 9,410.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,185.0 | 9,510.0 | 1.39× faster |
| atleast 1d | 3 elements | 216.5 | 155.5 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| random.seed | seed value | 1,334.5 | 951.5 | 1.40× faster |
| count nonzero | 1,024 elements | 510.5 | 363.5 | 1.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 850.0 | 600.0 | 1.42× faster |
| zeros | 3 elements | 135.8 | 95.7 | 1.42× faster |
| add | 1,024 elements | 454.0 | 319.2 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,455.0 | 5,240.0 | 1.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 830.0 | 580.0 | 1.43× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 510.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,950.0 | 6,950.0 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 620.0 | 1.44× faster |
| empty | 3 elements | 126.1 | 87.8 | 1.44× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,200.0 | 835.0 | 1.44× faster |
| multiply | 1,024 elements | 430.3 | 298.8 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| atleast 1d | 1,024 elements | 215.5 | 149.0 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| Arguments: transpose axes | 8 × 3, float64 | 435.0 | 300.0 | 1.45× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 240.0 | 1.46× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,580.0 | 2,440.0 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 470.0 | 1.47× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,510.0 | 1.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,300.0 | 7,000.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,912.6 | 1,976.1 | 1.47× faster |
| integer greater | 1,024 elements, int64 | 401.3 | 272.0 | 1.48× faster |
| logical xor | 1,024 elements | 888.3 | 601.7 | 1.48× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 920.0 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| random.rand | 1,024 elements | 3,797.0 | 2,531.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 330.0 | 220.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| flip | 1,024 elements | 343.5 | 229.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 2,024.4 | 1,348.2 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,320.0 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,910.4 | 1,268.3 | 1.51× faster |
| isinf | 1,024 elements | 365.0 | 242.0 | 1.51× faster |
| isnan | 1,024 elements | 367.0 | 243.0 | 1.51× faster |
| flip | 3 elements | 347.0 | 229.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 795.0 | 520.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| pow | 3 elements | 265.7 | 173.0 | 1.54× faster |
| sqrt | 1,024 elements | 610.6 | 397.3 | 1.54× faster |
| Arguments: bincount weights | 8 elements | 415.0 | 270.0 | 1.54× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,150.0 | 4,650.0 | 1.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| mod | 3 elements | 264.9 | 172.1 | 1.54× faster |
| pow | 1,024 elements | 6,827.3 | 4,429.9 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: round | 512 × 3, float64 | 945.0 | 610.0 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.1 | 3,750.0 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 10,000.0 | 1.55× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| greater | 1,024 elements | 406.5 | 262.2 | 1.55× faster |
| arctan | 1,024 elements | 3,406.0 | 2,195.5 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 405.5 | 260.9 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 3,740.0 | 1.56× faster |
| add | 3 elements | 244.4 | 156.9 | 1.56× faster |
| remainder | 3 elements | 255.8 | 164.2 | 1.56× faster |
| float64 | scalar 3 | 124.0 | 79.5 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 403.8 | 258.3 | 1.56× faster |
| integer less | 1,024 elements, int64 | 401.7 | 256.9 | 1.56× faster |
| radians | 3 elements | 214.3 | 137.0 | 1.56× faster |
| integer operator.less | 1,024 elements, int64 | 436.5 | 278.7 | 1.57× faster |
| Array method: astype | 1,024 elements | 461.4 | 294.4 | 1.57× faster |
| greater equal | 1,024 elements | 406.5 | 259.0 | 1.57× faster |
| array | 3 elements | 227.9 | 145.2 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.5 | 700.0 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 645.0 | 410.0 | 1.57× faster |
| integer operator.equal | 1,024 elements, int64 | 428.9 | 272.1 | 1.58× faster |
| less equal | 1,024 elements | 411.8 | 261.1 | 1.58× faster |
| Array method: copy | 3 elements | 168.7 | 106.7 | 1.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| var | 1,024 elements | 5,512.0 | 3,475.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| iterable | 3 elements | 112.0 | 70.5 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 195.0 | 1.59× faster |
| degrees | 3 elements | 219.4 | 138.0 | 1.59× faster |
| indices | 32 × 32 | 2,306.5 | 1,448.0 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 590.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 411.3 | 257.9 | 1.59× faster |
| iterable | 1,024 elements | 111.0 | 69.5 | 1.60× faster |
| rad2deg | 3 elements | 217.9 | 136.4 | 1.60× faster |
| Array method: flatten | 3 elements | 174.5 | 109.2 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| power | 3 elements | 270.9 | 168.9 | 1.60× faster |
| Array method: all | 1,024 elements | 781.2 | 486.9 | 1.60× faster |
| Array method: copy | 1,024 elements | 321.0 | 199.1 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,200.0 | 1.61× faster |
| subtract | 3 elements | 245.5 | 152.1 | 1.61× faster |
| integer operator.subtract | 1,024 elements, int64 | 508.2 | 314.0 | 1.62× faster |
| power | 1,024 elements | 7,161.8 | 4,424.6 | 1.62× faster |
| less | 1,024 elements | 426.4 | 263.3 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.8 | 262.9 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 423.0 | 260.4 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,400.0 | 860.0 | 1.63× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 355.0 | 1.63× faster |
| deg2rad | 3 elements | 225.3 | 137.8 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| var | 3 elements | 4,823.5 | 2,940.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 649.1 | 394.9 | 1.64× faster |
| fmin | 1,024 elements | 454.0 | 276.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| floor divide | 1,024 elements | 5,076.6 | 3,081.7 | 1.65× faster |
| equal | 1,024 elements | 426.4 | 258.1 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,500.0 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,225.0 | 3,155.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| multiply | 3 elements | 250.1 | 150.1 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 456.2 | 273.6 | 1.67× faster |
| fmax | 1,024 elements | 453.5 | 271.0 | 1.67× faster |
| where(condition): 2d | 8 × 2 | 520.0 | 310.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 560.0 | 1.68× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,395.0 | 9,165.0 | 1.68× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| bincount | 3 elements | 247.5 | 147.0 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 491.3 | 291.2 | 1.69× faster |
| integer subtract | 1,024 elements, int64 | 530.7 | 314.2 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| operator.xor | 1,024 elements | 496.9 | 293.9 | 1.69× faster |
| frombuffer.writable | 3 elements | 183.5 | 108.5 | 1.69× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 108.5 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| sin out | 8 elements | 330.0 | 195.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 644.2 | 379.9 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 495.0 | 1.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 493.7 | 290.9 | 1.70× faster |
| not equal | 1,024 elements | 448.1 | 263.8 | 1.70× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 217.0 | 127.7 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| Arguments: astype dtype | 8 × 3, float64 | 255.0 | 150.0 | 1.70× faster |
| arcsin | 1,024 elements | 4,050.5 | 2,382.5 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| arcsinh | 1,024 elements | 6,920.5 | 4,045.0 | 1.71× faster |
| square | 1,024 elements | 385.0 | 225.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| around.decimals | 1,024 elements | 2,166.5 | 1,261.0 | 1.72× faster |
| signbit | 1,024 elements | 328.0 | 190.5 | 1.72× faster |
| Output reuse: floor | 512 × 3, float64 | 465.0 | 270.0 | 1.72× faster |
| isfinite | 1,024 elements | 354.0 | 205.5 | 1.72× faster |
| bitwise xor | 1,024 elements | 495.8 | 287.7 | 1.72× faster |
| fabs | 3 elements | 233.0 | 135.0 | 1.73× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.8 | 153.6 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| integer minimum | 1,024 elements, int64 | 425.3 | 245.5 | 1.73× faster |
| true divide | 3 elements | 238.4 | 137.3 | 1.74× faster |
| logical and | 1,024 elements | 792.9 | 456.2 | 1.74× faster |
| take | 1,024 elements | 1,347.0 | 774.5 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 1,130.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,500.0 | 1.75× faster |
| round.decimals | 1,024 elements | 2,225.0 | 1,274.5 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,600.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,674.3 | 1,526.7 | 1.75× faster |
| fmin.different | 1,024 elements | 421.5 | 240.5 | 1.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,000.0 | 1.76× faster |
| Array method: flatten | 1,024 elements | 351.4 | 199.5 | 1.76× faster |
| bitwise and | 1,024 elements | 516.9 | 293.4 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,280.0 | 4,130.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,900.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,900.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| 3D vector addition | pre-existing rows | 268.3 | 152.1 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| logical or | 1,024 elements | 753.6 | 426.4 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| integer add | 3 elements, int64 | 242.4 | 136.9 | 1.77× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.6 | 150.0 | 1.77× faster |
| 2D vector addition | pre-existing rows | 268.1 | 151.1 | 1.77× faster |
| 2D vector subtraction | pre-existing rows | 265.9 | 149.6 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Arguments: tobytes order | 8 × 3, float64 | 285.0 | 160.0 | 1.78× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 230.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: maximum | 512 × 3, float64 | 875.0 | 490.0 | 1.79× faster |
| copysign | 3 elements | 257.5 | 144.0 | 1.79× faster |
| integer add | 1,024 elements, int64 | 471.8 | 263.8 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 464.5 | 259.7 | 1.79× faster |
| 3D vector subtraction | pre-existing rows | 269.3 | 150.5 | 1.79× faster |
| trunc | 3 elements | 240.0 | 134.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| Array method: max | 1,024 elements | 443.4 | 247.1 | 1.79× faster |
| floor divide | 3 elements | 267.8 | 149.1 | 1.80× faster |
| rint | 1,024 elements | 377.5 | 210.0 | 1.80× faster |
| integer not equal | 1,024 elements, int64 | 467.1 | 259.6 | 1.80× faster |
| bitwise or | 1,024 elements | 518.9 | 288.3 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| concatenate | 1,024 elements | 722.5 | 400.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 447.0 | 246.3 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,480.1 | 2,465.5 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 330.0 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 290.0 | 1.83× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 290.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 990.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,875.0 | 1,020.0 | 1.84× faster |
| empty like | 3 elements | 219.0 | 119.0 | 1.84× faster |
| fmax | 3 elements | 268.0 | 145.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 3,540.0 | 1.84× faster |
| Array method: astype | 3 elements | 221.2 | 119.9 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| square | 3 elements | 241.0 | 130.5 | 1.85× faster |
| subtract | 1,024 elements | 433.1 | 234.4 | 1.85× faster |
| ndim | 3 elements | 159.0 | 86.0 | 1.85× faster |
| ndim | 1,024 elements | 159.0 | 86.0 | 1.85× faster |
| operator.divmod | 3 elements | 590.4 | 319.2 | 1.85× faster |
| Output reuse: expm1 | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,700.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 480.0 | 1.85× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 575.0 | 310.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 5,970.0 | 1.86× faster |
| atleast 2d | 3 elements | 398.5 | 214.5 | 1.86× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 285.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| divide | 3 elements | 239.2 | 128.1 | 1.87× faster |
| integer multiply | 3 elements, int64 | 242.7 | 129.9 | 1.87× faster |
| trunc | 1,024 elements | 390.5 | 209.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,150.0 | 1,150.0 | 1.87× faster |
| fmin | 3 elements | 270.5 | 144.5 | 1.87× faster |
| sinh | 3 elements | 252.0 | 134.5 | 1.87× faster |
| integer divmod | 3 elements, int64 | 570.9 | 304.7 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| integer subtract | 3 elements, int64 | 241.6 | 128.8 | 1.88× faster |
| integer negative | 1,024 elements, int64 | 362.9 | 193.4 | 1.88× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 6,500.0 | 1.88× faster |
| arcsinh | 3 elements | 253.5 | 135.0 | 1.88× faster |
| rint | 3 elements | 232.0 | 123.5 | 1.88× faster |
| random.uniform | 1,024 elements | 4,795.0 | 2,550.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| Array method: min | 1,024 elements | 446.0 | 236.8 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,150.0 | 1.88× faster |
| arctan2 | 3 elements | 270.3 | 143.4 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,640.0 | 870.0 | 1.89× faster |
| integer floor divide | 3 elements, int64 | 243.2 | 129.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| abs | 1,024 elements | 385.1 | 203.1 | 1.90× faster |
| isfinite | 3 elements | 239.0 | 126.0 | 1.90× faster |
| atleast 2d | 1,024 elements | 397.5 | 209.5 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| logical xor | 3 elements | 259.8 | 136.5 | 1.90× faster |
| unique: return counts | 512 elements | 7,280.0 | 3,820.0 | 1.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,300.0 | 5,400.0 | 1.91× faster |
| exp | 1,024 elements | 3,150.0 | 1,650.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 670.0 | 1.91× faster |
| logical or | 3 elements | 260.4 | 136.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| logical not | 1,024 elements | 674.2 | 350.3 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,492.3 | 774.8 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,300.0 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 430.0 | 1.93× faster |
| integer operator.add | 1,024 elements, int64 | 512.2 | 265.2 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| sqrt out | 8 elements | 310.0 | 160.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,242.2 | 640.8 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 335.0 | 1.94× faster |
| bitwise or | 3 elements | 243.6 | 125.5 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,239.9 | 638.3 | 1.94× faster |
| negative | 1,024 elements | 371.4 | 191.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 5,700.0 | 1.95× faster |
| right shift | 3 elements | 245.0 | 125.7 | 1.95× faster |
| absolute | 1,024 elements | 394.7 | 202.3 | 1.95× faster |
| fromiter | 3 elements | 431.0 | 220.0 | 1.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,150.0 | 6,700.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,700.0 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,528.2 | 777.9 | 1.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,253.2 | 637.3 | 1.97× faster |
| sign | 1,024 elements | 710.0 | 361.0 | 1.97× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| arcsin | 3 elements | 243.5 | 123.5 | 1.97× faster |
| Output reuse: cos | 8 × 3, float64 | 375.0 | 190.0 | 1.97× faster |
| minimum | 3 elements | 247.2 | 124.8 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 5,600.0 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,365.0 | 4,220.0 | 1.98× faster |
| maximum | 3 elements | 247.4 | 124.8 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,700.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,900.0 | 1.98× faster |
| integer operator.add | 3 elements, int64 | 267.3 | 134.7 | 1.98× faster |
| log10 | 3 elements | 246.5 | 124.0 | 1.99× faster |
| logical and | 3 elements | 248.5 | 125.0 | 1.99× faster |
| hypot | 3 elements | 250.3 | 125.9 | 1.99× faster |
| Output reuse: fmax | 512 × 3, float64 | 875.0 | 440.0 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.0 | 5,600.0 | 1.99× faster |
| log1p | 1,024 elements | 4,984.0 | 2,493.5 | 2.00× faster |
| integer operator.negative | 1,024 elements, int64 | 383.1 | 191.6 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 4,118.3 | 2,059.4 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,450.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| signbit | 3 elements | 233.0 | 116.5 | 2.00× faster |
| log1p | 3 elements | 247.5 | 123.5 | 2.00× faster |
| expm1 | 3 elements | 243.0 | 121.0 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,570.2 | 781.0 | 2.01× faster |
| integer pow | 3 elements, int64 | 241.3 | 120.0 | 2.01× faster |
| floor | 1,024 elements | 379.9 | 188.8 | 2.01× faster |
| integer operator.subtract | 3 elements, int64 | 269.2 | 133.6 | 2.01× faster |
| where(condition): 1d | 512 elements | 1,210.0 | 600.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,800.0 | 2.02× faster |
| cos | 3 elements | 228.4 | 113.0 | 2.02× faster |
| left shift | 3 elements | 259.2 | 128.2 | 2.02× faster |
| frombuffer | 3 elements | 219.5 | 108.5 | 2.02× faster |
| copy | 1,024 elements | 465.0 | 229.5 | 2.03× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| arctan | 3 elements | 241.0 | 118.5 | 2.03× faster |
| bitwise xor | 3 elements | 240.7 | 118.3 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,320.0 | 1,140.0 | 2.04× faster |
| integer power | 3 elements, int64 | 243.7 | 119.7 | 2.04× faster |
| tan | 3 elements | 219.2 | 107.6 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| integer remainder | 3 elements, int64 | 240.9 | 118.1 | 2.04× faster |
| less equal | 3 elements | 250.0 | 122.3 | 2.04× faster |
| diagonal | 1 × 3 | 519.0 | 253.5 | 2.05× faster |
| sin | 3 elements | 220.0 | 107.4 | 2.05× faster |
| integer operator.multiply | 3 elements, int64 | 266.0 | 129.8 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 382.5 | 186.5 | 2.05× faster |
| frombuffer | 1,024 elements | 220.5 | 107.5 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| isnan | 3 elements | 240.5 | 117.0 | 2.06× faster |
| log | 3 elements | 240.5 | 117.0 | 2.06× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,355.0 | 2.06× faster |
| fmin.different | 3 elements | 240.5 | 116.5 | 2.06× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| integer less | 3 elements, int64 | 243.0 | 117.7 | 2.06× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| isinf | 3 elements | 244.0 | 118.0 | 2.07× faster |
| log2 | 3 elements | 243.0 | 117.5 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| integer less equal | 3 elements, int64 | 256.6 | 123.9 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 510.0 | 2.08× faster |
| bitwise and | 3 elements | 259.3 | 124.7 | 2.08× faster |
| integer greater | 3 elements, int64 | 242.5 | 116.6 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| Output reuse: less | 512 × 3, float64 | 645.0 | 310.0 | 2.08× faster |
| exp | 3 elements | 241.5 | 116.0 | 2.08× faster |
| ceil | 1,024 elements | 375.6 | 180.3 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| tan | 1,024 elements | 4,360.4 | 2,091.2 | 2.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| diagonal | 32 × 32 | 526.0 | 251.5 | 2.09× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| integer not equal | 3 elements, int64 | 244.0 | 116.4 | 2.10× faster |
| operator.right shift | 3 elements | 267.7 | 127.7 | 2.10× faster |
| concatenate | 3 elements | 422.5 | 201.5 | 2.10× faster |
| bitwise invert | 3 elements | 215.9 | 102.9 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,100.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| integer equal | 3 elements, int64 | 246.3 | 117.1 | 2.10× faster |
| Output reuse: negative | 8 × 3, float64 | 295.0 | 140.0 | 2.11× faster |
| Output reuse: isfinite | 8 × 3, float64 | 295.0 | 140.0 | 2.11× faster |
| integer absolute | 3 elements, int64 | 215.8 | 102.4 | 2.11× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,760.0 | 3,680.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| integer minimum | 3 elements, int64 | 241.6 | 114.0 | 2.12× faster |
| expm1 | 1,024 elements | 3,853.5 | 1,818.0 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 750.0 | 2.12× faster |
| right shift | 1,024 elements | 556.5 | 262.3 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 5,400.0 | 2.13× faster |
| Output reuse: invert | 512 × 3, int64 | 575.0 | 270.0 | 2.13× faster |
| Output reuse: power | 512 × 3, float64 | 10,230.0 | 4,800.0 | 2.13× faster |
| integer mod | 3 elements, int64 | 264.6 | 124.0 | 2.13× faster |
| less | 3 elements | 257.2 | 120.5 | 2.13× faster |
| integer greater equal | 3 elements, int64 | 255.7 | 119.6 | 2.14× faster |
| greater equal | 3 elements | 261.8 | 122.3 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| empty like | 1,024 elements | 247.5 | 115.5 | 2.14× faster |
| isscalar | 1,024 elements | 528.5 | 246.5 | 2.14× faster |
| integer maximum | 3 elements, int64 | 241.8 | 112.4 | 2.15× faster |
| arccos | 3 elements | 232.7 | 108.1 | 2.15× faster |
| integer negative | 3 elements, int64 | 215.3 | 100.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 263.2 | 122.2 | 2.15× faster |
| equal | 3 elements | 248.9 | 115.5 | 2.15× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 109.0 | 2.16× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 271.7 | 125.9 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,250.0 | 2.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,450.0 | 5,300.0 | 2.16× faster |
| left shift | 1,024 elements | 519.7 | 240.5 | 2.16× faster |
| integer positive | 3 elements, int64 | 217.5 | 100.4 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| bitwise not | 3 elements | 217.8 | 100.5 | 2.17× faster |
| not equal | 3 elements | 250.6 | 115.6 | 2.17× faster |
| sqrt | 3 elements | 212.5 | 98.0 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 271.7 | 125.3 | 2.17× faster |
| size | 3 elements | 198.5 | 91.5 | 2.17× faster |
| size | 1,024 elements | 198.5 | 91.5 | 2.17× faster |
| greater | 3 elements | 250.9 | 115.3 | 2.18× faster |
| Output reuse: tan | 512 × 3, float64 | 6,770.0 | 3,110.0 | 2.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,310.0 | 2.18× faster |
| copy | 3 elements | 307.0 | 140.5 | 2.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,750.0 | 800.0 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.0 | 320.0 | 2.19× faster |
| positive | 3 elements | 219.9 | 100.4 | 2.19× faster |
| sign | 3 elements | 222.5 | 101.5 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,140.0 | 520.0 | 2.19× faster |
| 3D vector absolute value | pre-existing rows | 219.2 | 99.7 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| abs | 3 elements | 222.0 | 100.9 | 2.20× faster |
| isscalar | 3 elements | 531.5 | 241.5 | 2.20× faster |
| operator.floordiv | 3 elements | 277.5 | 125.9 | 2.20× faster |
| integer abs | 3 elements, int64 | 215.3 | 97.6 | 2.21× faster |
| logical not | 3 elements | 220.9 | 99.9 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 5,600.0 | 2.21× faster |
| column stack | 1,024 elements | 1,742.0 | 786.0 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,530.0 | 690.0 | 2.22× faster |
| integer positive | 1,024 elements, int64 | 438.0 | 197.2 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,400.0 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 450.0 | 2.22× faster |
| operator.left shift | 1,024 elements | 526.9 | 236.8 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,800.0 | 5,300.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,800.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 261.1 | 116.9 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,500.0 | 2.24× faster |
| invert | 3 elements | 224.6 | 100.2 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 6,300.0 | 2.25× faster |
| interp.periodic | 1,024 elements | 24,590.0 | 10,945.5 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| operator.xor | 3 elements | 265.9 | 118.1 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 5,150.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,850.0 | 2.25× faster |
| 2D vector absolute value | pre-existing rows | 221.3 | 98.1 | 2.26× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.9 | 119.7 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,450.0 | 5,500.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,300.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 5,300.0 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.8 | 125.3 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 4,700.0 | 2.28× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 470.0 | 2.28× faster |
| hypot | 1,024 elements | 4,261.9 | 1,870.9 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 264.3 | 115.7 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| copysign | 1,024 elements | 702.0 | 307.0 | 2.29× faster |
| Array method: prod | 3 elements | 422.0 | 184.5 | 2.29× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,145.0 | 2,685.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,500.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 436.8 | 189.7 | 2.30× faster |
| operator.right shift | 1,024 elements | 592.4 | 256.8 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.0 | 5,050.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,500.0 | 2.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,400.0 | 3,200.0 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| negative | 3 elements | 218.9 | 94.6 | 2.31× faster |
| operator.left shift | 3 elements | 278.2 | 120.2 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 190.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,200.0 | 2.32× faster |
| arange | 3 elements | 270.2 | 116.5 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 441.6 | 190.1 | 2.32× faster |
| integer operator.equal | 3 elements, int64 | 269.7 | 115.9 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 450.0 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 267.6 | 114.5 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 8,700.0 | 2.34× faster |
| integer operator.not equal | 3 elements, int64 | 271.1 | 115.5 | 2.35× faster |
| Array method: max | 3 elements | 349.9 | 149.0 | 2.35× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,095.0 | 4,720.0 | 2.35× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| integer operator.positive | 3 elements, int64 | 236.3 | 100.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,100.0 | 2.37× faster |
| 3D vector unary plus | pre-existing rows | 235.3 | 99.4 | 2.37× faster |
| integer operator.less equal | 3 elements, int64 | 287.6 | 121.4 | 2.37× faster |
| arccos | 1,024 elements | 4,321.4 | 1,823.6 | 2.37× faster |
| 2D vector unary plus | pre-existing rows | 233.9 | 98.7 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 238.1 | 100.3 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| integer operator.greater equal | 3 elements, int64 | 275.3 | 115.9 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 455.6 | 191.5 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.negative | 3 elements, int64 | 238.7 | 100.0 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| vstack | 1,024 elements | 1,710.0 | 714.0 | 2.39× faster |
| result type | 1,024 elements | 167.2 | 69.8 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.absolute | 3 elements, int64 | 238.2 | 99.2 | 2.40× faster |
| bitwise not | 1,024 elements | 447.4 | 186.3 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 640.0 | 2.41× faster |
| result type | 3 elements | 168.7 | 70.0 | 2.41× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,755.0 | 3,215.0 | 2.41× faster |
| bitwise invert | 1,024 elements | 472.0 | 195.6 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| ceil | 3 elements | 221.2 | 91.4 | 2.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 4,750.0 | 2.43× faster |
| divmod | 1,024 elements | 5,267.7 | 2,165.9 | 2.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,100.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,270.0 | 520.0 | 2.44× faster |
| Output reuse: cos | 512 × 3, float64 | 5,840.0 | 2,390.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,200.0 | 2.45× faster |
| Output reuse: round | 8 × 3, float64 | 785.0 | 320.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,550.0 | 4,300.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Array method: min | 3 elements | 366.9 | 149.4 | 2.46× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 175.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| absolute | 3 elements | 232.7 | 94.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,100.0 | 2.46× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| searchsorted | 1,024 elements | 9,187.5 | 3,723.5 | 2.47× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,160.0 | 470.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,430.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,150.0 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 467.6 | 188.6 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,950.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.5 | 3,900.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,450.0 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 3,900.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| repeat | 1,024 elements | 1,866.5 | 745.5 | 2.50× faster |
| floor | 3 elements | 229.6 | 91.6 | 2.51× faster |
| reshape | 1,024 elements | 509.5 | 202.5 | 2.52× faster |
| 2D vector negation | pre-existing rows | 238.4 | 94.5 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 480.9 | 190.6 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,000.0 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 505.0 | 200.0 | 2.52× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,650.0 | 4,200.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,100.0 | 2.54× faster |
| column stack | 3 elements | 1,110.0 | 437.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 3D vector negation | pre-existing rows | 237.6 | 93.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| invert | 1,024 elements | 473.1 | 185.1 | 2.56× faster |
| log | 1,024 elements | 3,656.0 | 1,430.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 175.0 | 2.57× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,300.0 | 2.58× faster |
| log2 | 1,024 elements | 3,657.5 | 1,416.5 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| bool | scalar 3 | 185.0 | 71.5 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,375.0 | 1,690.0 | 2.59× faster |
| unravel index | 3 elements | 511.5 | 197.5 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 805.0 | 310.0 | 2.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,625.0 | 1,395.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| bool | scalar 1,024 | 185.0 | 71.0 | 2.61× faster |
| Arguments: tobytes order | 512 × 3, float64 | 860.0 | 330.0 | 2.61× faster |
| shape | 3 elements | 182.5 | 70.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| unravel index | 1,024 elements | 1,811.5 | 694.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 425.0 | 2.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,675.0 | 640.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,190.0 | 835.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 860.0 | 2.63× faster |
| sinh | 1,024 elements | 6,434.5 | 2,445.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 690.0 | 2.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,320.0 | 500.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,400.0 | 2,800.0 | 2.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| nonzero | 3 elements | 411.0 | 155.5 | 2.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 820.0 | 2.65× faster |
| arctan2 | 1,024 elements | 8,383.7 | 3,164.7 | 2.65× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| diag | 32 elements | 942.5 | 354.5 | 2.66× faster |
| shape | 1,024 elements | 183.5 | 69.0 | 2.66× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 2,090.0 | 2.66× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 6,200.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 690.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,400.0 | 2.68× faster |
| ones | 1,024 elements | 789.2 | 294.5 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,615.0 | 2,095.0 | 2.68× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 470.0 | 2.68× faster |
| array equiv | 1,024 elements | 1,272.5 | 473.5 | 2.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,955.0 | 1,460.0 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,520.0 | 930.0 | 2.71× faster |
| cos | 1,024 elements | 4,423.4 | 1,632.4 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,400.0 | 2.71× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,020.0 | 2.72× faster |
| Array method: any | 3 elements | 710.0 | 261.0 | 2.72× faster |
| array equal | 1,024 elements | 1,066.0 | 391.5 | 2.72× faster |
| stack | 1,024 elements | 1,813.1 | 665.7 | 2.72× faster |
| round.decimals | 3 elements | 1,614.0 | 592.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,200.0 | 2.74× faster |
| sin out | 512 elements | 2,360.0 | 860.0 | 2.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 298.5 | 108.5 | 2.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 820.0 | 2.76× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 290.0 | 2.76× faster |
| Output reuse: arccos | 512 × 3, float64 | 7,450.0 | 2,700.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,600.0 | 2.76× faster |
| vstack | 3 elements | 1,311.5 | 474.5 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 7,465.0 | 2,700.0 | 2.76× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 4,550.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| sin | 1,024 elements | 3,967.2 | 1,429.6 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,110.0 | 760.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,050.0 | 4,700.0 | 2.78× faster |
| divmod | 3 elements | 574.8 | 207.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 374.1 | 134.1 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| around.decimals | 3 elements | 1,639.0 | 585.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,350.0 | 4,400.0 | 2.81× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,350.0 | 2.81× faster |
| full | 1,024 elements | 802.5 | 284.5 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,850.0 | 4,200.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,950.0 | 6,360.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| count nonzero | 3 elements | 224.5 | 79.5 | 2.82× faster |
| eye | 32 × 32 | 1,047.5 | 370.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| outer | 1,024 elements | 6,421.0 | 2,264.0 | 2.84× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 155.0 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,700.0 | 4,100.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| nanmax | 1,024 elements, finite/NaN | 1,768.5 | 615.5 | 2.87× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,250.0 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.0 | 3,560.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 2,150.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| all | 1,024 elements | 1,322.1 | 457.4 | 2.89× faster |
| reshape | 3 elements | 535.0 | 185.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,350.0 | 2.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,350.0 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| transpose | 16 × 64 | 311.0 | 107.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,120.0 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: sum | 512 × 3, float64 | 4,995.0 | 1,710.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.5 | 650.0 | 2.92× faster |
| transpose | 1 × 3 | 313.0 | 107.0 | 2.93× faster |
| Arguments: interp period | 512 elements | 9,450.0 | 3,230.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| full like | 1,024 elements | 928.5 | 316.5 | 2.93× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,150.0 | 730.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 5,250.0 | 2.95× faster |
| normalize | 1,024 elements | 2,008.5 | 676.8 | 2.97× faster |
| Array protocol: iter | 3 int64 elements | 462.7 | 154.7 | 2.99× faster |
| nanmin | 1,024 elements, finite/NaN | 1,832.5 | 612.5 | 2.99× faster |
| array equiv | 3 elements | 1,023.5 | 342.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,250.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| arange | 1,024 elements | 626.5 | 207.2 | 3.02× faster |
| isneginf | 1,024 elements | 1,071.5 | 353.5 | 3.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 600.0 | 3.03× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 280.0 | 3.04× faster |
| diag | 3 elements | 790.0 | 260.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,250.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| int64 | scalar 1,024 | 212.5 | 69.5 | 3.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,145.0 | 700.0 | 3.06× faster |
| eye | 2 × 2 | 792.5 | 258.5 | 3.07× faster |
| squeeze | 1 × 3 | 230.0 | 75.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 280.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 14,995.0 | 4,880.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| int64 | scalar 3 | 215.5 | 70.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| intp | scalar 3 | 218.5 | 70.5 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,490.0 | 480.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Array method: sum | 1,024 elements | 526.9 | 169.0 | 3.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 5,000.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,900.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 460.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| matmul | 3 elements | 469.9 | 149.7 | 3.14× faster |
| Output reuse: stack | 8 × 3, float64 | 1,760.0 | 560.0 | 3.14× faster |
| intp | scalar 1,024 | 220.0 | 70.0 | 3.14× faster |
| sort | 3 elements, non-monotonic | 570.0 | 181.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| stack | 3 elements | 1,318.4 | 418.2 | 3.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,150.0 | 4,800.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| positive | 1,024 elements | 610.3 | 192.4 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| random.randint | 1,024 elements | 8,784.5 | 2,752.5 | 3.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,115.0 | 4,735.0 | 3.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 670.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,000.0 | 2,500.0 | 3.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 650.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,700.0 | 3.21× faster |
| cumprod | 1,024 elements | 4,472.9 | 1,390.6 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 4,800.0 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 492.1 | 152.8 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| random.rand | 3 elements | 413.0 | 128.0 | 3.23× faster |
| array equal | 3 elements | 842.5 | 261.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,020.0 | 625.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,600.0 | 3.24× faster |
| Arguments: std correction | 512 × 3, float64 | 15,230.0 | 4,700.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 18,527.0 | 5,712.1 | 3.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 380.0 | 3.26× faster |
| argmax | 1,024 elements | 1,056.0 | 323.5 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 3,450.0 | 1,055.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| trace | 32 × 32 | 765.0 | 233.5 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.5 | 900.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| Array method: prod | 1,024 elements | 1,664.0 | 505.5 | 3.29× faster |
| integer remainder | 1,024 elements, int64 | 1,630.8 | 495.2 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,060.0 | 320.0 | 3.31× faster |
| ix  | 3 elements | 1,755.6 | 528.5 | 3.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 519.9 | 156.5 | 3.32× faster |
| fliplr | 1,024 elements | 272.5 | 82.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 530.0 | 3.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,090.0 | 2,110.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,860.0 | 4,715.0 | 3.36× faster |
| fliplr | 3 elements | 276.0 | 82.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,665.6 | 493.0 | 3.38× faster |
| trace | 1 × 3 | 759.0 | 224.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 900.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.1 | 155.5 | 3.40× faster |
| Array method: sum | 3 elements | 361.0 | 106.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 504.7 | 147.7 | 3.42× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 650.0 | 190.0 | 3.42× faster |
| ix  | 1,024 elements | 1,760.6 | 513.7 | 3.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 995.0 | 290.0 | 3.43× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.0 | 147.7 | 3.44× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.0 | 147.1 | 3.44× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.2 | 147.4 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| remainder | 1,024 elements | 4,925.1 | 1,420.6 | 3.47× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| 3D vector addition | indexed row, tuple as left operand | 519.8 | 149.0 | 3.49× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,920.0 | 550.0 | 3.49× faster |
| integer mod | 1,024 elements, int64 | 1,714.6 | 489.9 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 540.0 | 3.50× faster |
| flatnonzero | 3 elements | 756.0 | 215.5 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.1 | 145.9 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,150.0 | 1,750.0 | 3.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 520.8 | 147.6 | 3.53× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 150.0 | 3.53× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 150.0 | 3.53× faster |
| nonzero | 1,024 elements | 2,278.5 | 643.5 | 3.54× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 1,960.0 | 3.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 290.0 | 3.55× faster |
| Array method: any | 1,024 elements | 881.0 | 248.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector addition | indexed row, tuple as right operand | 519.5 | 145.9 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.2 | 147.4 | 3.57× faster |
| log10 | 1,024 elements | 5,275.5 | 1,477.5 | 3.57× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.4 | 144.2 | 3.57× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,550.0 | 1,550.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D vector addition | existing row, tuple as left operand | 427.9 | 119.1 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| linspace: dtype=int64 | 512 samples | 4,140.0 | 1,150.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,160.0 | 600.0 | 3.60× faster |
| frombuffer.offset | 1,024 elements | 416.0 | 115.5 | 3.60× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,000.0 | 2,220.0 | 3.60× faster |
| broadcast arrays | 1,024 elements | 903.5 | 250.5 | 3.61× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.4 | 142.4 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| moveaxis | 1 × 3 | 2,016.5 | 552.5 | 3.65× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,200.0 | 4,700.0 | 3.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,830.0 | 500.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.9 | 115.4 | 3.67× faster |
| moveaxis | 16 × 64 | 2,037.0 | 554.5 | 3.67× faster |
| frombuffer.offset | 3 elements | 428.0 | 116.5 | 3.67× faster |
| linspace: retstep=True | 512 samples | 3,235.0 | 880.0 | 3.68× faster |
| identity | 32 × 32 | 1,431.0 | 389.0 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 545.4 | 148.2 | 3.68× faster |
| Output reuse: mean | 512 × 3, float64 | 6,330.0 | 1,720.0 | 3.68× faster |
| meshgrid | two 32-element vectors | 7,793.0 | 2,116.0 | 3.68× faster |
| mod | 1,024 elements | 5,140.6 | 1,395.4 | 3.68× faster |
| hstack | 1,024 elements | 1,438.6 | 390.5 | 3.68× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,720.0 | 1,280.0 | 3.69× faster |
| broadcast arrays | 3 elements | 924.0 | 250.0 | 3.70× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.7 | 120.2 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,785.1 | 1,020.0 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| diff | 1,024 elements | 1,620.5 | 436.0 | 3.72× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| where | 3 elements | 499.7 | 133.0 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| integer true divide | 3 elements, int64 | 521.2 | 138.1 | 3.77× faster |
| deg2rad | 1,024 elements | 1,188.8 | 314.9 | 3.78× faster |
| vecdot | 3 elements | 413.5 | 109.5 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| flatnonzero | 1,024 elements | 2,667.5 | 704.5 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.5 | 118.4 | 3.79× faster |
| integer operator.matmul | 3 elements, int64 | 480.6 | 126.6 | 3.80× faster |
| linalg.norm | 1,024 elements | 1,202.8 | 316.6 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| radians | 1,024 elements | 1,191.0 | 313.0 | 3.81× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| fromiter | 1,024 elements | 13,656.0 | 3,581.5 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 537.5 | 140.9 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 330.0 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 429.7 | 112.5 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 428.4 | 111.9 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,225.0 | 580.0 | 3.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 650.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| broadcast shapes | 3 elements | 897.5 | 233.0 | 3.85× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.7 | 114.6 | 3.85× faster |
| where | 1,024 elements | 1,116.9 | 289.4 | 3.86× faster |
| integer divide | 3 elements, int64 | 536.9 | 139.0 | 3.86× faster |
| isposinf | 1,024 elements | 1,365.5 | 353.5 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 1,100.0 | 3.86× faster |
| diff | 3 elements | 1,365.0 | 352.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| squared distance | 1,024 elements | 1,298.0 | 334.5 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector addition | existing row, tuple as right operand | 432.5 | 111.1 | 3.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 950.0 | 3.89× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.1 | 112.2 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,310.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,755.0 | 450.0 | 3.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 433.2 | 111.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| ravel multi index | 3 elements | 635.5 | 162.5 | 3.91× faster |
| 3D vector addition | existing row, tuple as left operand | 465.4 | 119.0 | 3.91× faster |
| matmul | 1,024 elements | 955.2 | 244.1 | 3.91× faster |
| broadcast shapes | 1,024 elements | 891.5 | 227.0 | 3.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.6 | 113.2 | 3.93× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| take | 3 elements | 669.0 | 169.0 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.3 | 113.2 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 443.9 | 111.7 | 3.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 360.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as right operand | 445.8 | 111.3 | 4.01× faster |
| Array method: all | 3 elements | 607.8 | 151.3 | 4.02× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 805.0 | 200.0 | 4.03× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 1,000.0 | 4.05× faster |
| ones like | 1,024 elements | 1,195.0 | 295.0 | 4.05× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 370.0 | 4.05× faster |
| rollaxis | 16 × 64 | 505.0 | 124.5 | 4.06× faster |
| rollaxis | 1 × 3 | 502.0 | 123.5 | 4.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,545.0 | 1,360.0 | 4.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,715.0 | 420.0 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,780.0 | 7,030.0 | 4.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,000.0 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 190.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 460.1 | 111.8 | 4.12× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,965.0 | 960.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 350.0 | 4.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,150.0 | 1,000.0 | 4.15× faster |
| integer operator.true divide | 3 elements, int64 | 565.5 | 136.0 | 4.16× faster |
| identity | 2 × 2 | 1,157.5 | 278.0 | 4.16× faster |
| Output reuse: var | 512 × 3, float64 | 14,495.0 | 3,470.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,385.0 | 6,985.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,427.5 | 1,051.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,010.0 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,850.0 | 4.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,550.0 | 600.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 670.0 | 4.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 540.0 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,300.0 | 4.31× faster |
| around | 1,024 elements | 897.0 | 208.0 | 4.31× faster |
| unique: return index | 512 elements | 8,570.0 | 1,980.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,941.0 | 5,288.0 | 4.34× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,150.0 | 955.0 | 4.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,695.0 | 3,380.0 | 4.35× faster |
| linspace: endpoint=False | 512 samples | 2,950.0 | 675.0 | 4.37× faster |
| ptp | 1,024 elements | 1,549.5 | 354.5 | 4.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,600.0 | 3,330.0 | 4.38× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,930.0 | 440.0 | 4.39× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.0 | 280.0 | 4.39× faster |
| zeros like: dtype=int | 8 elements | 835.0 | 190.0 | 4.39× faster |
| full like | 3 elements | 639.5 | 145.5 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| argwhere | 1,024 elements | 3,440.9 | 779.1 | 4.42× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 190.0 | 4.42× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 190.0 | 4.42× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,600.0 | 1,040.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| round | 1,024 elements | 843.3 | 190.2 | 4.43× faster |
| expand dims | 3 elements | 1,180.0 | 266.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.0 | 1,060.0 | 4.46× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,965.0 | 440.0 | 4.47× faster |
| Array protocol: iter | 1,024 int64 elements | 22,149.0 | 4,951.5 | 4.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=bool | 512 elements | 900.0 | 200.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,198.5 | 265.0 | 4.52× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,635.0 | 6,095.0 | 4.53× faster |
| Arguments: var correction | 512 × 3, float64 | 15,290.0 | 3,370.0 | 4.54× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 370.0 | 4.54× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 330.0 | 4.55× faster |
| clip | 1,024 elements | 1,707.2 | 373.5 | 4.57× faster |
| bincount | 1,024 elements | 1,246.5 | 272.5 | 4.57× faster |
| 2D vector dot product | pre-existing rows | 353.6 | 76.9 | 4.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,500.0 | 2,500.0 | 4.60× faster |
| operator.matmul | 3 elements | 446.0 | 96.5 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| vecdot | 1,024 elements | 843.0 | 182.0 | 4.63× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,365.0 | 510.0 | 4.64× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,500.0 | 4.64× faster |
| 2D vector cross product | pre-existing rows | 351.3 | 75.7 | 4.64× faster |
| 3D vector dot product | pre-existing rows | 360.8 | 77.5 | 4.66× faster |
| degrees | 1,024 elements | 1,198.4 | 257.3 | 4.66× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,170.0 | 1,110.0 | 4.66× faster |
| array split | 1,024 elements | 4,425.5 | 945.5 | 4.68× faster |
| interp | 3 elements | 550.5 | 117.0 | 4.71× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,640.0 | 6,080.0 | 4.71× faster |
| interp.unordered | 3 elements | 549.5 | 116.5 | 4.72× faster |
| rad2deg | 1,024 elements | 1,182.7 | 250.5 | 4.72× faster |
| interp | 1,024 elements | 3,291.5 | 695.5 | 4.73× faster |
| broadcast to | 3 elements | 1,621.0 | 342.5 | 4.73× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 990.0 | 4.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 520.0 | 4.75× faster |
| Output reuse: take | 512 × 3, float64 | 2,045.0 | 430.0 | 4.76× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,100.0 | 4.76× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 480.0 | 4.79× faster |
| array | 1,024 elements | 18,719.0 | 3,890.6 | 4.81× faster |
| full | 3 elements | 532.5 | 110.5 | 4.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 350.0 | 4.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 8,065.0 | 1,670.0 | 4.83× faster |
| meshgrid | two 3-element vectors | 7,145.5 | 1,473.5 | 4.85× faster |
| repeat | 3 elements | 638.5 | 131.5 | 4.86× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,730.0 | 970.0 | 4.88× faster |
| distance | 1,024 elements | 1,906.8 | 389.7 | 4.89× faster |
| array split | 3 elements | 3,824.5 | 779.5 | 4.91× faster |
| dot | 3 elements | 362.6 | 73.8 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| operator.matmul | 1,024 elements | 883.0 | 179.0 | 4.93× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,990.0 | 600.0 | 4.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 350.0 | 5.00× faster |
| inner | 3 elements | 458.0 | 91.5 | 5.01× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 205.0 | 5.02× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 205.0 | 5.02× faster |
| split | 3 elements | 4,327.0 | 861.0 | 5.03× faster |
| inner | 1,024 elements | 890.0 | 177.0 | 5.03× faster |
| split | 1,024 elements | 5,019.0 | 993.5 | 5.05× faster |
| Output reuse: prod | 512 × 3, float64 | 4,905.0 | 965.0 | 5.08× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.0 | 350.0 | 5.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,265.0 | 640.0 | 5.10× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 370.0 | 5.16× faster |
| Array method: mean | 1,024 elements | 1,584.0 | 306.5 | 5.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 6,300.0 | 1,200.0 | 5.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,680.0 | 510.0 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,710.0 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| dot | 1,024 elements | 834.6 | 157.5 | 5.30× faster |
| linalg.det | 32 × 32 | 6,607.9 | 1,244.6 | 5.31× faster |
| amin | 1,024 elements | 1,045.1 | 196.1 | 5.33× faster |
| amax | 1,024 elements | 1,045.4 | 196.1 | 5.33× faster |
| hstack | 3 elements | 937.8 | 175.8 | 5.33× faster |
| determinant | 32 × 32 | 6,665.5 | 1,247.8 | 5.34× faster |
| std | 1,024 elements | 5,920.5 | 1,107.0 | 5.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,700.0 | 500.0 | 5.40× faster |
| 2D vector squared length | pre-existing rows | 397.3 | 72.7 | 5.46× faster |
| squared length | 3 elements | 395.1 | 72.0 | 5.49× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 280.0 | 5.50× faster |
| squared length | 1,024 elements | 867.0 | 156.3 | 5.55× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,080.0 | 1,270.0 | 5.57× faster |
| Array method: mean | 3 elements | 1,391.5 | 244.5 | 5.69× faster |
| prod | 1,024 elements | 2,540.5 | 446.0 | 5.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 170.0 | 5.71× faster |
| Arguments: unique options | 512 elements | 16,665.0 | 2,900.0 | 5.75× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.0 | 495.0 | 5.76× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,675.0 | 1,330.0 | 5.77× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| Output reuse: prod | 8 × 3, float64 | 1,275.0 | 220.0 | 5.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,245.7 | 214.2 | 5.82× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 170.0 | 5.82× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 170.0 | 5.82× faster |
| ones | 3 elements | 565.5 | 97.1 | 5.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,795.0 | 1,850.0 | 5.84× faster |
| argmin | 1,024 elements | 1,130.0 | 193.0 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,995.0 | 2,900.0 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,736.5 | 637.0 | 5.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| 3D vector squared length | pre-existing rows | 413.6 | 69.5 | 5.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,130.0 | 1,700.0 | 5.96× faster |
| Output reuse: isneginf | 8 × 3, float64 | 895.0 | 150.0 | 5.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,090.0 | 1,690.0 | 5.97× faster |
| Output reuse: amin | 512 × 3, float64 | 8,520.0 | 1,420.0 | 6.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 320.0 | 6.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 480.0 | 6.04× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| broadcast to | 1,024 elements | 2,125.0 | 347.5 | 6.12× faster |
| isclose | 1,024 elements | 10,697.5 | 1,744.5 | 6.13× faster |
| Output reuse: any | 8 × 3, float64 | 1,350.0 | 220.0 | 6.14× faster |
| zeros like | 1,024 elements | 933.4 | 151.2 | 6.17× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| diagflat | 32 elements | 2,588.5 | 418.5 | 6.19× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 210.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| unique: return index | 8 elements | 2,790.0 | 450.0 | 6.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,735.0 | 440.0 | 6.22× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,900.0 | 6.32× faster |
| linspace: dtype=int64 | 8 samples | 3,420.0 | 540.0 | 6.33× faster |
| Output reuse: take | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,730.0 | 270.0 | 6.41× faster |
| random.uniform | 3 elements | 1,073.0 | 167.0 | 6.43× faster |
| around | 3 elements | 739.5 | 114.0 | 6.49× faster |
| argmax | 3 elements | 762.5 | 117.0 | 6.52× faster |
| linspace: dtype=float64 | 8 samples | 3,000.0 | 460.0 | 6.52× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,870.0 | 440.0 | 6.52× faster |
| linspace | 1,024 elements | 3,174.7 | 485.9 | 6.53× faster |
| searchsorted | 3 elements | 634.0 | 97.0 | 6.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,450.0 | 1,280.0 | 6.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,550.0 | 1,900.0 | 6.61× faster |
| sum | 1,024 elements | 1,180.5 | 178.2 | 6.62× faster |
| argmin | 3 elements | 790.5 | 119.0 | 6.64× faster |
| linspace: retstep=True | 8 samples | 2,740.0 | 410.0 | 6.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,600.0 | 1,850.0 | 6.81× faster |
| linspace: dtype=bool | 8 samples | 3,210.0 | 470.0 | 6.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 16,085.0 | 2,340.0 | 6.87× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,080.0 | 1,020.0 | 6.94× faster |
| outer | 3 elements | 1,086.5 | 156.0 | 6.96× faster |
| allclose | 1,024 elements | 11,453.0 | 1,637.5 | 6.99× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,610.0 | 1,370.0 | 7.01× faster |
| isneginf | 3 elements | 811.0 | 115.5 | 7.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,665.0 | 3,645.0 | 7.04× faster |
| linspace: endpoint=False | 8 samples | 2,540.0 | 360.0 | 7.06× faster |
| round | 3 elements | 689.7 | 97.2 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| zeros like | 3 elements | 679.8 | 95.7 | 7.10× faster |
| tile | 1,024 elements | 2,234.5 | 314.0 | 7.12× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,910.0 | 1,810.0 | 7.13× faster |
| ones like | 3 elements | 855.0 | 119.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| argsort | 3 elements, non-monotonic | 893.5 | 124.0 | 7.21× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,370.0 | 190.0 | 7.21× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 240.0 | 7.25× faster |
| ptp | 3 elements | 1,360.0 | 186.5 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,775.0 | 240.0 | 7.40× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,690.0 | 3,460.0 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,650.0 | 1,700.0 | 7.44× faster |
| diagflat | 3 elements | 2,318.0 | 311.0 | 7.45× faster |
| Arguments: interp period | 8 elements | 6,080.0 | 810.0 | 7.51× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,315.0 | 440.0 | 7.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| any | 3 elements | 1,187.0 | 154.0 | 7.71× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,470.0 | 190.0 | 7.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 800.0 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,100.0 | 3,610.0 | 7.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,485.0 | 3,500.0 | 7.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,510.0 | 3,500.0 | 7.86× faster |
| prod | 3 elements | 991.0 | 125.0 | 7.93× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 140.0 | 7.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,945.0 | 3,620.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| nansum | 1,024 elements, finite/NaN | 4,423.5 | 548.5 | 8.06× faster |
| interp.unordered | 1,024 elements | 42,051.5 | 5,209.0 | 8.07× faster |
| cumprod | 3 elements | 960.3 | 118.7 | 8.09× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,460.0 | 180.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| cumsum | 3 elements | 1,045.5 | 128.0 | 8.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,435.0 | 3,470.0 | 8.19× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,470.0 | 3,450.0 | 8.25× faster |
| squared distance | 3 elements | 619.2 | 75.0 | 8.26× faster |
| 2D vector squared distance | pre-existing rows | 607.7 | 73.4 | 8.28× faster |
| 3D vector squared distance | pre-existing rows | 611.6 | 72.9 | 8.39× faster |
| amin | 3 elements | 917.9 | 108.1 | 8.49× faster |
| indices | 2 × 2 | 1,652.5 | 193.0 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| amax | 3 elements | 979.7 | 114.0 | 8.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,905.0 | 220.0 | 8.66× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| clip | 3 elements | 1,323.7 | 152.4 | 8.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| mean | 1,024 elements | 1,858.0 | 213.0 | 8.72× faster |
| isposinf | 3 elements | 1,034.5 | 118.5 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D vector length (norm) | pre-existing rows | 747.4 | 83.8 | 8.92× faster |
| sum | 3 elements | 1,013.7 | 112.2 | 9.03× faster |
| any | 1,024 elements | 1,397.0 | 153.5 | 9.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 190.0 | 9.21× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,465.0 | 265.0 | 9.30× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| roll | 1,024 elements | 4,562.0 | 486.0 | 9.39× faster |
| Output reuse: any | 512 × 3, float64 | 4,895.0 | 520.0 | 9.41× faster |
| 3D vector length (norm) | pre-existing rows | 750.1 | 79.6 | 9.42× faster |
| cross | 1,024 × 3 | 17,072.0 | 1,810.5 | 9.43× faster |
| 2D vector distance | pre-existing rows | 1,043.4 | 109.6 | 9.52× faster |
| fabs | 1,024 elements | 2,122.0 | 222.5 | 9.54× faster |
| 3D vector distance | pre-existing rows | 1,046.3 | 109.1 | 9.59× faster |
| interp.periodic | 3 elements | 5,658.0 | 578.5 | 9.78× faster |
| linalg.norm | 3 elements | 768.4 | 78.3 | 9.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 650.0 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,830.0 | 880.0 | 10.03× faster |
| all | 3 elements | 1,142.8 | 113.8 | 10.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 230.0 | 10.22× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,400.0 | 700.0 | 10.57× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.0 | 180.0 | 10.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| distance | 3 elements | 1,109.8 | 103.9 | 10.68× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,450.0 | 600.0 | 10.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,000.0 | 650.0 | 10.77× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,663.0 | 1,824.0 | 10.78× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,090.0 | 190.0 | 11.00× faster |
| mean | 3 elements | 1,650.0 | 150.0 | 11.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,822.0 | 1,793.5 | 11.05× faster |
| nansum | 3 elements, finite/NaN | 2,295.5 | 205.5 | 11.17× faster |
| linalg.det | 3 × 3 | 1,496.2 | 133.1 | 11.24× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 270.0 | 11.41× faster |
| determinant | 3 × 3 | 1,509.8 | 132.2 | 11.42× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,790.0 | 230.0 | 12.13× faster |
| Output reuse: var | 8 × 3, float64 | 5,220.0 | 430.0 | 12.14× faster |
| Output reuse: all | 512 × 3, float64 | 5,845.0 | 480.0 | 12.18× faster |
| Arguments: unique equal nan | 8 elements | 5,015.0 | 410.0 | 12.23× faster |
| linspace | 3 elements | 2,581.0 | 205.1 | 12.58× faster |
| normalize | 3 elements | 1,224.5 | 97.2 | 12.60× faster |
| 3D vector normalization | pre-existing rows | 1,172.5 | 92.8 | 12.63× faster |
| Output reuse: std | 8 × 3, float64 | 5,845.0 | 460.0 | 12.71× faster |
| argwhere | 3 elements | 1,529.1 | 119.4 | 12.81× faster |
| 2D vector normalization | pre-existing rows | 1,175.3 | 90.9 | 12.93× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,480.0 | 2,280.0 | 12.93× faster |
| unique: return counts | 8 elements | 5,330.0 | 410.0 | 13.00× faster |
| random.randint | 3 elements | 2,685.0 | 202.0 | 13.29× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,070.0 | 2,140.0 | 13.58× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,905.0 | 2,250.0 | 13.74× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,265.0 | 600.0 | 13.77× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,310.0 | 2,170.0 | 13.97× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,800.0 | 630.0 | 13.97× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,615.0 | 1,960.0 | 14.09× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,680.1 | 1,950.0 | 14.19× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,410.0 | 380.0 | 14.24× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,200.0 | 1,920.0 | 14.69× faster |
| roll | 3 elements | 4,204.5 | 285.5 | 14.73× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,455.1 | 1,920.0 | 14.82× faster |
| tile | 3 elements | 2,001.5 | 133.5 | 14.99× faster |
| nanmin | 3 elements, finite/NaN | 1,657.5 | 110.5 | 15.00× faster |
| nanmax | 3 elements, finite/NaN | 1,651.5 | 109.5 | 15.08× faster |
| Arguments: var correction | 8 × 3, float64 | 5,340.0 | 350.0 | 15.26× faster |
| Array protocol: contains | 3 int64 elements | 1,064.8 | 68.1 | 15.64× faster |
| Arguments: unique options | 8 elements | 9,335.0 | 595.0 | 15.69× faster |
| Arguments: std correction | 8 × 3, float64 | 5,635.0 | 350.0 | 16.10× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,165.0 | 380.0 | 16.22× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,915.0 | 360.0 | 16.43× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,295.0 | 310.0 | 17.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,095.0 | 1,530.0 | 17.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,285.0 | 1,530.0 | 17.83× faster |
| unique | 1,024 elements | 8,496.7 | 468.5 | 18.14× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,470.1 | 1,430.0 | 18.51× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,055.0 | 1,440.0 | 19.48× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.0 | 810.0 | 20.00× faster |
| unique | 3 elements | 5,000.0 | 235.9 | 21.20× faster |
| std | 3 elements | 5,165.0 | 207.5 | 24.89× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,430.0 | 675.0 | 28.79× faster |
| unique: axis=0, return index | 8 × 2 | 16,000.0 | 520.0 | 30.77× faster |
| unique: axis=0, return counts | 512 × 2 | 134,800.1 | 4,280.0 | 31.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,110.0 | 700.0 | 31.59× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,470.1 | 4,820.0 | 32.46× faster |
| isclose | 3 elements | 8,329.5 | 243.0 | 34.28× faster |
| unique: axis=0, return counts | 8 × 2 | 18,245.0 | 530.0 | 34.42× faster |
| unique: axis=0, return index | 512 × 2 | 139,615.1 | 3,875.0 | 36.03× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,295.0 | 5,060.0 | 38.20× faster |
| allclose | 3 elements | 9,685.0 | 140.5 | 68.93× faster |
| 3D vector cross product | pre-existing rows | 10,981.0 | 100.5 | 109.26× faster |
| cross | 3 elements | 11,716.0 | 96.6 | 121.28× faster |
| Array protocol: repr | 3 int64 elements | 14,030.0 | 112.9 | 124.27× faster |
| coplanar | 4 points | 13,528.0 | 51.0 | 265.25× faster |
| coplanar | 1,024 points | 685,419.3 | 996.0 | 688.17× faster |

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
