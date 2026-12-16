# nvarray full benchmark (arm64, windows)

**2026-12-16 02:36 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.0 | 1.04× slower |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.5 | 51.4 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.2 | 51.1 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 197.0 | 193.5 | 1.02× faster |
| Array method: tolist | 3 elements | 101.1 | 98.5 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.3 | 78.4 | 1.04× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 100.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,297.5 | 49,124.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.5 | 138.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 213.8 | 187.7 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 51,646.0 | 45,077.5 | 1.15× faster |
| Array method: transpose | 1,024 elements | 173.0 | 149.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,370.6 | 1,173.8 | 1.17× faster |
| Array method: tolist | 1,024 elements | 11,411.5 | 9,724.3 | 1.17× faster |
| Array method: transpose | 3 elements | 175.5 | 149.5 | 1.17× faster |
| ceil | 1,024 elements | 409.3 | 344.8 | 1.19× faster |
| integer mod | 1,024 elements, int64 | 1,400.9 | 1,174.0 | 1.19× faster |
| integer remainder | 1,024 elements, int64 | 1,406.8 | 1,174.4 | 1.20× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,406.5 | 1,157.2 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 136.9 | 110.9 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: ravel | 3 elements | 98.0 | 78.2 | 1.25× faster |
| Array method: ravel | 1,024 elements | 98.2 | 78.3 | 1.25× faster |
| integer add | 1,024 elements, int64 | 466.7 | 371.1 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,682.5 | 1,333.5 | 1.26× faster |
| Output reuse: floor | 512 × 3, float64 | 455.0 | 360.0 | 1.26× faster |
| pow | 3 elements | 272.1 | 215.1 | 1.26× faster |
| power | 3 elements | 271.6 | 214.1 | 1.27× faster |
| integer negative | 1,024 elements, int64 | 415.0 | 327.1 | 1.27× faster |
| right shift | 1,024 elements | 518.2 | 404.8 | 1.28× faster |
| left shift | 1,024 elements | 498.9 | 387.3 | 1.29× faster |
| true divide | 1,024 elements | 485.7 | 376.8 | 1.29× faster |
| integer absolute | 1,024 elements, int64 | 419.3 | 325.2 | 1.29× faster |
| divide | 1,024 elements | 482.0 | 373.5 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 200.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 600.0 | 1.30× faster |
| add | 3 elements | 249.5 | 191.1 | 1.31× faster |
| multiply | 3 elements | 249.7 | 191.1 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,389.0 | 39,312.5 | 1.31× faster |
| integer abs | 1,024 elements, int64 | 426.8 | 325.3 | 1.31× faster |
| subtract | 3 elements | 250.0 | 190.4 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,952.5 | 35,716.5 | 1.31× faster |
| mod | 3 elements | 272.4 | 207.1 | 1.32× faster |
| frombuffer.writable | 3 elements | 157.0 | 119.0 | 1.32× faster |
| remainder | 3 elements | 273.5 | 206.1 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.8 | 1,010.5 | 1.33× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| integer divmod | 1,024 elements, int64 | 1,917.1 | 1,430.9 | 1.34× faster |
| operator.divmod | 1,024 elements | 1,952.3 | 1,449.4 | 1.35× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| nvarray | 3 elements | 119.7 | 88.6 | 1.35× faster |
| operator.right shift | 1,024 elements | 528.6 | 391.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| zeros | 1,024 elements | 230.5 | 170.3 | 1.35× faster |
| integer operator.add | 1,024 elements, int64 | 481.2 | 354.0 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,598.9 | 1,173.0 | 1.36× faster |
| operator.left shift | 1,024 elements | 508.6 | 372.6 | 1.37× faster |
| frombuffer.writable | 1,024 elements | 162.5 | 119.0 | 1.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 615.0 | 1.37× faster |
| integer maximum | 1,024 elements, int64 | 505.7 | 368.5 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 507.5 | 368.6 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,397.5 | 1,010.2 | 1.38× faster |
| isinf | 1,024 elements | 428.5 | 309.5 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,810.0 | 11,400.0 | 1.39× faster |
| frombuffer | 3 elements | 164.5 | 118.5 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,770.0 | 4,150.0 | 1.39× faster |
| zeros | 3 elements | 119.5 | 85.9 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,790.0 | 4,160.0 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,620.0 | 11,200.0 | 1.39× faster |
| integer operator.negative | 1,024 elements, int64 | 447.9 | 320.5 | 1.40× faster |
| nvarray | 1,024 elements | 231.3 | 165.4 | 1.40× faster |
| isnan | 1,024 elements | 429.0 | 306.5 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,050.0 | 750.0 | 1.40× faster |
| iterable | 1,024 elements | 108.5 | 77.5 | 1.40× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 185.0 | 1.41× faster |
| Array method: reshape | 3 elements | 137.1 | 97.3 | 1.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 447.4 | 317.3 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| frombuffer | 1,024 elements | 166.0 | 117.5 | 1.41× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,550.0 | 1.42× faster |
| integer not equal | 1,024 elements, int64 | 455.2 | 319.4 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,413.2 | 990.9 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 630.0 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,775.0 | 10,960.0 | 1.44× faster |
| maximum | 1,024 elements | 495.4 | 344.1 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,216.1 | 1,536.0 | 1.44× faster |
| empty | 3 elements | 120.4 | 83.3 | 1.45× faster |
| minimum | 1,024 elements | 499.1 | 344.2 | 1.45× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| fmin | 1,024 elements | 523.5 | 360.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| fmax | 1,024 elements | 522.5 | 359.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,050.0 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| Output reuse: exp | 8 × 3, float64 | 280.0 | 190.0 | 1.47× faster |
| fmin.different | 1,024 elements | 491.0 | 333.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 670.0 | 1.48× faster |
| true divide | 3 elements | 243.0 | 164.4 | 1.48× faster |
| divide | 3 elements | 242.6 | 164.1 | 1.48× faster |
| 3D vector subtraction | pre-existing rows | 261.8 | 175.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 2,100.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| trunc | 3 elements | 250.0 | 166.0 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,800.0 | 2,520.0 | 1.51× faster |
| floor divide | 3 elements | 274.1 | 181.4 | 1.51× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.4 | 173.1 | 1.52× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 8,300.0 | 1.52× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,440.0 | 1.52× faster |
| 3D vector addition | pre-existing rows | 262.8 | 172.6 | 1.52× faster |
| 2D vector subtraction | pre-existing rows | 264.2 | 173.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| floor | 1,024 elements | 410.5 | 268.7 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 429.9 | 281.0 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 430.4 | 281.3 | 1.53× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.7 | 171.0 | 1.53× faster |
| concatenate | 3 elements | 414.5 | 270.0 | 1.54× faster |
| 2D vector addition | pre-existing rows | 262.5 | 170.6 | 1.54× faster |
| integer less | 1,024 elements, int64 | 433.3 | 281.6 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,358.5 | 16,451.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| round.decimals | 1,024 elements | 2,085.5 | 1,352.5 | 1.54× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 285.0 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 438.5 | 283.5 | 1.55× faster |
| square | 3 elements | 256.0 | 165.5 | 1.55× faster |
| around.decimals | 1,024 elements | 2,104.5 | 1,360.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 2,100.0 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 434.8 | 280.4 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 8,250.0 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| integer operator.not equal | 1,024 elements, int64 | 469.8 | 302.5 | 1.55× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| copysign | 3 elements | 267.5 | 171.0 | 1.56× faster |
| abs | 1,024 elements | 413.4 | 264.0 | 1.57× faster |
| array | 3 elements | 220.2 | 140.4 | 1.57× faster |
| var | 3 elements | 4,588.0 | 2,921.5 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| sqrt | 1,024 elements | 613.4 | 390.0 | 1.57× faster |
| absolute | 1,024 elements | 415.2 | 263.6 | 1.58× faster |
| empty | 1,024 elements | 142.6 | 90.4 | 1.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 665.0 | 420.0 | 1.58× faster |
| Output reuse: round | 512 × 3, float64 | 840.0 | 530.0 | 1.58× faster |
| power | 1,024 elements | 6,827.9 | 4,303.9 | 1.59× faster |
| pow | 1,024 elements | 6,831.6 | 4,305.4 | 1.59× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,150.0 | 1.59× faster |
| ndim | 1,024 elements | 154.0 | 97.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| negative | 1,024 elements | 419.0 | 262.7 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,950.0 | 1,220.0 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.9 | 279.4 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 8,300.0 | 1.60× faster |
| ndim | 3 elements | 154.0 | 96.0 | 1.60× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 8,100.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 8,100.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,837.4 | 2,382.3 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| fabs | 3 elements | 256.0 | 158.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 8,200.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,600.0 | 1.62× faster |
| var | 1,024 elements | 5,518.0 | 3,388.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| squeeze | 1 × 3 | 250.5 | 153.5 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 7,900.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 7,700.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 165.0 | 1.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,250.0 | 1.64× faster |
| prod | 1,024 elements | 2,152.5 | 1,312.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,150.0 | 700.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| fmax | 3 elements | 282.0 | 171.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 7,800.0 | 1.65× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,340.0 | 810.0 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 290.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 1,600.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 7,600.0 | 1.66× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 780.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 444.9 | 265.8 | 1.67× faster |
| trunc | 1,024 elements | 441.5 | 263.5 | 1.68× faster |
| logical not | 1,024 elements | 662.3 | 394.9 | 1.68× faster |
| integer add | 3 elements, int64 | 248.4 | 148.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 405.0 | 1.68× faster |
| indices | 32 × 32 | 2,205.0 | 1,313.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 540.0 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 540.0 | 1.69× faster |
| Array method: copy | 3 elements | 163.9 | 97.1 | 1.69× faster |
| empty like | 3 elements | 206.0 | 122.0 | 1.69× faster |
| integer floor divide | 3 elements, int64 | 248.4 | 147.0 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 447.9 | 265.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.3 | 265.1 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,330.0 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,950.0 | 1.69× faster |
| flip | 3 elements | 342.5 | 202.0 | 1.70× faster |
| vecdot | 1,024 elements | 879.5 | 518.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| fmin | 3 elements | 289.0 | 170.0 | 1.70× faster |
| Array method: flatten | 3 elements | 164.6 | 96.8 | 1.70× faster |
| arange | 1,024 elements | 452.1 | 265.7 | 1.70× faster |
| sqrt out | 512 elements | 460.0 | 270.0 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,500.0 | 880.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| flip | 1,024 elements | 345.5 | 202.5 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 454.5 | 266.1 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 7,700.0 | 1.71× faster |
| sqrt out | 8 elements | 240.0 | 140.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| ones | 1,024 elements | 715.3 | 417.2 | 1.71× faster |
| fromiter | 3 elements | 391.5 | 228.0 | 1.72× faster |
| Output reuse: amax | 512 × 3, float64 | 9,320.0 | 5,420.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 7,500.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| integer subtract | 3 elements, int64 | 250.6 | 145.3 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 7,700.0 | 1.73× faster |
| atleast 1d | 1,024 elements | 229.0 | 132.5 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 7,400.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,300.0 | 1.73× faster |
| left shift | 3 elements | 246.9 | 142.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,450.0 | 5,450.0 | 1.73× faster |
| arcsinh | 3 elements | 270.5 | 156.0 | 1.73× faster |
| integer multiply | 3 elements, int64 | 252.4 | 145.5 | 1.73× faster |
| size | 1,024 elements | 180.5 | 104.0 | 1.74× faster |
| atleast 1d | 3 elements | 230.0 | 132.5 | 1.74× faster |
| rint | 3 elements | 248.5 | 142.5 | 1.74× faster |
| size | 3 elements | 181.0 | 103.5 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 399.9 | 1.75× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 370.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,974.4 | 1,123.1 | 1.76× faster |
| square | 1,024 elements | 437.0 | 248.5 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| right shift | 3 elements | 248.0 | 140.9 | 1.76× faster |
| 3D vector component-wise division | pre-existing rows | 257.1 | 145.9 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 510.0 | 1.76× faster |
| rad2deg | 3 elements | 228.8 | 129.4 | 1.77× faster |
| fmin.different | 3 elements | 256.5 | 145.0 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 130.0 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 467.8 | 264.3 | 1.77× faster |
| degrees | 3 elements | 230.0 | 129.9 | 1.77× faster |
| arctan | 3 elements | 260.0 | 146.5 | 1.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| add | 1,024 elements | 481.1 | 270.3 | 1.78× faster |
| expm1 | 3 elements | 255.5 | 143.5 | 1.78× faster |
| sinh | 3 elements | 264.5 | 148.5 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,565.0 | 2,560.0 | 1.78× faster |
| integer pow | 3 elements, int64 | 248.3 | 139.2 | 1.78× faster |
| log1p | 3 elements | 264.0 | 148.0 | 1.78× faster |
| arcsin | 3 elements | 265.0 | 148.5 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| integer mod | 3 elements, int64 | 251.3 | 140.5 | 1.79× faster |
| integer power | 3 elements, int64 | 249.4 | 139.4 | 1.79× faster |
| bitwise and | 1,024 elements | 461.4 | 257.6 | 1.79× faster |
| 2D vector component-wise division | pre-existing rows | 256.3 | 143.0 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,870.0 | 8,830.0 | 1.80× faster |
| logical xor | 3 elements | 252.1 | 140.1 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| bitwise and | 3 elements | 247.3 | 137.2 | 1.80× faster |
| integer remainder | 3 elements, int64 | 253.9 | 140.7 | 1.80× faster |
| isfinite | 1,024 elements | 418.0 | 231.5 | 1.81× faster |
| diagonal | 1 × 3 | 456.0 | 252.5 | 1.81× faster |
| subtract | 1,024 elements | 487.0 | 269.5 | 1.81× faster |
| floor divide | 1,024 elements | 7,506.7 | 4,154.0 | 1.81× faster |
| integer greater | 3 elements, int64 | 250.6 | 138.5 | 1.81× faster |
| full | 1,024 elements | 655.0 | 362.0 | 1.81× faster |
| integer not equal | 3 elements, int64 | 250.2 | 138.2 | 1.81× faster |
| bitwise or | 1,024 elements | 465.8 | 257.2 | 1.81× faster |
| integer equal | 3 elements, int64 | 250.2 | 138.0 | 1.81× faster |
| multiply | 1,024 elements | 487.4 | 268.5 | 1.82× faster |
| deg2rad | 3 elements | 231.3 | 127.4 | 1.82× faster |
| exp | 3 elements | 251.5 | 138.5 | 1.82× faster |
| radians | 3 elements | 231.1 | 127.2 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| copysign | 1,024 elements | 710.0 | 390.5 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 455.0 | 250.0 | 1.82× faster |
| bitwise or | 3 elements | 250.2 | 137.1 | 1.82× faster |
| bitwise xor | 1,024 elements | 468.3 | 256.5 | 1.83× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,300.0 | 1.83× faster |
| integer greater equal | 3 elements, int64 | 252.7 | 138.3 | 1.83× faster |
| concatenate | 1,024 elements | 866.5 | 474.0 | 1.83× faster |
| integer less equal | 3 elements, int64 | 252.2 | 137.9 | 1.83× faster |
| bitwise xor | 3 elements | 250.2 | 136.5 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| in-place floor divide | 3 elements | 550.0 | 300.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Array method: astype | 3 elements | 202.3 | 110.2 | 1.84× faster |
| diagonal | 32 × 32 | 466.0 | 253.0 | 1.84× faster |
| integer less | 3 elements, int64 | 253.1 | 137.4 | 1.84× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| Array method: copy | 1,024 elements | 335.4 | 181.8 | 1.84× faster |
| Output reuse: not equal | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| logical or | 3 elements | 257.8 | 139.7 | 1.85× faster |
| signbit | 3 elements | 246.5 | 133.5 | 1.85× faster |
| bincount | 3 elements | 270.0 | 146.0 | 1.85× faster |
| unique: return counts | 512 elements | 7,170.0 | 3,875.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| not equal | 1,024 elements | 593.1 | 318.9 | 1.86× faster |
| arctan2 | 3 elements | 267.8 | 143.7 | 1.86× faster |
| equal | 3 elements | 259.3 | 139.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| log2 | 3 elements | 254.0 | 135.5 | 1.87× faster |
| Output reuse: invert | 512 × 3, int64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,320.0 | 4,970.0 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,510.0 | 805.0 | 1.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 735.0 | 390.0 | 1.88× faster |
| not equal | 3 elements | 262.0 | 139.0 | 1.88× faster |
| isinf | 3 elements | 254.5 | 135.0 | 1.89× faster |
| log10 | 3 elements | 267.0 | 141.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| log | 3 elements | 257.0 | 135.5 | 1.90× faster |
| less | 3 elements | 262.8 | 138.5 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,330.0 | 4,390.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 520.0 | 1.90× faster |
| less equal | 3 elements | 264.2 | 138.6 | 1.91× faster |
| signbit | 1,024 elements | 402.5 | 211.0 | 1.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| greater equal | 3 elements | 265.7 | 138.8 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 480.3 | 250.6 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| greater | 3 elements | 266.6 | 138.9 | 1.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,785.0 | 929.5 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,270.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| divmod | 1,024 elements | 7,943.7 | 4,100.1 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| operator.xor | 1,024 elements | 481.2 | 246.4 | 1.95× faster |
| ceil | 3 elements | 230.9 | 118.2 | 1.95× faster |
| repeat | 1,024 elements | 1,604.5 | 821.0 | 1.95× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| isscalar | 3 elements | 440.0 | 225.0 | 1.96× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 482.0 | 246.3 | 1.96× faster |
| arange | 3 elements | 260.6 | 133.0 | 1.96× faster |
| integer divmod | 3 elements, int64 | 564.0 | 287.6 | 1.96× faster |
| Array method: flatten | 1,024 elements | 356.8 | 181.9 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,700.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,700.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 5,900.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 5,900.0 | 1.97× faster |
| isnan | 3 elements | 261.5 | 133.0 | 1.97× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 483.7 | 246.0 | 1.97× faster |
| unique | 1,024 elements | 12,351.5 | 6,274.8 | 1.97× faster |
| isscalar | 1,024 elements | 439.0 | 223.0 | 1.97× faster |
| operator.floordiv | 3 elements | 260.5 | 132.3 | 1.97× faster |
| Array protocol: pickle | 3 int64 elements | 3,080.2 | 1,560.7 | 1.97× faster |
| logical and | 1,024 elements | 1,014.5 | 512.0 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,292.9 | 650.7 | 1.99× faster |
| integer power | 1,024 elements, int64 | 1,293.1 | 650.8 | 1.99× faster |
| operator.divmod | 3 elements | 608.5 | 306.2 | 1.99× faster |
| floor | 3 elements | 233.7 | 117.4 | 1.99× faster |
| rint | 1,024 elements | 436.0 | 219.0 | 1.99× faster |
| Array method: max | 1,024 elements | 502.1 | 252.0 | 1.99× faster |
| hypot | 3 elements | 252.0 | 126.4 | 1.99× faster |
| round.decimals | 3 elements | 1,437.5 | 720.5 | 2.00× faster |
| isfinite | 3 elements | 263.5 | 132.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 125.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 125.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 125.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| full like | 1,024 elements | 802.0 | 401.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 299.9 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 766.8 | 382.1 | 2.01× faster |
| integer operator.add | 3 elements, int64 | 260.9 | 130.0 | 2.01× faster |
| operator.right shift | 3 elements | 258.2 | 128.5 | 2.01× faster |
| integer operator.subtract | 3 elements, int64 | 262.3 | 130.5 | 2.01× faster |
| operator.left shift | 3 elements | 258.7 | 128.7 | 2.01× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,600.0 | 1,790.0 | 2.01× faster |
| around.decimals | 3 elements | 1,469.0 | 730.0 | 2.01× faster |
| nanmax | 1,024 elements, finite/NaN | 1,880.5 | 932.5 | 2.02× faster |
| integer operator.multiply | 3 elements, int64 | 262.7 | 130.1 | 2.02× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 480.0 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,300.0 | 4,100.0 | 2.02× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 405.0 | 200.0 | 2.02× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,300.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| logical and | 3 elements | 265.3 | 130.2 | 2.04× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 265.0 | 2.04× faster |
| squeeze | 1 × 16 × 64 | 241.5 | 118.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,200.0 | 2.04× faster |
| operator.xor | 3 elements | 261.6 | 128.2 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| atleast 2d | 3 elements | 394.0 | 193.0 | 2.04× faster |
| atleast 2d | 1,024 elements | 396.5 | 193.5 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,650.0 | 4,700.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,305.1 | 635.4 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 165.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,700.0 | 2.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 940.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 600.0 | 2.07× faster |
| integer operator.bitwise and | 3 elements, int64 | 260.2 | 125.8 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,350.0 | 5,000.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,150.0 | 4,900.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,165.0 | 3,940.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,620.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| arccos | 3 elements | 237.7 | 114.5 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,640.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,245.0 | 1,560.0 | 2.08× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.7 | 125.8 | 2.08× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,450.0 | 3,100.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,250.0 | 5,400.0 | 2.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,775.0 | 6,125.0 | 2.09× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,005.0 | 1,440.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| copy | 3 elements | 319.0 | 152.5 | 2.09× faster |
| integer operator.power | 3 elements, int64 | 260.3 | 124.1 | 2.10× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| greater equal | 1,024 elements | 591.6 | 281.4 | 2.10× faster |
| equal | 1,024 elements | 591.1 | 281.1 | 2.10× faster |
| integer operator.remainder | 3 elements, int64 | 262.9 | 124.7 | 2.11× faster |
| shape | 3 elements | 164.5 | 78.0 | 2.11× faster |
| less | 1,024 elements | 592.7 | 281.0 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 246.4 | 116.8 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 785.9 | 372.4 | 2.11× faster |
| normalize | 1,024 elements | 1,907.6 | 903.7 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| ones like | 1,024 elements | 936.5 | 443.5 | 2.11× faster |
| Array method: min | 1,024 elements | 505.4 | 238.8 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| result type | 1,024 elements | 143.2 | 67.6 | 2.12× faster |
| less equal | 1,024 elements | 594.3 | 280.0 | 2.12× faster |
| greater | 1,024 elements | 596.8 | 281.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 799.9 | 2.13× faster |
| result type | 3 elements | 143.4 | 67.4 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,520.0 | 5,870.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,550.0 | 2,600.0 | 2.13× faster |
| shape | 1,024 elements | 166.5 | 78.0 | 2.13× faster |
| integer operator.not equal | 3 elements, int64 | 263.8 | 123.5 | 2.14× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,510.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| integer operator.equal | 3 elements, int64 | 263.0 | 122.5 | 2.15× faster |
| copy | 1,024 elements | 511.0 | 238.0 | 2.15× faster |
| cos | 3 elements | 231.8 | 107.8 | 2.15× faster |
| expm1 | 1,024 elements | 2,952.0 | 1,372.5 | 2.15× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 530.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,600.0 | 2.15× faster |
| Arguments: full like shape | 512 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 3,900.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| integer operator.greater equal | 3 elements, int64 | 265.8 | 123.4 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 625.0 | 290.0 | 2.16× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 970.0 | 450.0 | 2.16× faster |
| sin | 3 elements | 238.8 | 110.7 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,250.0 | 2.16× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 125.0 | 2.16× faster |
| tan | 1,024 elements | 3,716.4 | 1,720.3 | 2.16× faster |
| integer operator.less equal | 3 elements, int64 | 264.9 | 122.5 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| tan | 3 elements | 236.7 | 109.2 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 267.5 | 123.2 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| integer operator.greater | 3 elements, int64 | 266.0 | 122.4 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| exp | 1,024 elements | 2,299.5 | 1,052.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| minimum | 3 elements | 259.7 | 118.2 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,550.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| linalg.norm | 1,024 elements | 1,225.4 | 554.5 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 285.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| maximum | 3 elements | 261.2 | 117.8 | 2.22× faster |
| logical not | 3 elements | 231.3 | 104.3 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 899.9 | 2.22× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| bitwise not | 3 elements | 230.3 | 103.2 | 2.23× faster |
| invert | 3 elements | 229.9 | 103.0 | 2.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,430.0 | 1,980.0 | 2.24× faster |
| bitwise invert | 3 elements | 230.5 | 103.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| positive | 3 elements | 229.0 | 102.2 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,850.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| arctan | 1,024 elements | 3,575.5 | 1,586.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,300.0 | 2.26× faster |
| bitwise invert | 1,024 elements | 415.4 | 183.7 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| sign | 3 elements | 235.3 | 103.8 | 2.27× faster |
| bitwise not | 1,024 elements | 416.6 | 183.6 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,710.0 | 4,720.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,450.0 | 2.28× faster |
| count nonzero | 3 elements | 217.5 | 95.5 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,830.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| integer abs | 3 elements, int64 | 234.5 | 102.5 | 2.29× faster |
| linspace: retstep=True | 512 samples | 3,025.0 | 1,320.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 6,500.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| cos | 1,024 elements | 2,831.3 | 1,232.8 | 2.30× faster |
| integer maximum | 3 elements, int64 | 248.3 | 108.1 | 2.30× faster |
| integer minimum | 3 elements, int64 | 248.5 | 108.1 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,200.0 | 5,300.0 | 2.30× faster |
| invert | 1,024 elements | 423.0 | 183.7 | 2.30× faster |
| integer absolute | 3 elements, int64 | 235.3 | 102.0 | 2.31× faster |
| transpose | 1 × 3 | 282.5 | 122.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,600.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,600.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,250.0 | 2.32× faster |
| transpose | 16 × 64 | 283.5 | 122.0 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 433.0 | 186.3 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,450.0 | 2.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 4,900.0 | 2.33× faster |
| integer negative | 3 elements, int64 | 239.0 | 102.7 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| in-place left shift | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,550.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 6,600.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,400.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,300.0 | 2.35× faster |
| integer positive | 3 elements, int64 | 240.1 | 102.3 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,100.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,350.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| sqrt | 3 elements | 225.3 | 95.2 | 2.37× faster |
| Array method: all | 1,024 elements | 1,139.9 | 481.3 | 2.37× faster |
| unravel index | 3 elements | 510.5 | 215.5 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,505.0 | 5,270.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| absolute | 3 elements | 234.0 | 98.2 | 2.38× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,900.0 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 234.2 | 98.2 | 2.38× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 280.0 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 260.0 | 2.40× faster |
| abs | 3 elements | 236.1 | 98.2 | 2.40× faster |
| column stack | 1,024 elements | 2,177.5 | 905.5 | 2.40× faster |
| bool | scalar 3 | 185.5 | 77.0 | 2.41× faster |
| bool | scalar 1,024 | 186.0 | 77.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| arcsin | 1,024 elements | 4,215.5 | 1,743.0 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,300.0 | 2,600.0 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 236.1 | 97.3 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 350.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,720.0 | 1,530.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 6,400.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,075.0 | 1,670.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,520.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,650.0 | 6,400.0 | 2.45× faster |
| nonzero | 3 elements | 381.5 | 156.0 | 2.45× faster |
| arccos | 1,024 elements | 4,334.1 | 1,771.1 | 2.45× faster |
| isclose | 1,024 elements | 10,526.0 | 4,300.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,145.0 | 6,990.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,700.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 6,300.0 | 2.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,290.0 | 930.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 6,200.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 6,200.0 | 2.47× faster |
| negative | 3 elements | 234.6 | 94.9 | 2.47× faster |
| Array method: max | 3 elements | 375.3 | 151.6 | 2.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,600.0 | 1,050.0 | 2.48× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 316.0 | 127.5 | 2.48× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,150.0 | 6,100.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 6,400.0 | 2.48× faster |
| frombuffer.offset | 3 elements | 333.0 | 134.0 | 2.49× faster |
| frombuffer.offset | 1,024 elements | 334.5 | 134.5 | 2.49× faster |
| where | 1,024 elements | 1,104.1 | 442.1 | 2.50× faster |
| remainder | 1,024 elements | 7,501.9 | 3,003.5 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| fliplr | 3 elements | 264.0 | 105.5 | 2.50× faster |
| Array method: min | 3 elements | 383.3 | 152.9 | 2.51× faster |
| mod | 1,024 elements | 7,478.0 | 2,983.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 6,100.0 | 2.51× faster |
| integer operator.positive | 1,024 elements, int64 | 451.4 | 179.8 | 2.51× faster |
| linspace: dtype=int64 | 512 samples | 4,070.0 | 1,620.0 | 2.51× faster |
| fliplr | 1,024 elements | 266.5 | 105.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| logical xor | 1,024 elements | 915.0 | 356.6 | 2.57× faster |
| take | 1,024 elements | 2,474.5 | 964.0 | 2.57× faster |
| logical or | 1,024 elements | 1,007.9 | 392.1 | 2.57× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,545.0 | 990.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| integer operator.invert | 1,024 elements, int64 | 448.2 | 172.6 | 2.60× faster |
| reshape | 1,024 elements | 449.5 | 172.5 | 2.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,820.0 | 4,520.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,220.0 | 1,230.0 | 2.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.0 | 194.4 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,730.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 502.7 | 191.5 | 2.63× faster |
| unravel index | 1,024 elements | 1,824.5 | 695.0 | 2.63× faster |
| Array method: prod | 3 elements | 434.0 | 165.0 | 2.63× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,320.0 | 2,780.0 | 2.63× faster |
| int64 | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| integer operator.invert | 3 elements, int64 | 256.2 | 96.4 | 2.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,900.0 | 5,600.0 | 2.66× faster |
| 2D vector unary plus | pre-existing rows | 256.2 | 96.2 | 2.66× faster |
| int64 | scalar 3 | 198.5 | 74.5 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,681.3 | 630.5 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,500.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.4 | 191.3 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.1 | 190.5 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,686.8 | 629.9 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,140.0 | 2,660.0 | 2.68× faster |
| sinh | 1,024 elements | 4,911.0 | 1,826.5 | 2.69× faster |
| 3D vector unary plus | pre-existing rows | 259.1 | 96.2 | 2.69× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.0 | 196.7 | 2.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 513.8 | 190.6 | 2.70× faster |
| array equal | 3 elements | 875.0 | 324.5 | 2.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,450.0 | 2.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 405.0 | 150.0 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,200.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| diag | 32 elements | 958.0 | 351.5 | 2.73× faster |
| divmod | 3 elements | 590.5 | 216.6 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 517.3 | 189.5 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.9 | 182.9 | 2.74× faster |
| integer operator.absolute | 3 elements, int64 | 259.8 | 94.7 | 2.74× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.1 | 184.7 | 2.75× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.8 | 192.9 | 2.75× faster |
| intp | scalar 1,024 | 206.0 | 75.0 | 2.75× faster |
| array equiv | 3 elements | 1,067.5 | 388.5 | 2.75× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 531.3 | 193.2 | 2.75× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,400.0 | 2.75× faster |
| linspace: endpoint=False | 512 samples | 2,805.0 | 1,020.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.positive | 3 elements, int64 | 264.8 | 96.2 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,250.0 | 2.76× faster |
| empty like | 1,024 elements | 333.0 | 120.5 | 2.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 537.7 | 194.1 | 2.77× faster |
| Array method: sum | 1,024 elements | 577.6 | 208.5 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| allclose | 1,024 elements | 11,732.0 | 4,227.0 | 2.78× faster |
| intp | scalar 3 | 207.0 | 74.5 | 2.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,500.0 | 2.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,703.3 | 612.4 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,080.0 | 2.78× faster |
| matmul | 1,024 elements | 905.4 | 325.3 | 2.78× faster |
| integer operator.negative | 3 elements, int64 | 269.6 | 96.8 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,065.0 | 1,100.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| sign | 1,024 elements | 942.8 | 338.1 | 2.79× faster |
| 3D vector addition | indexed row, tuple as left operand | 532.7 | 191.0 | 2.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 536.7 | 192.1 | 2.79× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 350.0 | 2.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 200.0 | 2.80× faster |
| array equiv | 1,024 elements | 1,506.0 | 537.5 | 2.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,260.0 | 4,720.0 | 2.81× faster |
| array equal | 1,024 elements | 1,301.5 | 463.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| Output reuse: var | 512 × 3, float64 | 13,050.0 | 4,630.0 | 2.82× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.2 | 186.9 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| vstack | 1,024 elements | 1,810.0 | 637.5 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,330.0 | 1,525.0 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 1,700.0 | 2.85× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.3 | 185.5 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 820.0 | 2.85× faster |
| variable-count repeat | 8 elements, int64, reversed | 999.9 | 350.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,400.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Array method: any | 3 elements | 738.5 | 258.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,200.0 | 2.88× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,050.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,250.0 | 2.88× faster |
| log2 | 1,024 elements | 3,108.0 | 1,079.0 | 2.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,379.5 | 3,947.0 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| diag | 3 elements | 736.0 | 254.5 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,400.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,100.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| log | 1,024 elements | 3,132.0 | 1,077.0 | 2.91× faster |
| outer | 1,024 elements | 7,033.0 | 2,417.0 | 2.91× faster |
| 3D vector negation | pre-existing rows | 260.3 | 89.4 | 2.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,950.0 | 1,700.0 | 2.91× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,540.0 | 2.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,800.0 | 2.92× faster |
| 2D vector subtraction | existing row, tuple as right operand | 416.6 | 142.8 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 370.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| eye | 32 × 32 | 1,016.5 | 347.0 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,540.0 | 2.94× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,235.0 | 4,495.0 | 2.94× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,170.0 | 4,470.0 | 2.95× faster |
| column stack | 3 elements | 1,248.0 | 423.5 | 2.95× faster |
| sort | 3 elements, non-monotonic | 585.5 | 198.5 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,225.0 | 4,480.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,050.0 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 420.0 | 2.95× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,390.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,150.0 | 2.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,150.0 | 2.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 760.0 | 2.96× faster |
| log1p | 1,024 elements | 4,855.5 | 1,640.0 | 2.96× faster |
| Array method: astype | 1,024 elements | 632.8 | 213.6 | 2.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 416.6 | 140.3 | 2.97× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 780.0 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 2,200.0 | 2.98× faster |
| 2D vector addition | existing row, tuple as left operand | 415.2 | 139.4 | 2.98× faster |
| clip | 1,024 elements | 1,937.3 | 650.0 | 2.98× faster |
| 2D vector negation | pre-existing rows | 264.2 | 88.6 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 750.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 210.0 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 140.0 | 3.00× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 268.5 | 89.5 | 3.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 420.9 | 139.8 | 3.01× faster |
| 2D vector addition | existing row, tuple as right operand | 420.9 | 139.8 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,035.0 | 1,340.0 | 3.01× faster |
| random.rand | 3 elements | 393.5 | 130.5 | 3.02× faster |
| reshape | 3 elements | 473.5 | 157.0 | 3.02× faster |
| eye | 2 × 2 | 740.0 | 245.0 | 3.02× faster |
| squared distance | 1,024 elements | 1,368.9 | 453.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,661.2 | 2,863.3 | 3.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,815.0 | 600.0 | 3.02× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,640.0 | 540.0 | 3.04× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 411.3 | 135.3 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.1 | 2,300.0 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 13,670.0 | 4,490.0 | 3.04× faster |
| 2D vector subtraction | existing row, tuple as left operand | 428.4 | 140.6 | 3.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 440.9 | 144.4 | 3.05× faster |
| matmul | 3 elements | 477.1 | 156.1 | 3.06× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 490.0 | 3.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 600.0 | 3.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 438.6 | 142.7 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| trace | 32 × 32 | 710.5 | 230.5 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 440.2 | 142.4 | 3.09× faster |
| isneginf | 1,024 elements | 1,287.0 | 415.0 | 3.10× faster |
| 3D vector addition | existing row, tuple as right operand | 440.0 | 141.7 | 3.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 740.0 | 3.11× faster |
| random.rand | 1,024 elements | 3,826.5 | 1,231.0 | 3.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 450.0 | 3.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 400.0 | 3.12× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,180.0 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,490.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.7 | 142.3 | 3.14× faster |
| 3D vector addition | existing row, tuple as left operand | 443.1 | 141.0 | 3.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 140.0 | 3.14× faster |
| vstack | 3 elements | 1,337.5 | 425.5 | 3.14× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 414.6 | 131.8 | 3.15× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,190.0 | 695.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 490.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| trace | 1 × 3 | 687.0 | 216.5 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,050.0 | 1,900.0 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,735.0 | 4,310.0 | 3.19× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.4 | 137.1 | 3.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,810.0 | 4,320.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 250.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 390.0 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,190.0 | 3.21× faster |
| operator.matmul | 1,024 elements | 930.0 | 289.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,875.0 | 4,310.0 | 3.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,840.0 | 570.0 | 3.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,390.0 | 1,355.0 | 3.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 135.0 | 3.26× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.7 | 134.3 | 3.27× faster |
| diff | 3 elements | 1,283.5 | 392.5 | 3.27× faster |
| determinant | 32 × 32 | 6,419.6 | 1,954.9 | 3.28× faster |
| linalg.det | 32 × 32 | 6,416.2 | 1,953.0 | 3.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 140.0 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 999.9 | 3.30× faster |
| count nonzero | 1,024 elements | 580.0 | 175.5 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 430.7 | 130.3 | 3.31× faster |
| diff | 1,024 elements | 1,547.5 | 467.5 | 3.31× faster |
| fromiter | 1,024 elements | 13,634.5 | 4,114.0 | 3.31× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,725.0 | 520.0 | 3.32× faster |
| variable-count repeat | 8 elements, float64, reversed | 999.9 | 300.0 | 3.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 999.9 | 300.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| integer divide | 3 elements, int64 | 532.7 | 159.8 | 3.33× faster |
| integer true divide | 3 elements, int64 | 535.0 | 159.4 | 3.36× faster |
| cumprod | 1,024 elements | 4,267.5 | 1,271.3 | 3.36× faster |
| random.uniform | 1,024 elements | 4,636.0 | 1,380.5 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,720.0 | 510.0 | 3.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 400.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 799.9 | 3.38× faster |
| rollaxis | 16 × 64 | 508.5 | 150.0 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,150.0 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,685.0 | 2,260.0 | 3.40× faster |
| inner | 1,024 elements | 947.5 | 278.5 | 3.40× faster |
| positive | 1,024 elements | 634.7 | 186.3 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Array protocol: iter | 3 int64 elements | 392.6 | 114.9 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 3,800.0 | 3.42× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| dot | 1,024 elements | 823.4 | 240.0 | 3.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,050.0 | 3,800.0 | 3.43× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,920.0 | 1,140.0 | 3.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| vecdot | 3 elements | 437.0 | 126.5 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 185.0 | 3.46× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,610.0 | 1,330.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 750.0 | 3.47× faster |
| rollaxis | 1 × 3 | 519.0 | 149.5 | 3.47× faster |
| Output reuse: mean | 512 × 3, float64 | 5,295.0 | 1,520.0 | 3.48× faster |
| Array protocol: iter | 1,024 int64 elements | 19,331.0 | 5,548.9 | 3.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,210.0 | 3.49× faster |
| integer operator.matmul | 3 elements, int64 | 468.2 | 134.0 | 3.49× faster |
| broadcast arrays | 1,024 elements | 823.0 | 235.5 | 3.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,733.0 | 5,629.8 | 3.51× faster |
| sin | 1,024 elements | 4,094.7 | 1,163.3 | 3.52× faster |
| broadcast arrays | 3 elements | 829.0 | 235.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,300.0 | 2,900.0 | 3.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,080.0 | 3.56× faster |
| identity | 32 × 32 | 1,341.0 | 377.0 | 3.56× faster |
| stack | 1,024 elements | 1,894.0 | 532.3 | 3.56× faster |
| take | 3 elements | 626.5 | 176.0 | 3.56× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,050.0 | 1,980.0 | 3.56× faster |
| moveaxis | 1 × 3 | 1,686.0 | 473.5 | 3.56× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| ravel multi index | 3 elements | 645.0 | 180.0 | 3.58× faster |
| all | 1,024 elements | 1,569.0 | 436.2 | 3.60× faster |
| moveaxis | 16 × 64 | 1,706.0 | 471.5 | 3.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| flatnonzero | 3 elements | 764.5 | 210.5 | 3.63× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| meshgrid | two 32-element vectors | 6,967.5 | 1,909.5 | 3.65× faster |
| arcsinh | 1,024 elements | 6,705.5 | 1,829.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| distance | 1,024 elements | 1,806.4 | 492.0 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,660.0 | 3.69× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,700.0 | 2,900.0 | 3.69× faster |
| argmax | 1,024 elements | 1,186.5 | 320.5 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 420.0 | 3.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,050.0 | 3.71× faster |
| cross | 1,024 × 3 | 16,548.5 | 4,452.7 | 3.72× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,115.0 | 300.0 | 3.72× faster |
| squared length | 1,024 elements | 854.0 | 229.7 | 3.72× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 430.0 | 3.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| identity | 2 × 2 | 1,017.0 | 272.0 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 610.0 | 3.75× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 340.0 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| integer operator.true divide | 3 elements, int64 | 540.9 | 143.6 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| full | 3 elements | 479.5 | 127.0 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 900.0 | 3.78× faster |
| full like | 3 elements | 622.0 | 164.0 | 3.79× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,385.0 | 1,680.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| rad2deg | 1,024 elements | 1,199.6 | 313.8 | 3.82× faster |
| degrees | 1,024 elements | 1,201.9 | 314.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,670.0 | 1,220.0 | 3.83× faster |
| Arguments: full like shape | 8 × 3, float64 | 805.0 | 210.0 | 3.83× faster |
| where | 3 elements | 496.4 | 128.7 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,560.0 | 1,440.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| ptp | 1,024 elements | 1,560.5 | 400.5 | 3.90× faster |
| isposinf | 1,024 elements | 1,624.5 | 415.5 | 3.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| broadcast shapes | 1,024 elements | 803.5 | 205.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,500.0 | 3.92× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,650.0 | 420.0 | 3.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 150.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 900.0 | 3.94× faster |
| stack | 3 elements | 1,343.6 | 340.5 | 3.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 530.0 | 3.96× faster |
| Array protocol: repr | 1,024 int64 elements | 15,686.0 | 3,944.8 | 3.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 450.0 | 3.98× faster |
| unique: return index | 512 elements | 13,100.0 | 3,285.0 | 3.99× faster |
| searchsorted | 3 elements | 592.5 | 148.5 | 3.99× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,195.0 | 550.0 | 3.99× faster |
| in-place right shift | 3 elements | 599.9 | 150.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| broadcast shapes | 3 elements | 817.0 | 204.0 | 4.00× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| operator.matmul | 3 elements | 492.0 | 121.0 | 4.07× faster |
| interp.unordered | 3 elements | 670.0 | 164.5 | 4.07× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.0 | 270.0 | 4.07× faster |
| Array method: sum | 3 elements | 370.9 | 90.9 | 4.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,755.0 | 430.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,390.0 | 1,320.0 | 4.08× faster |
| around | 1,024 elements | 870.5 | 212.5 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,450.0 | 1,330.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| Array method: mean | 1,024 elements | 1,554.0 | 378.0 | 4.11× faster |
| sin out | 512 elements | 2,720.0 | 660.0 | 4.12× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 390.0 | 4.13× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,140.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 190.0 | 4.16× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,241.5 | 1,009.0 | 4.20× faster |
| interp | 3 elements | 653.0 | 155.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| repeat | 3 elements | 592.5 | 140.5 | 4.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 500.0 | 4.22× faster |
| hypot | 1,024 elements | 3,030.7 | 717.5 | 4.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| Array method: all | 3 elements | 642.5 | 151.0 | 4.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 410.0 | 4.27× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,335.0 | 780.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| hstack | 1,024 elements | 1,418.0 | 330.5 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 500.0 | 4.30× faster |
| ix  | 1,024 elements | 1,469.2 | 340.6 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| Array protocol: contains | 1,024 int64 elements | 1,129.6 | 259.7 | 4.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,350.0 | 770.0 | 4.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| log10 | 1,024 elements | 4,700.0 | 1,075.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| round | 1,024 elements | 810.5 | 184.6 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,820.0 | 1,540.0 | 4.43× faster |
| broadcast to | 3 elements | 1,473.5 | 332.0 | 4.44× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,110.0 | 250.0 | 4.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,075.0 | 6,985.0 | 4.45× faster |
| ix  | 3 elements | 1,463.9 | 328.4 | 4.46× faster |
| expand dims | 3 elements | 1,027.5 | 230.0 | 4.47× faster |
| broadcast to | 1,024 elements | 1,493.0 | 334.0 | 4.47× faster |
| expand dims | 1,024 elements | 1,031.0 | 230.5 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 315.1 | 70.1 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 899.9 | 200.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,205.0 | 490.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| nansum | 1,024 elements, finite/NaN | 4,408.0 | 973.5 | 4.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,480.0 | 6,940.0 | 4.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 550.0 | 4.55× faster |
| argmin | 3 elements | 669.5 | 147.0 | 4.55× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,860.0 | 6,115.0 | 4.56× faster |
| interp.unordered | 1,024 elements | 48,934.5 | 10,718.5 | 4.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,545.0 | 335.0 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 480.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,550.0 | 550.0 | 4.64× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| amax | 1,024 elements | 973.0 | 208.3 | 4.67× faster |
| argmax | 3 elements | 664.0 | 142.0 | 4.68× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 330.0 | 4.70× faster |
| std | 1,024 elements | 5,833.0 | 1,240.5 | 4.70× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| inner | 3 elements | 513.0 | 108.5 | 4.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 750.0 | 4.73× faster |
| fabs | 1,024 elements | 1,535.5 | 323.5 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,895.0 | 2,070.0 | 4.78× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,550.0 | 5,970.0 | 4.78× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,925.0 | 610.0 | 4.80× faster |
| ravel multi index | 1,024 elements | 3,756.5 | 778.0 | 4.83× faster |
| split | 1,024 elements | 4,236.5 | 877.0 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,450.0 | 300.0 | 4.83× faster |
| array split | 1,024 elements | 3,855.0 | 796.0 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,880.0 | 2,040.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,350.0 | 1,100.0 | 4.86× faster |
| Output reuse: stack | 512 × 3, float64 | 4,475.0 | 920.0 | 4.86× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,470.0 | 300.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| array split | 3 elements | 3,255.0 | 661.5 | 4.92× faster |
| Array method: any | 1,024 elements | 1,245.5 | 252.5 | 4.93× faster |
| nonzero | 1,024 elements | 2,952.5 | 598.5 | 4.93× faster |
| argsort | 3 elements, non-monotonic | 768.5 | 155.5 | 4.94× faster |
| around | 3 elements | 669.0 | 135.0 | 4.96× faster |
| sum | 1,024 elements | 1,076.9 | 216.9 | 4.96× faster |
| split | 3 elements | 3,689.0 | 741.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 350.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,220.0 | 5,040.0 | 5.00× faster |
| amin | 1,024 elements | 967.7 | 192.7 | 5.02× faster |
| zeros like | 1,024 elements | 859.2 | 170.8 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,255.0 | 5,020.0 | 5.03× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 330.0 | 5.06× faster |
| meshgrid | two 3-element vectors | 6,363.5 | 1,247.0 | 5.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,700.0 | 5.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 360.0 | 5.11× faster |
| zeros like: dtype=int | 512 elements | 870.0 | 170.0 | 5.12× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,850.0 | 2,700.0 | 5.13× faster |
| flatnonzero | 1,024 elements | 3,372.0 | 655.5 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,890.0 | 560.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 600.0 | 5.17× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,835.0 | 4,990.0 | 5.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,490.0 | 1,060.0 | 5.18× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,875.0 | 4,980.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| Output reuse: amin | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| Array method: mean | 3 elements | 1,307.0 | 250.0 | 5.23× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,405.0 | 460.0 | 5.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,100.0 | 399.9 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,530.0 | 5,050.0 | 5.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,650.0 | 5.28× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,600.0 | 5.31× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,720.0 | 5,030.0 | 5.31× faster |
| array | 1,024 elements | 20,995.5 | 3,942.7 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 840.0 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,910.0 | 5,020.0 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 3D vector dot product | pre-existing rows | 389.0 | 72.0 | 5.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 920.0 | 170.0 | 5.41× faster |
| interp | 1,024 elements | 4,780.0 | 883.0 | 5.41× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,110.0 | 5,000.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| dot | 3 elements | 388.4 | 71.5 | 5.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 950.0 | 5.47× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 135.0 | 5.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.0 | 2,600.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D vector dot product | pre-existing rows | 390.0 | 70.5 | 5.53× faster |
| argwhere | 1,024 elements | 3,946.6 | 712.4 | 5.54× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 450.0 | 5.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,600.0 | 5.56× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 400.0 | 5.58× faster |
| bincount | 1,024 elements | 1,545.5 | 276.0 | 5.60× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,240.0 | 400.0 | 5.60× faster |
| radians | 1,024 elements | 1,197.7 | 213.1 | 5.62× faster |
| round | 3 elements | 606.9 | 107.9 | 5.62× faster |
| argmin | 1,024 elements | 1,184.5 | 210.5 | 5.63× faster |
| deg2rad | 1,024 elements | 1,202.5 | 213.1 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.0 | 190.0 | 5.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 440.0 | 5.75× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,590.0 | 450.0 | 5.76× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 160.0 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 570.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,050.0 | 850.0 | 5.94× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,445.0 | 240.0 | 6.02× faster |
| searchsorted | 1,024 elements | 9,602.5 | 1,587.5 | 6.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,780.0 | 3,435.0 | 6.05× faster |
| ones | 3 elements | 530.5 | 87.6 | 6.06× faster |
| ones like | 3 elements | 779.0 | 128.5 | 6.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| random.uniform | 3 elements | 1,068.0 | 173.0 | 6.17× faster |
| Output reuse: take | 8 × 3, float64 | 990.0 | 160.0 | 6.19× faster |
| unique: return index | 8 elements | 2,725.0 | 440.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: interp period | 8 elements | 5,805.0 | 930.0 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| ptp | 3 elements | 1,328.0 | 211.5 | 6.28× faster |
| Arguments: unique options | 512 elements | 20,675.0 | 3,275.0 | 6.31× faster |
| diagflat | 32 elements | 2,558.0 | 405.0 | 6.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,330.0 | 210.0 | 6.33× faster |
| tile | 1,024 elements | 2,030.0 | 318.5 | 6.37× faster |
| random.randint | 1,024 elements | 8,185.5 | 1,284.0 | 6.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 180.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,805.0 | 280.0 | 6.45× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 420.0 | 6.45× faster |
| mean | 1,024 elements | 1,812.0 | 275.0 | 6.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,650.0 | 400.0 | 6.62× faster |
| prod | 3 elements | 898.5 | 135.5 | 6.63× faster |
| linspace: dtype=int64 | 8 samples | 3,200.0 | 480.0 | 6.67× faster |
| cumsum | 3 elements | 901.5 | 135.0 | 6.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 3D vector squared length | pre-existing rows | 420.0 | 61.9 | 6.79× faster |
| isneginf | 3 elements | 859.0 | 126.0 | 6.82× faster |
| outer | 3 elements | 1,258.5 | 183.5 | 6.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,651.5 | 1,990.5 | 6.86× faster |
| hstack | 3 elements | 963.4 | 139.9 | 6.89× faster |
| Arguments: index memoryview | 8 × 3, float64 | 965.0 | 140.0 | 6.89× faster |
| squared length | 3 elements | 429.3 | 62.0 | 6.92× faster |
| 2D vector squared length | pre-existing rows | 420.5 | 60.5 | 6.95× faster |
| clip | 3 elements | 1,171.6 | 167.9 | 6.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| interp.periodic | 3 elements | 5,595.5 | 796.5 | 7.03× faster |
| Output reuse: any | 8 × 3, float64 | 1,205.0 | 170.0 | 7.09× faster |
| diagflat | 3 elements | 2,215.5 | 312.0 | 7.10× faster |
| zeros like | 3 elements | 685.3 | 96.4 | 7.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,580.0 | 360.0 | 7.17× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 120.0 | 7.17× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,605.0 | 360.0 | 7.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 400.0 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| any | 3 elements | 1,174.5 | 160.5 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,110.0 | 150.0 | 7.40× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,645.0 | 1,700.0 | 7.44× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 220.0 | 7.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,500.0 | 200.0 | 7.50× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 370.0 | 7.51× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,390.0 | 1,640.0 | 7.55× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,100.0 | 1,600.0 | 7.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,545.0 | 1,650.0 | 7.60× faster |
| indices | 2 × 2 | 1,524.5 | 199.0 | 7.66× faster |
| cumprod | 3 elements | 810.9 | 105.4 | 7.69× faster |
| amax | 3 elements | 845.1 | 106.9 | 7.91× faster |
| amin | 3 elements | 848.1 | 106.6 | 7.96× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 150.0 | 8.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 450.0 | 8.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,305.0 | 160.0 | 8.16× faster |
| linspace: dtype=bool | 8 samples | 2,980.0 | 360.0 | 8.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| isposinf | 3 elements | 1,077.5 | 127.5 | 8.45× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,705.0 | 200.0 | 8.53× faster |
| linspace: endpoint=False | 8 samples | 2,400.0 | 280.0 | 8.57× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 400.0 | 8.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,305.0 | 380.0 | 8.70× faster |
| sum | 3 elements | 871.0 | 99.8 | 8.73× faster |
| roll | 1,024 elements | 3,900.0 | 446.0 | 8.74× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 120.0 | 8.75× faster |
| 3D vector squared distance | pre-existing rows | 662.5 | 74.9 | 8.85× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 290.0 | 8.90× faster |
| linspace | 1,024 elements | 3,167.9 | 355.8 | 8.90× faster |
| squared distance | 3 elements | 671.2 | 75.0 | 8.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 470.0 | 9.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| 2D vector squared distance | pre-existing rows | 665.4 | 72.0 | 9.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 200.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,170.0 | 230.0 | 9.43× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,180.0 | 230.0 | 9.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 180.0 | 9.61× faster |
| nansum | 3 elements, finite/NaN | 2,264.0 | 235.0 | 9.63× faster |
| distance | 3 elements | 1,090.1 | 113.0 | 9.65× faster |
| 2D vector distance | pre-existing rows | 1,092.7 | 111.6 | 9.79× faster |
| 3D vector distance | pre-existing rows | 1,102.8 | 112.6 | 9.79× faster |
| linalg.norm | 3 elements | 785.2 | 79.7 | 9.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,895.0 | 800.0 | 9.87× faster |
| Output reuse: all | 512 × 3, float64 | 4,640.0 | 470.0 | 9.87× faster |
| 3D vector length (norm) | pre-existing rows | 793.6 | 79.8 | 9.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| mean | 3 elements | 1,575.0 | 157.5 | 10.00× faster |
| any | 1,024 elements | 1,642.5 | 163.5 | 10.05× faster |
| all | 3 elements | 1,066.6 | 106.0 | 10.06× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,005.0 | 1,290.0 | 10.08× faster |
| 2D vector length (norm) | pre-existing rows | 797.6 | 78.0 | 10.23× faster |
| determinant | 3 × 3 | 1,396.3 | 136.1 | 10.26× faster |
| random.randint | 3 elements | 2,362.5 | 229.5 | 10.29× faster |
| linalg.det | 3 × 3 | 1,417.9 | 136.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 650.0 | 10.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 650.0 | 10.54× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,850.0 | 170.0 | 10.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 190.0 | 11.63× faster |
| tile | 3 elements | 1,658.0 | 142.5 | 11.64× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,535.0 | 130.0 | 11.81× faster |
| unique: return counts | 8 elements | 4,770.0 | 390.0 | 12.23× faster |
| Output reuse: var | 8 × 3, float64 | 5,230.0 | 420.0 | 12.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| argwhere | 3 elements | 1,321.4 | 105.4 | 12.54× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,710.0 | 2,130.0 | 12.54× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,760.0 | 2,120.0 | 12.62× faster |
| nanmax | 3 elements, finite/NaN | 1,648.0 | 129.0 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 500.0 | 12.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,150.0 | 2,090.0 | 12.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,235.0 | 2,080.0 | 13.09× faster |
| normalize | 3 elements | 1,205.7 | 91.9 | 13.12× faster |
| Output reuse: std | 8 × 3, float64 | 5,525.0 | 420.0 | 13.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,650.0 | 200.0 | 13.25× faster |
| roll | 3 elements | 3,555.0 | 267.5 | 13.29× faster |
| nanmin | 3 elements, finite/NaN | 1,633.0 | 121.5 | 13.44× faster |
| 3D vector normalization | pre-existing rows | 1,238.6 | 92.1 | 13.45× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,885.0 | 140.0 | 13.46× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,255.0 | 600.0 | 13.76× faster |
| linspace | 3 elements | 2,449.0 | 178.0 | 13.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D vector normalization | pre-existing rows | 1,244.9 | 89.9 | 13.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,310.0 | 510.0 | 14.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 170.0 | 14.76× faster |
| Arguments: unique equal nan | 8 elements | 4,620.0 | 310.0 | 14.90× faster |
| Array protocol: contains | 3 int64 elements | 889.9 | 59.7 | 14.91× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,640.0 | 1,980.0 | 14.97× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,000.0 | 400.0 | 15.00× faster |
| random.seed | seed value | 1,425.0 | 93.5 | 15.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,200.0 | 400.0 | 15.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,920.0 | 1,600.0 | 15.58× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,320.0 | 1,940.0 | 15.63× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,120.0 | 1,600.0 | 15.70× faster |
| Arguments: unique options | 8 elements | 8,190.0 | 520.0 | 15.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,685.0 | 1,570.0 | 16.36× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,430.0 | 330.0 | 16.45× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,945.0 | 1,570.0 | 16.53× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,220.0 | 2,000.0 | 16.61× faster |
| Arguments: var correction | 8 × 3, float64 | 5,260.0 | 310.0 | 16.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 350.0 | 17.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,605.0 | 1,950.0 | 17.23× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,270.0 | 300.0 | 17.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,705.0 | 310.0 | 18.40× faster |
| Arguments: std correction | 8 × 3, float64 | 5,605.0 | 300.0 | 18.68× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,585.0 | 290.0 | 19.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 830.0 | 21.72× faster |
| std | 3 elements | 4,919.0 | 208.0 | 23.65× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,135.0 | 660.0 | 25.96× faster |
| unique | 3 elements | 5,400.0 | 192.9 | 27.99× faster |
| isclose | 3 elements | 8,027.5 | 269.0 | 29.84× faster |
| unique: axis=0, return index | 8 × 2 | 13,880.0 | 410.0 | 33.85× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,405.0 | 550.0 | 35.28× faster |
| unique: axis=0, return counts | 512 × 2 | 135,415.0 | 3,810.0 | 35.54× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,065.0 | 5,220.0 | 35.64× faster |
| unique: axis=0, return counts | 8 × 2 | 15,895.0 | 410.0 | 38.77× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,060.0 | 3,800.0 | 40.02× faster |
| unique: axis=0, return index | 512 × 2 | 144,700.0 | 3,505.0 | 41.28× faster |
| allclose | 3 elements | 9,054.0 | 183.0 | 49.48× faster |
| 3D vector cross product | pre-existing rows | 9,786.5 | 98.5 | 99.36× faster |
| cross | 3 elements | 9,770.0 | 98.1 | 99.59× faster |
| Array protocol: repr | 3 int64 elements | 11,300.5 | 86.3 | 130.94× faster |
| coplanar | 4 points | 12,198.0 | 66.5 | 183.43× faster |
| coplanar | 1,024 points | 752,765.5 | 1,017.5 | 739.82× faster |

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
